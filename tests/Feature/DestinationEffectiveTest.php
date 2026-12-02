<?php

namespace Tests\Feature;

use App\Models\Affectation;
use App\Models\Agent;
use App\Models\Direction;
use App\Models\Equipement;
use App\Models\Role;
use App\Models\Service;
use App\Models\Utilisateur;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

class DestinationEffectiveTest extends TestCase
{
    use RefreshDatabase;

    public function test_les_filtres_direction_et_service_suivent_la_destination_effective(): void
    {
        $directionFiche = $this->direction('DIR-FICHE');
        $serviceFiche = $this->service('SRV-FICHE', $directionFiche);
        $directionAffectation = $this->direction('DIR-AFF');
        $serviceAffectation = $this->service('SRV-AFF', $directionAffectation);
        $directionAgent = $this->direction('DIR-AGENT');
        $serviceAgent = $this->service('SRV-AGENT', $directionAgent);

        // Fiche : DIR-FICHE / SRV-FICHE, mais affectation ouverte vers DIR-AFF.
        $avecAffectation = $this->equipement('GPI-FILTRE-1', $directionFiche, $serviceFiche);
        $this->affecter($avecAffectation, null, $directionAffectation, $serviceAffectation);

        // Aucune affectation : la fiche fait foi.
        $sansAffectation = $this->equipement('GPI-FILTRE-2', $directionFiche, $serviceFiche);

        // Affectation sans direction/service : ceux de son agent font foi.
        $agent = $this->agent('AG-2026-100', $directionAgent, $serviceAgent);
        $avecAffectationAgent = $this->equipement('GPI-FILTRE-3', $directionFiche, $serviceFiche);
        $this->affecter($avecAffectationAgent, $agent, null, null);

        $this->connexionAdmin();

        $this->assertFiltre('id_direction', $directionFiche, [$sansAffectation]);
        $this->assertFiltre('id_direction', $directionAffectation, [$avecAffectation]);
        $this->assertFiltre('id_direction', $directionAgent, [$avecAffectationAgent]);

        $this->assertFiltre('id_service', $serviceFiche, [$sansAffectation]);
        $this->assertFiltre('id_service', $serviceAffectation, [$avecAffectation]);
        $this->assertFiltre('id_service', $serviceAgent, [$avecAffectationAgent]);
    }

    public function test_la_suppression_d_une_direction_utilisee_renvoie_un_message_clair(): void
    {
        $direction = $this->direction('DIR-SUP');
        $service = $this->service('SRV-SUP', $direction);
        $equipement = $this->equipement('GPI-SUP-1', $direction, $service);
        $this->affecter($equipement, null, $direction, $service);
        $this->connexionAdmin();

        $response = $this->deleteJson("/api/referentiel/directions/{$direction->id_direction}");

        $response->assertStatus(409);
        $this->assertStringContainsString('service', $response->json('message'));
        $this->assertStringContainsString('affectation', $response->json('message'));
        $this->assertDatabaseHas('directions', ['id_direction' => $direction->id_direction]);
    }

    public function test_la_suppression_d_un_service_utilise_renvoie_un_message_clair(): void
    {
        $direction = $this->direction('DIR-SUP2');
        $service = $this->service('SRV-SUP2', $direction);
        $equipement = $this->equipement('GPI-SUP-2', $direction, $service);
        $this->affecter($equipement, null, $direction, $service);
        $this->connexionAdmin();

        $response = $this->deleteJson("/api/referentiel/services/{$service->id_service}");

        $response->assertStatus(409);
        $this->assertStringContainsString('équipement', $response->json('message'));
        $this->assertDatabaseHas('services', ['id_service' => $service->id_service]);
    }

    /** @param array<int, Equipement> $attendus */
    private function assertFiltre(string $filtre, Direction|Service $destination, array $attendus): void
    {
        $cle = $destination instanceof Direction ? 'id_direction' : 'id_service';
        $attendusIds = collect($attendus)->pluck('id_equipement')->sort()->values()->all();

        // Vue Inventaires (lignes du parc) et page Parc (équipements paginés)
        // doivent appliquer la même règle de destination effective.
        $urls = [
            'inventaires' => ['/api/inventaire-parc?'.$filtre.'='.$destination->{$cle}, 'rows'],
            'parc' => ['/api/equipements?per_page=100&'.$filtre.'='.$destination->{$cle}, 'data'],
        ];

        foreach ($urls as $vue => [$url, $cleJson]) {
            $ids = collect($this->getJson($url)->assertOk()->json($cleJson))
                ->pluck('id_equipement')
                ->sort()
                ->values()
                ->all();

            $this->assertSame(
                $attendusIds,
                $ids,
                "Filtre {$filtre} ({$vue}) inattendu pour la destination {$destination->getKey()}.",
            );
        }
    }

    private function direction(string $code): Direction
    {
        return Direction::create([
            'code_direction' => $code,
            'nom_direction' => 'Direction '.$code,
            'statut' => 'actif',
        ]);
    }

    private function service(string $code, Direction $direction): Service
    {
        return Service::create([
            'code_service' => $code,
            'nom_service' => 'Service '.$code,
            'statut' => 'actif',
            'id_direction' => $direction->id_direction,
        ]);
    }

    private function agent(string $matricule, Direction $direction, Service $service): Agent
    {
        return Agent::create([
            'matricule' => $matricule,
            'nom_naiss' => 'Rakoto',
            'prenom' => 'Jean',
            'sexe' => 'M',
            'fonction' => 'Technicien informatique',
            'email' => strtolower($matricule).'@dgsr.mg',
            'date_embauche' => today()->subYear(),
            'statut' => 'actif',
            'id_direction' => $direction->id_direction,
            'id_service' => $service->id_service,
        ]);
    }

    private function equipement(string $code, Direction $direction, Service $service): Equipement
    {
        return Equipement::create([
            'code_inventaire' => $code,
            'designation' => 'Ordinateur de test',
            'date_acquisition' => today()->subYear(),
            'statut' => 'en_service',
            'id_direction' => $direction->id_direction,
            'id_service' => $service->id_service,
        ]);
    }

    private function affecter(
        Equipement $equipement,
        ?Agent $agent,
        ?Direction $direction,
        ?Service $service,
    ): Affectation {
        return Affectation::create([
            'date_affectation' => today(),
            'id_equipement' => $equipement->id_equipement,
            'id_agent' => $agent?->id_agent,
            'id_direction' => $direction?->id_direction,
            'id_service' => $service?->id_service,
        ]);
    }

    private function connexionAdmin(): void
    {
        $utilisateur = Utilisateur::create([
            'username' => 'admin.test',
            'email' => 'admin.test@dgsr.mg',
            'password' => 'password',
            'actif' => true,
        ]);
        $role = Role::create(['nom_role' => 'admin']);
        $utilisateur->roles()->attach($role->id_role);

        Sanctum::actingAs($utilisateur);
    }
}
