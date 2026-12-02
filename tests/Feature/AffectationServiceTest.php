<?php

namespace Tests\Feature;

use App\Models\Direction;
use App\Models\Equipement;
use App\Models\Role;
use App\Models\Service;
use App\Models\Utilisateur;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

class AffectationServiceTest extends TestCase
{
    use RefreshDatabase;

    public function test_une_affectation_peut_cibler_un_service_sans_agent(): void
    {
        [$direction, $service] = $this->organisation();
        $equipement = $this->equipement();
        $this->connexionAdmin();

        $response = $this->postJson('/api/affectations', [
            'date_affectation' => today()->toDateString(),
            'motif' => 'Dotation',
            'id_equipement' => $equipement->id_equipement,
            'id_direction' => $direction->id_direction,
            'id_service' => $service->id_service,
        ]);

        $response->assertCreated()
            ->assertJsonPath('id_agent', null)
            ->assertJsonPath('id_direction', $direction->id_direction)
            ->assertJsonPath('id_service', $service->id_service)
            ->assertJsonPath('motif', 'Dotation');

        $this->assertDatabaseHas('affectations', [
            'id_equipement' => $equipement->id_equipement,
            'id_agent' => null,
            'id_direction' => $direction->id_direction,
            'id_service' => $service->id_service,
            'motif' => 'Dotation',
        ]);
        $this->assertDatabaseHas('equipements', [
            'id_equipement' => $equipement->id_equipement,
            'statut' => 'en_service',
        ]);
    }

    public function test_le_service_est_facultatif(): void
    {
        [$direction] = $this->organisation();
        $equipement = $this->equipement();
        $this->connexionAdmin();

        $response = $this->postJson('/api/affectations', [
            'date_affectation' => today()->toDateString(),
            'motif' => 'Bon',
            'id_equipement' => $equipement->id_equipement,
            'id_direction' => $direction->id_direction,
        ]);

        $response->assertCreated()
            ->assertJsonPath('id_agent', null)
            ->assertJsonPath('id_direction', $direction->id_direction)
            ->assertJsonPath('id_service', null)
            ->assertJsonPath('motif', 'Bon');

        $this->assertDatabaseHas('affectations', [
            'id_equipement' => $equipement->id_equipement,
            'id_agent' => null,
            'id_direction' => $direction->id_direction,
            'id_service' => null,
            'motif' => 'Bon',
        ]);
    }

    public function test_le_service_doit_appartenir_a_la_direction_choisie(): void
    {
        [$direction] = $this->organisation();
        [$autreDirection, $autreService] = $this->organisation('DT2', 'SIT2');
        $equipement = $this->equipement();
        $this->connexionAdmin();

        $response = $this->postJson('/api/affectations', [
            'date_affectation' => today()->toDateString(),
            'motif' => 'Bon',
            'id_equipement' => $equipement->id_equipement,
            'id_direction' => $direction->id_direction,
            'id_service' => $autreService->id_service,
        ]);

        $response->assertUnprocessable()
            ->assertJsonValidationErrors('id_service');

        $this->assertDatabaseCount('affectations', 0);
        $this->assertDatabaseHas('equipements', [
            'id_equipement' => $equipement->id_equipement,
            'statut' => 'en_stock',
        ]);
        $this->assertNotSame($direction->id_direction, $autreDirection->id_direction);
    }

    /**
     * @return array{Direction, Service}
     */
    private function organisation(string $codeDirection = 'DT', string $codeService = 'SIT'): array
    {
        $direction = Direction::create([
            'code_direction' => $codeDirection,
            'nom_direction' => 'Direction '.$codeDirection,
            'statut' => 'actif',
        ]);
        $service = Service::create([
            'code_service' => $codeService,
            'nom_service' => 'Service '.$codeService,
            'statut' => 'actif',
            'id_direction' => $direction->id_direction,
        ]);

        return [$direction, $service];
    }

    private function equipement(): Equipement
    {
        return Equipement::create([
            'code_inventaire' => 'GPI-TEST-0001',
            'designation' => 'Ordinateur de test',
            'date_acquisition' => today()->subYear(),
            'statut' => 'en_stock',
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
