<?php

namespace Tests\Feature;

use App\Models\Affectation;
use App\Models\Agent;
use App\Models\Direction;
use App\Models\Equipement;
use App\Models\Role;
use App\Models\Service;
use App\Models\Ticket;
use App\Models\Utilisateur;
use App\Services\AssistantDatabaseService;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class AssistantDatabaseServiceTest extends TestCase
{
    use RefreshDatabase;

    private AssistantDatabaseService $assistant;

    protected function setUp(): void
    {
        parent::setUp();

        $this->assistant = new AssistantDatabaseService;
    }

    public function test_les_compteurs_du_parc_et_des_tickets_sont_calcules_sur_la_base(): void
    {
        [$direction, $service, $agent] = $this->organisation();
        $this->creerEquipement('GPI-2026-0001', 'Ordinateur portable', 'en_service', 1500000, $agent, $service, $direction);
        $this->creerEquipement('GPI-2026-0002', 'Écran 24 pouces', 'en_stock', 500000, null, $service, $direction);

        $this->creerTicket('TCK-2026-001', $agent, null, 'ouvert', 'haute');
        $this->creerTicket('TCK-2026-002', $agent, null, 'en_cours');
        $this->creerTicket('TCK-2026-003', $agent, null, 'ferme');

        $parc = $this->assistant->repondreLocalement("Combien d'équipements compte le parc ?");

        $this->assertStringContainsString('Le parc compte 2 équipements', $parc);
        $this->assertStringContainsString('valeur de 2 000 000 Ar', $parc);
        $this->assertStringContainsString('en service : 1', $parc);
        $this->assertStringContainsString('en stock : 1', $parc);

        $tickets = $this->assistant->repondreLocalement('Combien de tickets dans la base ?');

        $this->assertStringContainsString('Il y a 3 tickets dans la base, dont 2 non clôturés.', $tickets);
        $this->assertStringContainsString('ouvert : 1', $tickets);
        $this->assertStringContainsString('fermé : 1', $tickets);
    }

    public function test_la_fiche_equipement_est_rendue_par_code_gpi(): void
    {
        [$direction, $service, $agent] = $this->organisation();
        $equipement = $this->creerEquipement(
            'GPI-2026-0001',
            'Ordinateur portable',
            'en_service',
            1500000,
            $agent,
            $service,
            $direction,
        );
        $this->creerTicket('TCK-2026-001', $agent, $equipement, 'ouvert', 'haute');

        $reponse = $this->assistant->repondreLocalement('Fiche de l’équipement GPI-2026-0001');

        $this->assertStringContainsString('Équipement GPI-2026-0001 — Ordinateur portable', $reponse);
        $this->assertStringContainsString('- Statut : en service', $reponse);
        $this->assertStringContainsString('- Utilisateur actuel : Jean Rakoto', $reponse);
        $this->assertStringContainsString('- Tickets : 1 (dont 1 non clôturé(s))', $reponse);
        $this->assertStringContainsString('Source : base GPI, lecture seule.', $reponse);

        $inconnu = $this->assistant->repondreLocalement('Fiche GPI-2026-9999');

        $this->assertStringContainsString('Aucun équipement trouvé avec le code GPI-2026-9999', $inconnu);
    }

    public function test_la_fiche_ticket_est_rendue_par_reference_tck(): void
    {
        [$direction, $service, $agent] = $this->organisation();
        $equipement = $this->creerEquipement(
            'GPI-2026-0001',
            'Ordinateur portable',
            'en_service',
            1500000,
            $agent,
            $service,
            $direction,
        );
        $this->creerTicket('TCK-2026-001', $agent, $equipement, 'ouvert', 'haute');

        $reponse = $this->assistant->repondreLocalement('Détail du ticket TCK-2026-001');

        $this->assertStringContainsString('Ticket TCK-2026-001 — Écran noir sur portable', $reponse);
        $this->assertStringContainsString('- Statut : ouvert · Priorité : haute', $reponse);
        $this->assertStringContainsString(
            '- Demandeur : Jean Rakoto (AG-2026-001) · service Service Informatique · direction DT',
            $reponse,
        );
        $this->assertStringContainsString('- Équipement : GPI-2026-0001 — Ordinateur portable', $reponse);
        $this->assertStringContainsString('- Commentaires : 0', $reponse);

        $inconnu = $this->assistant->repondreLocalement('Détail du ticket TCK-2026-999');

        $this->assertStringContainsString('Aucun ticket trouvé avec la référence TCK-2026-999', $inconnu);
    }

    public function test_les_tickets_personnels_sont_limites_a_l_utilisateur_connecte(): void
    {
        [$direction, $service, $agent] = $this->organisation();
        $autreAgent = $this->creerAgent('AG-2026-002', 'Marie', 'Rasoa', $direction, $service);

        $this->creerTicket('TCK-2026-001', $agent, null, 'ouvert');
        $this->creerTicket('TCK-2026-002', $autreAgent, null, 'ouvert');

        $utilisateur = $this->creerUtilisateur('jean.rakoto', 'jean.rakoto@dgsr.mg', $agent);

        $reponse = $this->assistant->repondreLocalement(
            'Mes tickets',
            ['utilisateur'],
            $utilisateur->id_utilisateur,
        );

        $this->assertStringContainsString('Vos tickets (1, dont 1 non clôturé(s)) :', $reponse);
        $this->assertStringContainsString('TCK-2026-001', $reponse);
        $this->assertStringNotContainsString('TCK-2026-002', $reponse);

        $sansAgent = $this->creerUtilisateur('sans.agent', 'sans.agent@dgsr.mg');

        $reponseSansAgent = $this->assistant->repondreLocalement(
            'Mes tickets',
            ['utilisateur'],
            $sansAgent->id_utilisateur,
        );

        $this->assertStringContainsString('associé à aucun agent', $reponseSansAgent);
    }

    public function test_le_detail_des_comptes_est_reserve_aux_administrateurs_et_gestionnaires(): void
    {
        [$direction, $service, $agent] = $this->organisation();
        $utilisateur = $this->creerUtilisateur('jean.rakoto', 'jean.rakoto@dgsr.mg', $agent);
        $utilisateur->roles()->attach(Role::create(['nom_role' => 'utilisateur'])->id_role);

        $question = 'Liste des comptes utilisateurs';

        $reponseSimple = $this->assistant->repondreLocalement(
            $question,
            ['utilisateur'],
            $utilisateur->id_utilisateur,
        );

        $this->assertStringContainsString('Comptes utilisateurs : 1 au total, 1 actifs.', $reponseSimple);
        $this->assertStringContainsString('réservé aux administrateurs et gestionnaires de parc', $reponseSimple);
        $this->assertStringNotContainsString('jean.rakoto@dgsr.mg', $reponseSimple);

        foreach (['admin', 'gestionnaire_parc'] as $role) {
            $reponseGestion = $this->assistant->repondreLocalement(
                $question,
                [$role],
                $utilisateur->id_utilisateur,
            );

            $this->assertStringContainsString('jean.rakoto@dgsr.mg', $reponseGestion);
            $this->assertStringContainsString('rôles : utilisateur', $reponseGestion);
        }
    }

    public function test_les_questions_d_action_ne_sont_pas_traitees_comme_des_donnees(): void
    {
        $this->assertFalse($this->assistant->estQuestionDonnees('Comment supprimer un ticket ?'));
        $this->assertFalse($this->assistant->estQuestionDonnees('Comment créer un équipement ?'));
        $this->assertTrue($this->assistant->estQuestionDonnees('Combien de tickets ouverts ?'));
        $this->assertTrue($this->assistant->estQuestionDonnees('Fiche de l’équipement GPI-2026-0001'));
        $this->assertTrue($this->assistant->estQuestionDonnees('Quelles données contient la base ?'));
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

    private function creerEquipement(
        string $code,
        string $designation,
        string $statut,
        float $prix,
        ?Agent $agent = null,
        ?Service $service = null,
        ?Direction $direction = null,
    ): Equipement {
        $equipement = Equipement::create([
            'code_inventaire' => $code,
            'designation' => $designation,
            'date_acquisition' => today()->subYear(),
            'prix_acquisition' => $prix,
            'statut' => $statut,
            'id_direction' => $direction?->id_direction,
            'id_service' => $service?->id_service,
        ]);

        if ($agent) {
            Affectation::create([
                'date_affectation' => today()->subMonth(),
                'id_equipement' => $equipement->id_equipement,
                'id_agent' => $agent->id_agent,
            ]);
        }

        return $equipement;
    }

    private function creerTicket(
        string $reference,
        Agent $agent,
        ?Equipement $equipement,
        string $statut,
        string $priorite = 'moyenne',
    ): Ticket {
        return Ticket::create([
            'reference_ticket' => $reference,
            'titre' => 'Écran noir sur portable',
            'motif' => 'Écran noir',
            'description' => 'Le poste ne démarre plus.',
            'priorite' => $priorite,
            'date_creation' => today(),
            'statut' => $statut,
            'id_agent' => $agent->id_agent,
            'id_equipement' => $equipement?->id_equipement,
            'id_direction' => $agent->id_direction,
            'id_service' => $agent->id_service,
        ]);
    }
}
