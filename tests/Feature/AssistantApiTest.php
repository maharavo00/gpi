<?php

namespace Tests\Feature;

use App\Models\Agent;
use App\Models\Direction;
use App\Models\Role;
use App\Models\Service;
use App\Models\Ticket;
use App\Models\Utilisateur;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Http;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

class AssistantApiTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();

        // Par défaut, aucune clé IA : la route répond localement, sans appel externe.
        config()->set('services.assistant.key', null);
        Http::preventStrayRequests();
    }

    public function test_les_tickets_personnels_sont_filtres_pour_l_utilisateur_connecte(): void
    {
        [$direction, $service, $agent] = $this->organisation();
        $autreAgent = $this->creerAgent('AG-2026-002', 'Marie', 'Rasoa', $direction, $service);

        $this->creerTicket('TCK-2026-001', $agent);
        $this->creerTicket('TCK-2026-002', $autreAgent);

        $utilisateur = $this->creerUtilisateur('jean.rakoto', 'jean.rakoto@dgsr.mg', $agent);
        $this->attribuerRole($utilisateur, 'utilisateur');

        Sanctum::actingAs($utilisateur);

        $response = $this->postJson('/api/assistant', [
            'message' => 'Mes tickets',
        ]);

        $response->assertOk()
            ->assertJsonPath('mode', 'local')
            ->assertJsonPath('reponse', fn (string $reponse) => str_contains($reponse, 'Vos tickets (1, dont 1 non clôturé(s)) :')
                && str_contains($reponse, 'TCK-2026-001')
                && ! str_contains($reponse, 'TCK-2026-002'));

        Http::assertNothingSent();
    }

    public function test_le_detail_des_comptes_suit_les_roles_transmis_par_le_controleur(): void
    {
        [$direction, $service, $agent] = $this->organisation();

        $utilisateur = $this->creerUtilisateur('jean.rakoto', 'jean.rakoto@dgsr.mg', $agent);
        $this->attribuerRole($utilisateur, 'utilisateur');

        $question = 'Liste des comptes utilisateurs';

        Sanctum::actingAs($utilisateur);
        $this->postJson('/api/assistant', ['message' => $question])
            ->assertOk()
            ->assertJsonPath('mode', 'local')
            ->assertJsonPath('reponse', fn (string $reponse) => str_contains($reponse, 'réservé aux administrateurs et gestionnaires de parc')
                && ! str_contains($reponse, 'jean.rakoto@dgsr.mg'));

        foreach (['admin', 'gestionnaire_parc'] as $role) {
            $gestionnaire = $this->creerUtilisateur($role, $role.'@dgsr.mg');
            $this->attribuerRole($gestionnaire, $role);

            Sanctum::actingAs($gestionnaire);
            $this->postJson('/api/assistant', ['message' => $question])
                ->assertOk()
                ->assertJsonPath('mode', 'local')
                ->assertJsonPath('reponse', fn (string $reponse) => str_contains($reponse, 'jean.rakoto@dgsr.mg')
                    && str_contains($reponse, 'rôles : utilisateur'));
        }

        Http::assertNothingSent();
    }

    public function test_le_repli_local_sur_echec_du_fournisseur_conserve_l_utilisateur_et_ses_roles(): void
    {
        [$direction, $service, $agent] = $this->organisation();
        $autreAgent = $this->creerAgent('AG-2026-002', 'Marie', 'Rasoa', $direction, $service);

        $this->creerTicket('TCK-2026-001', $agent);
        $this->creerTicket('TCK-2026-002', $autreAgent);

        // Compte leurre sans agent : l'id de l'admin diffère ainsi de l'id de
        // son agent, ce qui détecte un mauvais identifiant transmis au repli.
        $this->creerUtilisateur('compte.sans.agent', 'compte.sans.agent@dgsr.mg');
        $admin = $this->creerUtilisateur('admin.parc', 'admin.parc@dgsr.mg', $agent);
        $this->attribuerRole($admin, 'admin');

        config()->set('services.assistant.key', 'test-key');
        Http::fake([
            'api.mistral.ai/*' => Http::response(['error' => 'indisponible'], 500),
        ]);

        Sanctum::actingAs($admin);

        $this->postJson('/api/assistant', ['message' => 'Mes tickets'])
            ->assertOk()
            ->assertJson(['mode' => 'local', 'degraded' => true])
            ->assertJsonPath('reponse', fn (string $reponse) => str_contains($reponse, 'Vos tickets (1, dont 1 non clôturé(s)) :')
                && str_contains($reponse, 'TCK-2026-001')
                && ! str_contains($reponse, 'TCK-2026-002'));

        $this->postJson('/api/assistant', ['message' => 'Liste des comptes utilisateurs'])
            ->assertOk()
            ->assertJson(['mode' => 'local', 'degraded' => true])
            ->assertJsonPath('reponse', fn (string $reponse) => str_contains($reponse, 'admin.parc@dgsr.mg')
                && str_contains($reponse, 'rôles : admin'));

        Http::assertSentCount(2);
    }

    /**
     * @return array{Direction, Service, Agent}
     */
    private function organisation(): array
    {
        $direction = Direction::create([
            'code_direction' => 'DT',
            'nom_direction' => 'Direction Technique',
            'statut' => 'actif',
        ]);
        $service = Service::create([
            'code_service' => 'SIT',
            'nom_service' => 'Service Informatique',
            'statut' => 'actif',
            'id_direction' => $direction->id_direction,
        ]);
        $agent = $this->creerAgent('AG-2026-001', 'Jean', 'Rakoto', $direction, $service);

        return [$direction, $service, $agent];
    }

    private function creerAgent(string $matricule, string $prenom, string $nom, Direction $direction, Service $service): Agent
    {
        return Agent::create([
            'matricule' => $matricule,
            'nom_naiss' => $nom,
            'prenom' => $prenom,
            'sexe' => 'M',
            'fonction' => 'Technicien informatique',
            'email' => strtolower($prenom.'.'.$nom).'@dgsr.mg',
            'date_embauche' => today()->subYear(),
            'statut' => 'actif',
            'id_direction' => $direction->id_direction,
            'id_service' => $service->id_service,
        ]);
    }

    private function creerUtilisateur(string $username, string $email, ?Agent $agent = null): Utilisateur
    {
        return Utilisateur::create([
            'username' => $username,
            'email' => $email,
            'password' => 'password',
            'actif' => true,
            'id_agent' => $agent?->id_agent,
        ]);
    }

    private function attribuerRole(Utilisateur $utilisateur, string $nomRole): void
    {
        $role = Role::firstOrCreate(['nom_role' => $nomRole]);

        $utilisateur->roles()->syncWithoutDetaching([$role->id_role]);
    }

    private function creerTicket(string $reference, Agent $agent): Ticket
    {
        return Ticket::create([
            'reference_ticket' => $reference,
            'titre' => 'Écran noir sur portable',
            'motif' => 'Écran noir',
            'description' => 'Le poste ne démarre plus.',
            'priorite' => 'moyenne',
            'date_creation' => today(),
            'statut' => 'ouvert',
            'id_agent' => $agent->id_agent,
            'id_direction' => $agent->id_direction,
            'id_service' => $agent->id_service,
        ]);
    }
}
