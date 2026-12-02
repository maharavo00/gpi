<?php

namespace App\Services;

use App\Models\Achat;
use App\Models\Affectation;
use App\Models\Agent;
use App\Models\Batiment;
use App\Models\Direction;
use App\Models\Equipement;
use App\Models\Fournisseur;
use App\Models\InstallationLogiciel;
use App\Models\Inventaire;
use App\Models\JournalActivite;
use App\Models\Licence;
use App\Models\Localisation;
use App\Models\Logiciel;
use App\Models\Maintenance;
use App\Models\Mouvement;
use App\Models\Notification;
use App\Models\Service;
use App\Models\Site;
use App\Models\Ticket;
use App\Models\Utilisateur;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Throwable;

/**
 * Construit un contexte de lecture seule à partir de la base GPI.
 * Aucune méthode n'écrit, ne modifie ou ne supprime de donnée.
 */
class AssistantDatabaseService
{
    private const LIMITE = 8;

    private const STATUTS_EQUIPEMENT = [
        'en_service' => 'en service',
        'en_stock' => 'en stock',
        'en_maintenance' => 'en maintenance',
        'reforme' => 'réformé',
        'perdu' => 'perdu',
        'reserve' => 'réservé',
    ];

    private const STATUTS_TICKET = [
        'ouvert' => 'ouvert',
        'en_cours' => 'en cours',
        'resolu' => 'résolu',
        'ferme' => 'fermé',
    ];

    private const PRIORITES = [
        'basse' => 'basse',
        'moyenne' => 'moyenne',
        'haute' => 'haute',
        'critique' => 'critique',
    ];

    private const STATUTS_MAINTENANCE = [
        'demandee' => 'demandée',
        'planifiee' => 'planifiée',
        'en_cours' => 'en cours',
        'en_attente_piece' => 'en attente de pièce',
        'terminee' => 'terminée',
        'succes' => 'succès',
        'hors_service' => 'hors service',
        'annulee' => 'annulée',
    ];

    private const STATUTS_ACHAT = [
        'commande' => 'commandé',
        'livre' => 'livré',
        'annule' => 'annulé',
    ];

    /**
     * Texte injecté dans le prompt du modèle (quand une clé est configurée).
     */
    public function contexte(string $question, array $roles = [], ?int $idUtilisateur = null): ?string
    {
        if (! $this->estQuestionDonnees($question)) {
            return null;
        }

        try {
            $global = $this->resumeGlobal();
            $texte = "INSTANTANÉ DE LA BASE GPI (lecture seule, {$global['date']->format('d/m/Y à H:i')})\n"
                .$this->texteGlobal($global);

            $detail = $this->reponseDetaillee($question, $roles, $idUtilisateur);
            if ($detail !== null) {
                $texte .= "\n\nDÉTAILS PERTINENTS POUR LA QUESTION :\n".$detail;
            }

            return $texte;
        } catch (Throwable) {
            return null;
        }
    }

    /**
     * Réponse déterministe calculée sur la base, utilisée sans clé IA.
     */
    public function repondreLocalement(string $question, array $roles = [], ?int $idUtilisateur = null): ?string
    {
        if (! $this->estQuestionDonnees($question)) {
            return null;
        }

        try {
            $global = $this->resumeGlobal();
            $detail = $this->reponseDetaillee($question, $roles, $idUtilisateur);

            if ($detail !== null) {
                return $detail;
            }

            return $this->texteGlobal($global)
                ."\n\nDonnez un code GPI, une référence TCK, un matricule, un nom ou un indicateur pour une réponse plus ciblée. Source : base GPI, lecture seule.";
        } catch (Throwable) {
            return null;
        }
    }

    public function estQuestionDonnees(string $question): bool
    {
        $n = $this->normaliser($question);

        // Une demande d'action reste une procédure, même si elle nomme un objet.
        if (preg_match('/\b(supprimer|restaurer|ajouter|creer|modifier|affecter|enregistrer|valider|envoyer|changer|mettre a jour)\b/u', $n)
            && ! preg_match('/\b(combien|nombre|total|liste|quels|quelles|quel|quelle)\b/u', $n)) {
            return false;
        }

        if ($this->identifiants($question) !== []) {
            return true;
        }

        if (preg_match('/\b(comment|procedure|etapes|ou voir|ou puis-je|documentation|explique)\b/u', $n)) {
            return false;
        }

        if (preg_match('/\b(role|roles|droit|droits|permission|permissions)\b/u', $n)) {
            return false;
        }

        $motsCles = [
            'combien', 'nombre', 'total', 'statistique', 'statistiques', 'resume', 'bilan', 'liste',
            'quels', 'quelles', 'quel', 'quelle', 'donne', 'affiche', 'montre', 'dernier', 'derniers',
            'derniere', 'dernieres', 'actuel', 'actuels', 'actuelle', 'actuelles', 'stock', 'ouvert',
            'ouverts', 'ouverte', 'critique', 'critiques', 'valeur', 'montant', 'budget', 'garantie',
            'garanties', 'affectation', 'affectations', 'affecte', 'affectes', 'utilise', 'utilisent',
            'logiciel', 'logiciels', 'licence', 'licences', 'inventaire', 'inventaires', 'fournisseur',
            'fournisseurs', 'achat', 'achats', 'maintenance', 'maintenances', 'ticket', 'tickets',
            'equipement', 'equipements', 'materiel', 'materiels', 'agent', 'agents', 'direction',
            'directions', 'service', 'services', 'site', 'sites', 'batiment', 'batiments', 'utilisateur',
            'utilisateurs', 'notification', 'notifications', 'journal', 'mouvement', 'mouvements',
            'repartition', 'top', 'classement', 'recherche', 'rechercher', 'cherche', 'trouve',
            'donnees',
        ];

        foreach ($motsCles as $motCle) {
            if (preg_match('/\b'.preg_quote($motCle, '/').'\b/u', $n)) {
                return true;
            }
        }

        foreach (['qui est', 'qui utilise', 'qui possede', 'plus cher', 'plus chers'] as $expression) {
            if (str_contains($n, $expression)) {
                return true;
            }
        }

        return false;
    }

    private function reponseDetaillee(string $question, array $roles, ?int $idUtilisateur): ?string
    {
        $n = $this->normaliser($question);
        $ids = $this->identifiants($question);

        if ($ids['ticket'] ?? null) {
            return $this->detailTicket($ids['ticket']);
        }

        if ($ids['equipement'] ?? null) {
            return $this->detailEquipement($ids['equipement']);
        }

        if ($ids['agent'] ?? null) {
            return $this->detailAgent($ids['agent']);
        }

        $agentUnique = $this->agentDepuisQuestion($question);
        if ($agentUnique && preg_match('/\b(qui est|qui sont|fiche|detail|informations?)\b/u', $n)) {
            return $this->ficheAgent($agentUnique);
        }

        if (preg_match('/\b(mes|mon|ma)\s+tickets?\b/u', $n)) {
            if (preg_match('/\b(ouvert|ouverts|en cours|resolu|resolus|ferme|fermes|critique|critiques|priorite|aujourd hui|ce mois|cette annee|non resolu|non resolus)\b/u', $n)) {
                return $this->reponseTickets($question, $idUtilisateur);
            }

            return $this->mesTickets($idUtilisateur);
        }

        if (preg_match('/\b(mes|mon|ma)\s+(equipements?|materiels?|appareils?)\b/u', $n)) {
            return $this->mesEquipements($idUtilisateur);
        }

        if (preg_match('/\bjournal\b/u', $n)) {
            return $this->reponseJournal();
        }

        if (preg_match('/\b(valeur|montant|cout|prix|budget)\b/u', $n)) {
            if (preg_match('/\b(parc|equipement|materiel)\b/u', $n)) {
                return $this->reponseValeurParc();
            }
            if (preg_match('/\b(achat|fournisseur|facture|commande)\b/u', $n)) {
                return $this->reponseAchats($question);
            }
        }

        if (preg_match('/\bgarantie/u', $n)) {
            return $this->reponseGaranties();
        }

        if (preg_match('/\b(logiciel|licence|installation)/u', $n)) {
            return $this->reponseLogiciels($question);
        }

        if (preg_match('/\b(achat|fournisseur|facture|commande)/u', $n)) {
            return $this->reponseAchats($question);
        }

        if (preg_match('/\binventaire/u', $n)) {
            return $this->reponseInventaires();
        }

        if (preg_match('/\b(mouvement|historique)/u', $n)) {
            return $this->reponseMouvements($question);
        }

        if (preg_match('/\b(maintenance|intervention|reparation)/u', $n)) {
            return $this->reponseMaintenances($question);
        }

        if (preg_match('/\bagent/u', $n) && preg_match('/\b(plus de tickets|plus grand nombre de tickets|classe.*tickets)/u', $n)) {
            return $this->reponseAgents($question);
        }

        if (preg_match('/\b(ticket|assistance|panne|demande)/u', $n)) {
            return $this->reponseTickets($question, $idUtilisateur);
        }

        if (preg_match('/\b(equipement|materiel|appareil|parc|stock|affectation|affecte|utilise)/u', $n)) {
            return $this->reponseEquipements($question);
        }

        if (preg_match('/\b(agent|personnel|employe|matricule)/u', $n)) {
            return $this->reponseAgents($question);
        }

        if (preg_match('/\b(direction|service|site|batiment|localisation)/u', $n)) {
            return $this->reponseOrganisation($question);
        }

        if (preg_match('/\b(utilisateur|compte)/u', $n)) {
            return $this->reponseUtilisateurs($question, $roles);
        }

        if (preg_match('/\bnotification/u', $n)) {
            return $this->reponseNotifications($idUtilisateur);
        }

        return $this->rechercheGlobale($question);
    }

    private function resumeGlobal(): array
    {
        $statutsEquipement = $this->compterPar(Equipement::class, 'statut');
        $statutsTicket = $this->compterPar(Ticket::class, 'statut');
        $prioritesTicket = $this->compterPar(Ticket::class, 'priorite');
        $statutsMaintenance = $this->compterPar(Maintenance::class, 'statut');
        $statutsAchat = $this->compterPar(Achat::class, 'statut');
        $statutsInventaire = $this->compterPar(Inventaire::class, 'statut');
        $typesMouvement = $this->compterPar(Mouvement::class, 'type_mouvement');

        $equipements = Equipement::count();
        $valeurParc = (float) Equipement::sum('prix_acquisition');
        $garantiesProches = Equipement::whereNotNull('garantie_fin')
            ->whereBetween('garantie_fin', [today(), today()->copy()->addDays(60)])
            ->count();

        $tickets = Ticket::count();
        $ticketsNonClotures = Ticket::whereIn('statut', ['ouvert', 'en_cours'])->count();
        $maintenances = Maintenance::count();
        $maintenancesActives = Maintenance::whereIn('statut', ['demandee', 'planifiee', 'en_cours', 'en_attente_piece'])->count();
        $affectationsActives = Affectation::whereNull('date_fin')->count();

        $agents = Agent::count();
        $agentsActifs = Agent::where('statut', 'actif')->count();
        $utilisateurs = Utilisateur::count();
        $utilisateursActifs = Utilisateur::where('actif', true)->count();

        $achats = Achat::count();
        $montantAchats = (float) Achat::sum('montant_total');
        $moyenneAchat = $achats > 0 ? $montantAchats / $achats : 0.0;
        $appreciation = Achat::whereNotNull('appreciation')->avg('appreciation');

        $logiciels = Logiciel::count();
        $installations = InstallationLogiciel::where('statut', 'installe')->count();
        $depassementsLicence = Logiciel::query()
            ->withCount(['installations as installations_actives' => fn ($q) => $q->where('statut', 'installe')])
            ->get()
            ->filter(fn (Logiciel $logiciel) => $logiciel->nb_utilisateurs_max !== null
                && $logiciel->installations_actives > $logiciel->nb_utilisateurs_max)
            ->count();

        $inventaires = Inventaire::count();
        $inventairesEnCours = Inventaire::where('statut', 'en_cours')->count();
        $mouvements = Mouvement::count();

        return [
            'date' => now(),
            'equipements' => [
                'total' => $equipements,
                'valeur' => $valeurParc,
                'statuts' => $statutsEquipement,
                'garanties_proches' => $garantiesProches,
                'par_direction' => $this->equipementsParDirection(),
                'par_categorie' => $this->equipementsParCategorie(),
            ],
            'tickets' => [
                'total' => $tickets,
                'non_clotures' => $ticketsNonClotures,
                'statuts' => $statutsTicket,
                'priorites' => $prioritesTicket,
                'par_service' => $this->ticketsParService(),
            ],
            'maintenances' => [
                'total' => $maintenances,
                'actives' => $maintenancesActives,
                'statuts' => $statutsMaintenance,
            ],
            'affectations_actives' => $affectationsActives,
            'agents' => [
                'total' => $agents,
                'actifs' => $agentsActifs,
                'par_direction' => $this->agentsParDirection(),
            ],
            'utilisateurs' => [
                'total' => $utilisateurs,
                'actifs' => $utilisateursActifs,
            ],
            'directions' => Direction::count(),
            'services' => Service::count(),
            'sites' => Site::count(),
            'batiments' => Batiment::count(),
            'localisations' => Localisation::count(),
            'achats' => [
                'total' => $achats,
                'montant' => $montantAchats,
                'moyenne' => $moyenneAchat,
                'appreciation' => $appreciation !== null ? round((float) $appreciation, 2) : null,
                'statuts' => $statutsAchat,
            ],
            'fournisseurs' => Fournisseur::count(),
            'logiciels' => [
                'total' => $logiciels,
                'installations' => $installations,
                'depassements' => $depassementsLicence,
            ],
            'inventaires' => [
                'total' => $inventaires,
                'en_cours' => $inventairesEnCours,
                'statuts' => $statutsInventaire,
            ],
            'mouvements' => [
                'total' => $mouvements,
                'types' => $typesMouvement,
            ],
        ];
    }

    private function texteGlobal(array $g): string
    {
        $equipements = $g['equipements'];
        $tickets = $g['tickets'];
        $maintenances = $g['maintenances'];
        $achats = $g['achats'];
        $logiciels = $g['logiciels'];

        $lignes = [
            'PARC : '.$equipements['total'].' équipements, valeur '.$this->argent($equipements['valeur']).'.',
            'Statuts du parc : '.$this->phraseDistribution($equipements['statuts'], self::STATUTS_EQUIPEMENT).'.',
            'Garanties : '.$equipements['garanties_proches'].' expirent dans les 60 prochains jours.',
            'ASSISTANCE : '.$tickets['total'].' tickets, dont '.$tickets['non_clotures'].' non clôturés.',
            'Statuts des tickets : '.$this->phraseDistribution($tickets['statuts'], self::STATUTS_TICKET).'.',
            'Priorités des tickets : '.$this->phraseDistribution($tickets['priorites'], self::PRIORITES).'.',
            'MAINTENANCES : '.$maintenances['total'].' au total, dont '.$maintenances['actives'].' actives.',
            'Statuts des maintenances : '.$this->phraseDistribution($maintenances['statuts'], self::STATUTS_MAINTENANCE).'.',
            'AFFECTATIONS : '.$g['affectations_actives'].' affectations actives.',
            'ORGANISATION : '.$g['agents']['total'].' agents ('.$g['agents']['actifs'].' actifs), '
                .$g['utilisateurs']['total'].' comptes utilisateurs, '.$g['directions'].' directions, '
                .$g['services'].' services, '.$g['sites'].' sites, '.$g['batiments'].' bâtiments et '
                .$g['localisations'].' localisations.',
            'ACHATS : '.$achats['total'].' achats, montant total '.$this->argent($achats['montant'])
                .', moyenne '.$this->argent($achats['moyenne'])
                .($achats['appreciation'] !== null ? ', appréciation moyenne '.$achats['appreciation'].'/5' : '').'.',
            'Statuts des achats : '.$this->phraseDistribution($achats['statuts'], self::STATUTS_ACHAT).'.',
            'FOURNISSEURS : '.$g['fournisseurs'].'.',
            'LOGICIELS : '.$logiciels['total'].' logiciels, '.$logiciels['installations']
                .' installations actives, '.$logiciels['depassements'].' dépassement(s) de licence.',
            'INVENTAIRES : '.$g['inventaires']['total'].', dont '.$g['inventaires']['en_cours'].' en cours.',
            'Statuts des inventaires : '.$this->phraseDistribution($g['inventaires']['statuts']).'.',
            'MOUVEMENTS : '.$g['mouvements']['total'].' mouvements ('.$this->phraseDistribution($g['mouvements']['types']).').',
            'Équipements par direction : '.$this->phraseDistribution($equipements['par_direction']).'.',
            'Tickets par service : '.$this->phraseDistribution($tickets['par_service']).'.',
            'Agents par direction : '.$this->phraseDistribution($g['agents']['par_direction']).'.',
        ];

        return implode("\n", $lignes);
    }

    private function compterPar(string $classe, string $colonne): array
    {
        return $classe::query()
            ->selectRaw("`{$colonne}` as cle, count(*) as total")
            ->whereNotNull($colonne)
            ->groupBy($colonne)
            ->pluck('total', 'cle')
            ->map(fn ($total) => (int) $total)
            ->all();
    }

    private function equipementsParDirection(): array
    {
        return Equipement::with([
            'direction', 'affectationActive.direction', 'affectationActive.agent.direction',
        ])->get()
            ->groupBy(fn (Equipement $e) => $e->directionEnVigueur()?->code_direction ?? 'Non renseignée')
            ->map->count()
            ->sortDesc()
            ->take(6)
            ->all();
    }

    private function equipementsParCategorie(): array
    {
        return Equipement::query()
            ->join('categories', 'equipements.id_categorie', '=', 'categories.id_categorie')
            ->selectRaw('categories.nom_categorie as cle, count(*) as total')
            ->groupBy('categories.nom_categorie')
            ->orderByDesc('total')
            ->limit(6)
            ->pluck('total', 'cle')
            ->map(fn ($total) => (int) $total)
            ->all();
    }

    private function ticketsParService(): array
    {
        return Ticket::query()
            ->join('services', 'tickets.id_service', '=', 'services.id_service')
            ->selectRaw('services.nom_service as cle, count(*) as total')
            ->groupBy('services.nom_service')
            ->orderByDesc('total')
            ->limit(6)
            ->pluck('total', 'cle')
            ->map(fn ($total) => (int) $total)
            ->all();
    }

    private function agentsParDirection(): array
    {
        return Agent::query()
            ->leftJoin('directions', 'agents.id_direction', '=', 'directions.id_direction')
            ->selectRaw("coalesce(directions.code_direction, 'Non renseigné') as cle, count(*) as total")
            ->groupBy('directions.code_direction')
            ->orderByDesc('total')
            ->limit(6)
            ->pluck('total', 'cle')
            ->map(fn ($total) => (int) $total)
            ->all();
    }

    private function phraseDistribution(array $valeurs, array $libelles = []): string
    {
        if ($valeurs === []) {
            return 'aucune donnée';
        }

        return collect($valeurs)
            ->map(fn ($total, $cle) => ($libelles[(string) $cle] ?? $this->libelle($cle)).' : '.$total)
            ->implode(' · ');
    }

    private function libelle(string $valeur): string
    {
        return ucfirst(str_replace('_', ' ', $valeur));
    }

    private function normaliser(string $texte): string
    {
        return Str::lower(Str::ascii(trim($texte)));
    }

    private function identifiants(string $question): array
    {
        $ids = [];

        if (preg_match('/\b(GPI-\d+(?:-\d+)*)\b/i', $question, $m)) {
            $ids['equipement'] = strtoupper($m[1]);
        }
        if (preg_match('/\b(TCK-\d{4}-\d+)\b/i', $question, $m)) {
            $ids['ticket'] = strtoupper($m[1]);
        }
        if (preg_match('/\b(AG-\d{4}-\d+)\b/i', $question, $m)) {
            $ids['agent'] = strtoupper($m[1]);
        }

        return $ids;
    }

    private function tokensPertinents(string $question): array
    {
        $mots = preg_split('/[^a-z0-9]+/', $this->normaliser($question)) ?: [];

        $ignores = [
            'le', 'la', 'les', 'un', 'une', 'des', 'de', 'du', 'au', 'aux', 'et', 'ou', 'a', 'en', 'dans',
            'sur', 'sous', 'par', 'pour', 'avec', 'sans', 'ce', 'cet', 'cette', 'ces', 'mon', 'ma', 'mes',
            'ton', 'ta', 'tes', 'son', 'sa', 'ses', 'notre', 'nos', 'votre', 'vos', 'leur', 'leurs', 'est',
            'sont', 'ete', 'avoir', 'fait', 'faire', 'quel', 'quelle', 'quels', 'quelles', 'que', 'qui', 'quoi',
            'dont', 'ou', 'comment', 'pourquoi', 'quand', 'combien', 'nombre', 'total', 'liste', 'donne',
            'affiche', 'montre', 'resume', 'bilan', 'statistique', 'statistiques', 'detail',
            'details', 'information', 'informations', 'info', 'infos', 'peux', 'tu', 'je', 'veux', 'savoir',
            'recherche', 'rechercher', 'cherche', 'trouve', 'vous', 'plait', 'plus', 'moins', 'cher',
            'chers', 'top', 'classement', 'repartition', 'actuel', 'actuels', 'actuelle', 'actuelles', 'dernier',
            'derniers', 'derniere', 'dernieres', 'tous', 'toutes', 'tout', 'toute', 'chaque', 'dun', 'dune',
            'equipement', 'equipements', 'materiel', 'materiels', 'appareil', 'appareils', 'parc', 'stock',
            'ticket', 'tickets', 'maintenance', 'maintenances', 'agent', 'agents', 'direction', 'directions',
            'service', 'services', 'site', 'sites', 'batiment', 'batiments', 'localisation', 'localisations',
            'fournisseur', 'fournisseurs', 'achat', 'achats', 'logiciel', 'logiciels', 'licence', 'licences',
            'inventaire', 'inventaires', 'mouvement', 'mouvements', 'utilisateur', 'utilisateurs',
            'notification', 'notifications', 'journal', 'valeur', 'montant', 'budget', 'garantie', 'garanties',
            'affectation', 'affectations', 'affecte', 'affectes', 'utilise', 'utilisent', 'critique', 'critiques',
            'ouvert', 'ouverts', 'ouverte', 'gpi', 'tck', 'ag', 'base', 'donnees', 'donnee',
        ];

        $tokens = [];
        foreach ($mots as $mot) {
            $mot = trim($mot);
            if ($mot === '' || strlen($mot) < 2 || ctype_digit($mot) || in_array($mot, $ignores, true)) {
                continue;
            }
            $tokens[] = $mot;
        }

        return array_slice(array_values(array_unique($tokens)), 0, 5);
    }

    private function agentDepuisQuestion(string $question): ?Agent
    {
        $tokens = $this->tokensPertinents($question);
        if ($tokens === []) {
            return null;
        }

        if (count($tokens) >= 2) {
            $exacts = Agent::query()
                ->where(function (Builder $q) use ($tokens) {
                    foreach ($tokens as $token) {
                        $q->whereRaw("lower(concat(prenom, ' ', nom_naiss)) like ?", ["%{$token}%"]);
                    }
                })
                ->limit(3)
                ->get();

            if ($exacts->count() === 1) {
                return $exacts->first();
            }
        }

        $agents = Agent::query()
            ->where(function (Builder $q) use ($tokens) {
                foreach ($tokens as $token) {
                    $q->orWhere('nom_naiss', 'like', "%{$token}%")
                        ->orWhere('prenom', 'like', "%{$token}%")
                        ->orWhere('matricule', 'like', "%{$token}%")
                        ->orWhere('email', 'like', "%{$token}%");
                }
            })
            ->limit(3)
            ->get();

        return $agents->count() === 1 ? $agents->first() : null;
    }

    private function serviceDepuisQuestion(string $question): ?Service
    {
        $tokens = $this->tokensPertinents($question);
        if ($tokens === []) {
            return null;
        }

        $services = Service::query()
            ->where(function (Builder $q) use ($tokens) {
                foreach ($tokens as $token) {
                    $q->orWhere('code_service', 'like', "%{$token}%")
                        ->orWhere('nom_service', 'like', "%{$token}%");
                }
            })
            ->limit(3)
            ->get();

        return $services->count() === 1 ? $services->first() : null;
    }

    private function directionDepuisQuestion(string $question): ?Direction
    {
        $tokens = $this->tokensPertinents($question);
        if ($tokens === []) {
            return null;
        }

        $directions = Direction::query()
            ->where(function (Builder $q) use ($tokens) {
                foreach ($tokens as $token) {
                    $q->orWhere('code_direction', 'like', "%{$token}%")
                        ->orWhere('nom_direction', 'like', "%{$token}%");
                }
            })
            ->limit(3)
            ->get();

        return $directions->count() === 1 ? $directions->first() : null;
    }

    private function argent(mixed $montant): string
    {
        return number_format((float) $montant, 0, ',', ' ').' Ar';
    }

    private function date(mixed $date): string
    {
        return $date ? $date->format('d/m/Y') : '—';
    }

    private function limiteQuestion(string $normalise): int
    {
        return preg_match('/\b(dernier|derniere)\b/u', $normalise) ? 1 : self::LIMITE;
    }

    private function texte(?string $texte, int $longueur = 220): string
    {
        $texte = trim(strip_tags((string) $texte));

        return $texte === '' ? '—' : Str::limit($texte, $longueur);
    }

    private function statutEquipement(?string $statut): string
    {
        return self::STATUTS_EQUIPEMENT[$statut] ?? $this->libelle((string) $statut);
    }

    private function statutTicket(?string $statut): string
    {
        return self::STATUTS_TICKET[$statut] ?? $this->libelle((string) $statut);
    }

    private function priorite(?string $priorite): string
    {
        return self::PRIORITES[$priorite] ?? $this->libelle((string) $priorite);
    }

    private function statutMaintenance(?string $statut): string
    {
        return self::STATUTS_MAINTENANCE[$statut] ?? $this->libelle((string) $statut);
    }

    private function statutAchat(?string $statut): string
    {
        return self::STATUTS_ACHAT[$statut] ?? $this->libelle((string) $statut);
    }

    private function ligneEquipement(Equipement $e): string
    {
        $parties = [
            trim(($e->code_inventaire ?? 'Sans code').' — '.($e->designation ?? 'Sans désignation')),
            $this->statutEquipement($e->statut),
        ];

        if ($e->categorie) {
            $parties[] = $e->categorie->nom_categorie;
        }
        $service = $e->serviceEnVigueur();
        $direction = $e->directionEnVigueur();
        if ($service) {
            $parties[] = $service->nom_service;
        } elseif ($direction) {
            $parties[] = $direction->code_direction;
        }
        if ($e->affectationActive?->agent) {
            $parties[] = 'utilisé par '.$e->affectationActive->agent->nom_complet;
        } elseif ($e->affectationActive) {
            $parties[] = 'affecté sans agent';
        }
        if ($e->prix_acquisition !== null) {
            $parties[] = $this->argent($e->prix_acquisition);
        }

        return '- '.implode(' · ', array_filter($parties));
    }

    private function ligneTicket(Ticket $t): string
    {
        $parties = [
            $t->reference_ticket ?? 'Sans référence',
            $t->titre ?: $this->texte($t->motif, 70),
            'statut '.$this->statutTicket($t->statut),
            'priorité '.$this->priorite($t->priorite),
        ];

        if ($t->agent) {
            $parties[] = 'demandeur '.$t->agent->nom_complet;
        }
        if ($t->equipement) {
            $parties[] = 'équipement '.$t->equipement->code_inventaire;
        }
        $parties[] = 'créé le '.$this->date($t->date_creation);

        return '- '.implode(' · ', array_filter($parties));
    }

    private function ligneAgent(Agent $a): string
    {
        $parties = [
            $a->matricule ?? 'Sans matricule',
            $a->nom_complet,
            $a->fonction ?: 'fonction non renseignée',
            $a->service?->nom_service ?? 'service non renseigné',
            $a->direction?->code_direction ?? 'direction non renseignée',
            'statut '.$this->libelle((string) $a->statut),
        ];

        return '- '.implode(' · ', array_filter($parties));
    }

    private function ligneMaintenance(Maintenance $m): string
    {
        $parties = [
            'Maintenance #'.$m->id_maintenance,
            $m->equipement?->code_inventaire ?? 'équipement non renseigné',
            $this->statutMaintenance($m->statut),
        ];

        if ($m->technicien) {
            $parties[] = 'technicien '.$m->technicien;
        }
        if ($m->date_demande) {
            $parties[] = 'demandée le '.$this->date($m->date_demande);
        }
        $parties[] = $this->texte($m->description_probleme, 90);

        return '- '.implode(' · ', array_filter($parties));
    }

    private function detailTicket(string $reference): string
    {
        $t = Ticket::with([
            'agent.service', 'agent.direction', 'equipement', 'direction', 'service', 'site',
            'commentaires.utilisateur.agent',
        ])->where('reference_ticket', $reference)->first();

        if (! $t) {
            return "Aucun ticket trouvé avec la référence {$reference} dans la base GPI.";
        }

        $lignes = [
            "Ticket {$t->reference_ticket} — ".($t->titre ?: 'sans titre'),
            '- Statut : '.$this->statutTicket($t->statut).' · Priorité : '.$this->priorite($t->priorite),
            '- Motif : '.$this->texte($t->motif, 180),
            '- Créé le : '.$this->date($t->date_creation).($t->date_cloture ? ' · Clôturé le : '.$this->date($t->date_cloture) : ''),
        ];

        if ($t->agent) {
            $lignes[] = '- Demandeur : '.$t->agent->nom_complet
                .' ('.$t->agent->matricule.')'
                .($t->agent->service ? ' · service '.$t->agent->service->nom_service : '')
                .($t->agent->direction ? ' · direction '.$t->agent->direction->code_direction : '');
        }
        if ($t->equipement) {
            $lignes[] = '- Équipement : '.$t->equipement->code_inventaire.' — '.$t->equipement->designation;
        }
        if ($t->service || $t->direction || $t->site) {
            $lignes[] = '- Rattachement : '
                .($t->service?->nom_service ?? 'service non renseigné').' · '
                .($t->direction?->code_direction ?? 'direction non renseignée').' · '
                .($t->site?->nom_site ?? 'site non renseigné');
        }
        $lignes[] = '- Description : '.$this->texte($t->description, 260);
        $lignes[] = '- Commentaires : '.$t->commentaires->count();
        foreach ($t->commentaires->sortByDesc('date_commentaire')->take(3) as $commentaire) {
            $lignes[] = '  - '.$this->date($commentaire->date_commentaire)
                .' · '.($commentaire->utilisateur?->agent?->nom_complet ?? $commentaire->utilisateur?->username ?? 'utilisateur inconnu')
                .' : '.$this->texte($commentaire->contenu, 140);
        }

        $lignes[] = '';
        $lignes[] = 'Source : base GPI, lecture seule.';

        return implode("\n", $lignes);
    }

    private function detailEquipement(string $code): string
    {
        $e = Equipement::with([
            'categorie', 'marque', 'modele', 'service', 'direction', 'fournisseur',
            'localisation.batiment.site',
            'affectationActive.direction', 'affectationActive.service',
            'affectationActive.agent.direction', 'affectationActive.agent.service',
        ])->where('code_inventaire', $code)->first();

        if (! $e) {
            return "Aucun équipement trouvé avec le code {$code} dans la base GPI.";
        }

        $tickets = $e->tickets()->latest('id_ticket')->get();
        $ticketsOuverts = $tickets->whereIn('statut', ['ouvert', 'en_cours'])->count();
        $maintenances = $e->maintenances()->latest('id_maintenance')->get();
        $maintenancesActives = $maintenances->whereIn('statut', ['demandee', 'planifiee', 'en_cours', 'en_attente_piece'])->count();
        $installations = $e->installations()->with('logiciel')->where('statut', 'installe')->get();
        $mouvements = $e->mouvements()->latest('date_mouvement')->limit(3)->get();

        $lignes = [
            "Équipement {$e->code_inventaire} — ".($e->designation ?: 'sans désignation'),
            '- Statut : '.$this->statutEquipement($e->statut),
            '- Catégorie : '.($e->categorie?->nom_categorie ?? '—')
                .' · Marque : '.($e->marque?->nom_marque ?? '—')
                .' · Modèle : '.($e->modele?->nom_modele ?? '—'),
        ];

        if ($e->numero_serie) {
            $lignes[] = '- Numéro de série : '.$e->numero_serie;
        }
        $lignes[] = '- Rattachement : '.($e->serviceEnVigueur()?->nom_service ?? 'service non renseigné')
            .' · '.($e->directionEnVigueur()?->code_direction ?? 'direction non renseignée');
        if ($e->localisation) {
            $lignes[] = '- Localisation : '.$e->localisation->nom_localisation
                .($e->localisation->batiment ? ' · '.$e->localisation->batiment->nom_batiment : '')
                .($e->localisation->batiment?->site ? ' · '.$e->localisation->batiment->site->nom_site : '');
        }
        $affectation = $e->affectationActive;
        if ($affectation?->agent) {
            $lignes[] = '- Utilisateur actuel : '.$affectation->agent->nom_complet
                .' (depuis le '.$this->date($affectation->date_affectation).')';
        } elseif ($affectation) {
            $lignes[] = '- Affectation actuelle : '.($e->serviceEnVigueur()?->nom_service ?? 'service non renseigné')
                .' · '.($e->directionEnVigueur()?->code_direction ?? 'direction non renseignée')
                .' (sans agent, depuis le '.$this->date($affectation->date_affectation).')';
        } else {
            $lignes[] = '- Utilisateur actuel : aucun (matériel non affecté)';
        }
        $lignes[] = '- Acquisition : '.$this->date($e->date_acquisition).' · Valeur : '.$this->argent($e->prix_acquisition);
        $lignes[] = '- Garantie : '.$this->date($e->garantie_debut).' → '.$this->date($e->garantie_fin);
        $lignes[] = '- Tickets : '.$tickets->count().' (dont '.$ticketsOuverts.' non clôturé(s))'
            .' · Maintenances : '.$maintenances->count().' (dont '.$maintenancesActives.' active(s))';

        if ($installations->isNotEmpty()) {
            $lignes[] = '- Logiciels installés : '.$installations
                ->map(fn ($i) => $i->logiciel?->nom.($i->version_installee ? ' '.$i->version_installee : ''))
                ->filter()->unique()->take(6)->implode(', ');
        }
        if ($mouvements->isNotEmpty()) {
            $lignes[] = '- Derniers mouvements :';
            foreach ($mouvements as $mouvement) {
                $lignes[] = '  - '.$this->date($mouvement->date_mouvement)
                    .' · '.$this->libelle((string) $mouvement->type_mouvement)
                    .($mouvement->motif ? ' — '.$this->texte($mouvement->motif, 100) : '');
            }
        }
        if ($tickets->isNotEmpty()) {
            $lignes[] = '- Derniers tickets :';
            foreach ($tickets->take(3) as $ticket) {
                $lignes[] = '  '.$this->ligneTicket($ticket);
            }
        }
        if ($maintenances->isNotEmpty()) {
            $lignes[] = '- Dernières maintenances :';
            foreach ($maintenances->take(3) as $maintenance) {
                $lignes[] = '  '.$this->ligneMaintenance($maintenance);
            }
        }

        $lignes[] = '';
        $lignes[] = 'Source : base GPI, lecture seule.';

        return implode("\n", $lignes);
    }

    private function detailAgent(string $matricule): string
    {
        $a = Agent::with(['direction', 'service', 'utilisateur.roles'])
            ->where('matricule', $matricule)
            ->first();

        if (! $a) {
            return "Aucun agent trouvé avec le matricule {$matricule} dans la base GPI.";
        }

        return $this->ficheAgent($a);
    }

    private function ficheAgent(Agent $a): string
    {
        $affectations = Affectation::with('equipement')
            ->where('id_agent', $a->id_agent)
            ->whereNull('date_fin')
            ->latest('date_affectation')
            ->get();
        $tickets = Ticket::where('id_agent', $a->id_agent)->get();
        $ticketsOuverts = $tickets->whereIn('statut', ['ouvert', 'en_cours'])->count();

        $lignes = [
            "Agent {$a->matricule} — {$a->nom_complet}",
            '- Fonction : '.($a->fonction ?: 'non renseignée'),
            '- Service : '.($a->service?->nom_service ?? '—').' · Direction : '.($a->direction?->code_direction ?? '—'),
            '- Statut : '.$this->libelle((string) $a->statut),
        ];

        if ($a->telephone || $a->email) {
            $lignes[] = '- Contact : '.implode(' · ', array_filter([$a->telephone, $a->email]));
        }
        if ($a->date_embauche) {
            $lignes[] = '- Date d’embauche : '.$this->date($a->date_embauche);
        }
        if ($a->utilisateur) {
            $lignes[] = '- Compte : '.$a->utilisateur->username
                .' · Rôles : '.($a->utilisateur->roles->pluck('nom_role')->implode(', ') ?: 'aucun');
        } else {
            $lignes[] = '- Compte : aucun compte utilisateur associé';
        }
        if ($affectations->isEmpty()) {
            $lignes[] = '- Équipements affectés : aucun';
        } else {
            $lignes[] = '- Équipements affectés ('.$affectations->count().') :';
            foreach ($affectations->take(self::LIMITE) as $affectation) {
                $lignes[] = '  - '.($affectation->equipement?->code_inventaire ?? '—')
                    .' — '.($affectation->equipement?->designation ?? 'équipement supprimé')
                    .' (depuis le '.$this->date($affectation->date_affectation).')';
            }
        }
        $lignes[] = '- Tickets : '.$tickets->count().' (dont '.$ticketsOuverts.' non clôturé(s))';

        $lignes[] = '';
        $lignes[] = 'Source : base GPI, lecture seule.';

        return implode("\n", $lignes);
    }

    private function mesTickets(?int $idUtilisateur): string
    {
        $utilisateur = $idUtilisateur ? Utilisateur::with('agent')->find($idUtilisateur) : null;
        $agent = $utilisateur?->agent;

        if (! $agent) {
            return 'Votre compte n’est associé à aucun agent : aucun ticket personnel ne peut être listé.';
        }

        $tickets = Ticket::with(['agent', 'equipement'])
            ->where('id_agent', $agent->id_agent)
            ->latest('id_ticket')
            ->get();

        if ($tickets->isEmpty()) {
            return 'Aucun ticket n’est enregistré à votre nom, '.$agent->nom_complet.'.';
        }

        $ouverts = $tickets->whereIn('statut', ['ouvert', 'en_cours'])->count();
        $lignes = [
            'Vos tickets ('.$tickets->count().', dont '.$ouverts.' non clôturé(s)) :',
        ];
        foreach ($tickets->take(self::LIMITE) as $ticket) {
            $lignes[] = $this->ligneTicket($ticket);
        }
        if ($tickets->count() > self::LIMITE) {
            $lignes[] = '- … et '.($tickets->count() - self::LIMITE).' autre(s).';
        }

        return implode("\n", $lignes);
    }

    private function mesEquipements(?int $idUtilisateur): string
    {
        $utilisateur = $idUtilisateur ? Utilisateur::with('agent')->find($idUtilisateur) : null;
        $agent = $utilisateur?->agent;

        if (! $agent) {
            return 'Votre compte n’est associé à aucun agent : aucun équipement personnel ne peut être listé.';
        }

        $affectations = Affectation::with([
            'equipement.categorie', 'equipement.service', 'equipement.direction',
            'equipement.affectationActive.direction', 'equipement.affectationActive.service',
            'equipement.affectationActive.agent.direction', 'equipement.affectationActive.agent.service',
        ])
            ->where('id_agent', $agent->id_agent)
            ->whereNull('date_fin')
            ->latest('date_affectation')
            ->get();

        if ($affectations->isEmpty()) {
            return 'Aucun équipement ne vous est actuellement affecté, '.$agent->nom_complet.'.';
        }

        $lignes = ['Vos équipements affectés ('.$affectations->count().') :'];
        foreach ($affectations->take(self::LIMITE) as $affectation) {
            if ($affectation->equipement) {
                $lignes[] = $this->ligneEquipement($affectation->equipement);
            }
        }

        return implode("\n", $lignes);
    }

    private function reponseValeurParc(): string
    {
        $nombre = Equipement::count();
        $total = (float) Equipement::sum('prix_acquisition');
        $moyenne = $nombre > 0 ? $total / $nombre : 0.0;
        $top = Equipement::with([
            'categorie', 'service', 'affectationActive.service', 'affectationActive.agent.service',
        ])
            ->whereNotNull('prix_acquisition')
            ->orderByDesc('prix_acquisition')
            ->limit(5)
            ->get();

        $lignes = [
            'Valorisation du parc :',
            '- Nombre d’équipements : '.$nombre,
            '- Valeur totale d’acquisition : '.$this->argent($total),
            '- Valeur moyenne : '.$this->argent($moyenne),
        ];

        if ($top->isNotEmpty()) {
            $lignes[] = '- Équipements les plus chers :';
            foreach ($top as $e) {
                $lignes[] = '  - '.$e->code_inventaire.' — '.$e->designation.' · '.$this->argent($e->prix_acquisition)
                    .($e->serviceEnVigueur() ? ' · '.$e->serviceEnVigueur()->nom_service : '');
            }
        }

        return implode("\n", $lignes);
    }

    private function reponseGaranties(): string
    {
        $limite = today()->copy()->addDays(60);
        $proches = Equipement::with([
            'service', 'direction', 'affectationActive.service', 'affectationActive.agent.service',
        ])
            ->whereNotNull('garantie_fin')
            ->whereBetween('garantie_fin', [today(), $limite])
            ->orderBy('garantie_fin')
            ->limit(self::LIMITE)
            ->get();
        $expirees = Equipement::whereNotNull('garantie_fin')
            ->where('garantie_fin', '<', today())
            ->count();
        $sousGarantie = Equipement::whereNotNull('garantie_fin')
            ->where('garantie_fin', '>=', today())
            ->count();

        $lignes = [
            'Garanties du parc :',
            '- Équipements encore sous garantie : '.$sousGarantie,
            '- Garanties expirées : '.$expirees,
            '- Garanties qui expirent dans les 60 prochains jours : '.$proches->count(),
        ];

        foreach ($proches as $e) {
            $lignes[] = '- '.$e->code_inventaire.' — '.$e->designation.' · fin de garantie le '
                .$this->date($e->garantie_fin).($e->serviceEnVigueur() ? ' · '.$e->serviceEnVigueur()->nom_service : '');
        }

        return implode("\n", $lignes);
    }

    private function reponseLogiciels(string $question): string
    {
        $n = $this->normaliser($question);
        if (preg_match('/\b(depassement|depassements|surutilisation|limite depassee|depassent)\b/u', $n)) {
            $logiciels = Logiciel::query()
                ->withCount(['installations as installations_actives' => fn ($q) => $q->where('statut', 'installe')])
                ->get()
                ->filter(fn (Logiciel $l) => $l->nb_utilisateurs_max !== null
                    && $l->installations_actives > $l->nb_utilisateurs_max);

            if ($logiciels->isEmpty()) {
                return 'Aucun logiciel ne dépasse sa limite de licence dans la base GPI.';
            }

            $lignes = ['Dépassements de licence ('.$logiciels->count().') :'];
            foreach ($logiciels as $l) {
                $lignes[] = '- '.$l->nom.' · '.$l->installations_actives.' installations pour '
                    .$l->nb_utilisateurs_max.' licence(s) autorisée(s)';
            }

            return implode("\n", $lignes);
        }

        if (preg_match('/\b(par editeur|repartition.*editeur)/u', $n)) {
            $valeurs = Logiciel::query()
                ->selectRaw("coalesce(nullif(editeur, ''), 'Éditeur non renseigné') as cle, count(*) as total")
                ->groupBy('editeur')->orderByDesc('total')
                ->pluck('total', 'cle')->map(fn ($v) => (int) $v)->all();

            return 'Logiciels par éditeur : '.$this->phraseDistribution($valeurs).'.';
        }

        $tokens = $this->tokensPertinents($question);
        $query = Logiciel::query()
            ->with('fournisseur')
            ->withCount([
                'installations as installations_actives' => fn ($q) => $q->where('statut', 'installe'),
                'licences',
            ]);

        if ($tokens !== []) {
            $query->where(function (Builder $q) use ($tokens) {
                foreach ($tokens as $token) {
                    $q->orWhere('nom', 'like', "%{$token}%")
                        ->orWhere('editeur', 'like', "%{$token}%")
                        ->orWhere('version', 'like', "%{$token}%");
                }
            });
        }

        $logiciels = $query->orderBy('nom')->limit(self::LIMITE)->get();

        if ($logiciels->isEmpty()) {
            return 'Aucun logiciel ne correspond à cette recherche dans la base GPI.';
        }

        if ($tokens !== [] && $logiciels->count() === 1) {
            $l = $logiciels->first();
            $lignes = [
                "Logiciel {$l->nom}".($l->version ? ' '.$l->version : ''),
                '- Éditeur : '.($l->editeur ?: '—'),
                '- Installations actives : '.$l->installations_actives,
                '- Limite de licence : '.($l->nb_utilisateurs_max ?? 'non renseignée'),
                '- Licences enregistrées : '.$l->licences_count,
            ];
            if ($l->fournisseur) {
                $lignes[] = '- Fournisseur : '.$l->fournisseur->raison_sociale;
            }
            if ($l->description) {
                $lignes[] = '- Description : '.$this->texte($l->description, 220);
            }
            $installations = InstallationLogiciel::with('equipement')
                ->where('id_logiciel', $l->id_logiciel)
                ->where('statut', 'installe')
                ->limit(6)
                ->get();
            if ($installations->isNotEmpty()) {
                $lignes[] = '- Postes équipés : '.$installations
                    ->map(fn ($i) => $i->equipement?->code_inventaire)
                    ->filter()->implode(', ');
            }

            return implode("\n", $lignes);
        }

        $total = Logiciel::count();
        $installations = InstallationLogiciel::where('statut', 'installe')->count();
        $licences = Licence::count();
        $lignes = [
            'Logiciels : '.$total.' référencés, '.$licences.' licences enregistrées, '.$installations.' installations actives.',
            '- Logiciels correspondants :',
        ];
        foreach ($logiciels as $l) {
            $limite = $l->nb_utilisateurs_max !== null ? $l->nb_utilisateurs_max : 'non limitée';
            $alerte = $l->nb_utilisateurs_max !== null && $l->installations_actives > $l->nb_utilisateurs_max
                ? ' · ALERTE : limite dépassée'
                : '';
            $lignes[] = '- '.$l->nom.($l->version ? ' '.$l->version : '')
                .' · '.$l->installations_actives.' installation(s) · limite '.$limite
                .' · éditeur '.($l->editeur ?: '—').$alerte;
        }

        return implode("\n", $lignes);
    }

    private function reponseAchats(string $question): string
    {
        $n = $this->normaliser($question);
        if (preg_match('/\bfournisseur/u', $n)
            && ! preg_match('/\b(achats?|factures?|commandes?|montant|appreciation|budget)\b/u', $n)) {
            return $this->reponseFournisseurs($question);
        }

        $tokens = $this->tokensPertinents($question);
        $fournisseur = null;
        if ($tokens !== []) {
            $fournisseurs = Fournisseur::query()
                ->where(function (Builder $q) use ($tokens) {
                    foreach ($tokens as $token) {
                        $q->orWhere('raison_sociale', 'like', "%{$token}%")
                            ->orWhere('contact', 'like', "%{$token}%")
                            ->orWhere('email', 'like', "%{$token}%");
                    }
                })->limit(3)->get();
            if ($fournisseurs->count() === 1) {
                $fournisseur = $fournisseurs->first();
            }
        }

        $query = Achat::query()->with('fournisseur');
        if ($fournisseur) {
            $query->where('id_fournisseur', $fournisseur->id_fournisseur);
        }

        $total = (clone $query)->count();
        $montant = (float) (clone $query)->sum('montant_total');
        $moyenne = $total > 0 ? $montant / $total : 0.0;
        $appreciation = (clone $query)->whereNotNull('appreciation')->avg('appreciation');
        $statuts = (clone $query)->selectRaw('statut as cle, count(*) as total')
            ->whereNotNull('statut')->groupBy('statut')->pluck('total', 'cle')
            ->map(fn ($v) => (int) $v)->all();
        $achats = $query->latest('date_achat')->limit($this->limiteQuestion($n))->get();

        $lignes = [
            'Achats'.($fournisseur ? ' du fournisseur '.$fournisseur->raison_sociale : '').' :',
            '- Nombre : '.$total.' · Montant total : '.$this->argent($montant).' · Moyenne : '.$this->argent($moyenne),
            '- Statuts : '.$this->phraseDistribution($statuts, self::STATUTS_ACHAT).'.',
        ];
        if ($appreciation !== null) {
            $lignes[] = '- Appréciation moyenne : '.round((float) $appreciation, 2).'/5';
        }

        if (preg_match('/\b(par fournisseur|repartition.*fournisseur|quel fournisseur)/u', $n)) {
            $valeurs = Achat::query()
                ->join('fournisseurs', 'achats.id_fournisseur', '=', 'fournisseurs.id_fournisseur')
                ->selectRaw('fournisseurs.raison_sociale as cle, count(*) as total, coalesce(sum(achats.montant_total), 0) as montant')
                ->groupBy('fournisseurs.raison_sociale')->orderByDesc('total')
                ->get();

            $lignes = ['Achats par fournisseur :'];
            foreach ($valeurs as $valeur) {
                $lignes[] = '- '.$valeur->cle.' · '.$valeur->total.' achat(s) · '.$this->argent($valeur->montant);
            }
            $maximum = $valeurs->max('total');
            $premiers = $valeurs->where('total', $maximum)->pluck('cle')->all();
            if ($premiers !== []) {
                $lignes[] = '- Plus grand nombre d’achats : '.implode(', ', $premiers).' ('.
                    $maximum.' achat(s) chacun).';
            }

            return implode("\n", $lignes);
        }
        if ($fournisseur) {
            $lignes[] = '- Contact : '.implode(' · ', array_filter([
                $fournisseur->contact, $fournisseur->telephone, $fournisseur->email,
            ]));
        }

        if ($achats->isNotEmpty()) {
            $lignes[] = '- Derniers achats :';
            foreach ($achats as $achat) {
                $lignes[] = '- '.($achat->reference_achat ?? 'Sans référence')
                    .' · '.$achat->fournisseur?->raison_sociale
                    .' · '.$this->argent($achat->montant_total)
                    .' · '.$this->statutAchat($achat->statut)
                    .' · '.$this->date($achat->date_achat);
            }
        }

        return implode("\n", $lignes);
    }

    private function reponseFournisseurs(string $question): string
    {
        $tokens = $this->tokensPertinents($question);
        $query = Fournisseur::query()->withCount('achats')->withSum('achats', 'montant_total');

        if ($tokens !== []) {
            $query->where(function (Builder $q) use ($tokens) {
                foreach ($tokens as $token) {
                    $q->orWhere('raison_sociale', 'like', "%{$token}%")
                        ->orWhere('contact', 'like', "%{$token}%")
                        ->orWhere('email', 'like', "%{$token}%");
                }
            });
        }

        $fournisseurs = $query->orderBy('raison_sociale')->limit(self::LIMITE)->get();
        if ($fournisseurs->isEmpty()) {
            return 'Aucun fournisseur ne correspond à cette recherche dans la base GPI.';
        }

        $lignes = ['Fournisseurs ('.Fournisseur::count().') :'];
        foreach ($fournisseurs as $fournisseur) {
            $lignes[] = '- '.$fournisseur->raison_sociale
                .($fournisseur->contact ? ' · '.$fournisseur->contact : '')
                .($fournisseur->telephone ? ' · '.$fournisseur->telephone : '')
                .($fournisseur->email ? ' · '.$fournisseur->email : '')
                .' · '.$fournisseur->achats_count.' achat(s)'
                .($fournisseur->achats_sum_montant_total !== null
                    ? ' · '.$this->argent($fournisseur->achats_sum_montant_total)
                    : '');
        }

        return implode("\n", $lignes);
    }

    private function reponseInventaires(): string
    {
        $total = Inventaire::count();
        $enCours = Inventaire::where('statut', 'en_cours')->count();
        $inventaires = Inventaire::with('utilisateur.agent')->withCount('details')
            ->latest('date_debut')->limit(self::LIMITE)->get();
        $statuts = $this->compterPar(Inventaire::class, 'statut');

        $lignes = [
            'Inventaires : '.$total.' au total, dont '.$enCours.' en cours.',
            '- Statuts : '.$this->phraseDistribution($statuts).'.',
        ];

        foreach ($inventaires as $inventaire) {
            $lignes[] = '- '.($inventaire->reference ?? 'Sans référence')
                .' · '.$this->libelle((string) $inventaire->statut)
                .' · '.$inventaire->details_count.' ligne(s)'
                .' · du '.$this->date($inventaire->date_debut)
                .' au '.$this->date($inventaire->date_fin)
                .($inventaire->utilisateur?->agent ? ' · '.$inventaire->utilisateur->agent->nom_complet : '');
        }

        return implode("\n", $lignes);
    }

    private function reponseMouvements(string $question): string
    {
        $n = $this->normaliser($question);
        $total = Mouvement::count();
        $types = $this->compterPar(Mouvement::class, 'type_mouvement');
        $mouvements = Mouvement::with(['equipement', 'utilisateur.agent'])
            ->latest('date_mouvement')->limit($this->limiteQuestion($n))->get();

        $lignes = [
            'Mouvements du parc : '.$total.' enregistrés.',
            '- Types : '.$this->phraseDistribution($types).'.',
            '- Derniers mouvements :',
        ];
        foreach ($mouvements as $mouvement) {
            $lignes[] = '- '.$this->date($mouvement->date_mouvement)
                .' · '.$this->libelle((string) $mouvement->type_mouvement)
                .' · '.($mouvement->equipement?->code_inventaire ?? 'équipement supprimé')
                .' — '.($mouvement->equipement?->designation ?? '—')
                .($mouvement->motif ? ' · '.$this->texte($mouvement->motif, 90) : '')
                .($mouvement->utilisateur?->agent ? ' · par '.$mouvement->utilisateur->agent->nom_complet : '');
        }

        return implode("\n", $lignes);
    }

    private function reponseTickets(string $question, ?int $idUtilisateur): string
    {
        $n = $this->normaliser($question);
        $query = Ticket::query()->with(['agent', 'equipement']);
        $filtres = false;

        $ticketsPersonnels = (bool) preg_match('/\b(mes|mon|ma)\s+tickets?\b/u', $n);
        if ($ticketsPersonnels) {
            $utilisateur = $idUtilisateur ? Utilisateur::with('agent')->find($idUtilisateur) : null;
            $agent = $utilisateur?->agent;
            if (! $agent) {
                return 'Votre compte n’est associé à aucun agent : aucun ticket personnel ne peut être listé.';
            }
        } else {
            $agent = $this->agentDepuisQuestion($question);
        }

        if ($agent) {
            $query->where('id_agent', $agent->id_agent);
            $filtres = true;
        }

        $service = $this->serviceDepuisQuestion($question);
        if ($service) {
            $query->where('id_service', $service->id_service);
            $filtres = true;
        }

        $direction = $this->directionDepuisQuestion($question);
        if ($direction) {
            $query->where('id_direction', $direction->id_direction);
            $filtres = true;
        }

        $dateFiltre = false;
        $statuts = [];
        foreach (array_keys(self::STATUTS_TICKET) as $statut) {
            if (preg_match('/\b'.str_replace('_', '[ _]?', $statut).'s?\b/u', $n)) {
                $statuts[] = $statut;
            }
        }
        if (preg_match('/\b(non[ _-]?resolus?|non[ _-]?clotures?|en attente)/u', $n)) {
            $query->whereIn('statut', ['ouvert', 'en_cours']);
            $filtres = true;
        } elseif ($statuts !== []) {
            $query->whereIn('statut', $statuts);
            $filtres = true;
        }

        $priorites = [];
        foreach (array_keys(self::PRIORITES) as $priorite) {
            if (preg_match('/\b'.str_replace('_', '[ _]?', $priorite).'s?\b/u', $n)) {
                $priorites[] = $priorite;
            }
        }
        if (preg_match('/\b(urgent|urgents|urgente|urgentes)/u', $n) && $priorites === []) {
            $priorites = ['haute', 'critique'];
        }
        if ($priorites !== []) {
            $query->whereIn('priorite', $priorites);
            $filtres = true;
        }

        if (preg_match('/\baujourd hui|ce jour\b/u', $n)) {
            $query->whereDate('date_creation', today());
            $filtres = true;
            $dateFiltre = true;
        } elseif (preg_match('/\bce mois\b/u', $n)) {
            $query->whereMonth('date_creation', now()->month)->whereYear('date_creation', now()->year);
            $filtres = true;
            $dateFiltre = true;
        } elseif (preg_match('/\bcette annee\b/u', $n)) {
            $query->whereYear('date_creation', now()->year);
            $filtres = true;
            $dateFiltre = true;
        }

        if (preg_match('/\b(par statut|repartition.*statut)/u', $n)) {
            $valeurs = (clone $query)->selectRaw('statut as cle, count(*) as total')
                ->whereNotNull('statut')->groupBy('statut')->pluck('total', 'cle')
                ->map(fn ($v) => (int) $v)->all();

            return 'Répartition des tickets par statut : '.$this->phraseDistribution($valeurs, self::STATUTS_TICKET).'.';
        }

        if (preg_match('/\b(par priorite|repartition.*priorite)/u', $n)) {
            $valeurs = (clone $query)->selectRaw('priorite as cle, count(*) as total')
                ->whereNotNull('priorite')->groupBy('priorite')->pluck('total', 'cle')
                ->map(fn ($v) => (int) $v)->all();

            return 'Répartition des tickets par priorité : '.$this->phraseDistribution($valeurs, self::PRIORITES).'.';
        }

        if (preg_match('/\b(par service|repartition.*service|service.*plus de tickets)/u', $n)) {
            $valeurs = $this->ticketsParService();
            $maximum = $valeurs === [] ? 0 : max($valeurs);
            $premiers = $maximum > 0 ? array_keys($valeurs, $maximum, true) : [];
            $commentaire = match (count($premiers)) {
                0 => '',
                1 => " Le service qui en compte le plus est {$premiers[0]} avec {$maximum} ticket(s).",
                default => ' Les services à égalité en tête sont '.implode(', ', $premiers)." avec {$maximum} ticket(s) chacun.",
            };

            return 'Tickets par service : '.$this->phraseDistribution($valeurs).'.'.$commentaire;
        }

        if (preg_match('/\b(par direction|repartition.*direction)/u', $n)) {
            $valeurs = Ticket::query()
                ->join('directions', 'tickets.id_direction', '=', 'directions.id_direction')
                ->selectRaw('directions.code_direction as cle, count(*) as total')
                ->groupBy('directions.code_direction')->orderByDesc('total')
                ->pluck('total', 'cle')->map(fn ($v) => (int) $v)->all();

            return 'Tickets par direction : '.$this->phraseDistribution($valeurs).'.';
        }

        if (preg_match('/\b(par site|repartition.*site)/u', $n)) {
            $valeurs = Ticket::query()
                ->join('sites', 'tickets.id_site', '=', 'sites.id_site')
                ->selectRaw('sites.nom_site as cle, count(*) as total')
                ->groupBy('sites.nom_site')->orderByDesc('total')
                ->pluck('total', 'cle')->map(fn ($v) => (int) $v)->all();

            return 'Tickets par site : '.$this->phraseDistribution($valeurs).'.';
        }

        if (preg_match('/\b(combien|nombre|total)\b/u', $n)) {
            $total = (clone $query)->count();

            if (! $filtres) {
                $statutsGlobaux = $this->compterPar(Ticket::class, 'statut');
                $prioritesGlobales = $this->compterPar(Ticket::class, 'priorite');

                return 'Il y a '.$total.' tickets dans la base, dont '
                    .(($statutsGlobaux['ouvert'] ?? 0) + ($statutsGlobaux['en_cours'] ?? 0)).' non clôturés.'
                    ."\n- Statuts : ".$this->phraseDistribution($statutsGlobaux, self::STATUTS_TICKET)
                    ."\n- Priorités : ".$this->phraseDistribution($prioritesGlobales, self::PRIORITES);
            }

            $lignes = ["Il y a {$total} ticket(s) correspondant à votre question."];
            if ($statuts === ['ouvert'] && ! $agent && ! $service && ! $direction && $priorites === [] && ! $dateFiltre) {
                $enCours = Ticket::where('statut', 'en_cours')->count();
                $lignes[0] .= " {$enCours} autre(s) sont en cours, soit ".($total + $enCours).' ticket(s) non clôturé(s).';
            }
            $apercu = (clone $query)->latest('id_ticket')->limit(5)->get();
            foreach ($apercu as $ticket) {
                $lignes[] = $this->ligneTicket($ticket);
            }

            return implode("\n", $lignes);
        }

        $tickets = $query->latest('id_ticket')->limit($this->limiteQuestion($n))->get();
        if ($tickets->isEmpty()) {
            return 'Aucun ticket ne correspond à cette recherche dans la base GPI.';
        }

        $contexte = $agent ? ' de '.$agent->nom_complet : ($service ? ' du service '.$service->nom_service : ($direction ? ' de la direction '.$direction->code_direction : ''));
        $lignes = ['Tickets'.$contexte.' ('.($filtres ? $tickets->count() : Ticket::count()).' au total, aperçu ci-dessous) :'];
        foreach ($tickets as $ticket) {
            $lignes[] = $this->ligneTicket($ticket);
        }

        return implode("\n", $lignes);
    }

    private function reponseMaintenances(string $question): string
    {
        $n = $this->normaliser($question);
        $query = Maintenance::query()->with(['equipement', 'agent']);
        $filtres = false;

        $statuts = [];
        foreach (array_keys(self::STATUTS_MAINTENANCE) as $statut) {
            if (preg_match('/\b'.str_replace('_', '[ _]?', $statut).'s?\b/u', $n)) {
                $statuts[] = $statut;
            }
        }
        if ($statuts !== []) {
            $query->whereIn('statut', $statuts);
            $filtres = true;
        }

        $agent = $this->agentDepuisQuestion($question);
        if ($agent) {
            $query->where('id_agent', $agent->id_agent);
            $filtres = true;
        }

        if (preg_match('/\b(par statut|repartition.*statut)/u', $n)) {
            $valeurs = (clone $query)->selectRaw('statut as cle, count(*) as total')
                ->whereNotNull('statut')->groupBy('statut')->pluck('total', 'cle')
                ->map(fn ($v) => (int) $v)->all();

            return 'Répartition des maintenances par statut : '.$this->phraseDistribution($valeurs, self::STATUTS_MAINTENANCE).'.';
        }

        if (preg_match('/\b(par type|repartition.*type)/u', $n)) {
            $valeurs = Maintenance::query()
                ->join('type_maintenances', 'maintenances.id_type_maintenance', '=', 'type_maintenances.id_type_maintenance')
                ->selectRaw('type_maintenances.nom_type as cle, count(*) as total')
                ->groupBy('type_maintenances.nom_type')->orderByDesc('total')
                ->pluck('total', 'cle')->map(fn ($v) => (int) $v)->all();

            return 'Répartition des maintenances par type : '.$this->phraseDistribution($valeurs).'.';
        }

        if (preg_match('/\b(combien|nombre|total)\b/u', $n)) {
            $total = (clone $query)->count();
            if (! $filtres) {
                $statutsGlobaux = $this->compterPar(Maintenance::class, 'statut');
                $actives = Maintenance::whereIn('statut', ['demandee', 'planifiee', 'en_cours', 'en_attente_piece'])->count();

                return 'Il y a '.$total.' maintenances, dont '.$actives.' actives.'
                    ."\n- Statuts : ".$this->phraseDistribution($statutsGlobaux, self::STATUTS_MAINTENANCE);
            }

            return "Il y a {$total} maintenance(s) correspondant à votre question.";
        }

        $maintenances = $query->latest('id_maintenance')->limit($this->limiteQuestion($n))->get();
        if ($maintenances->isEmpty()) {
            return 'Aucune maintenance ne correspond à cette recherche dans la base GPI.';
        }

        $lignes = ['Maintenances'.($filtres ? ' correspondantes' : ' récentes').' :'];
        foreach ($maintenances as $maintenance) {
            $lignes[] = $this->ligneMaintenance($maintenance);
        }

        return implode("\n", $lignes);
    }

    private function reponseEquipements(string $question): string
    {
        $n = $this->normaliser($question);
        $query = Equipement::query()->with([
            'categorie', 'marque', 'modele', 'service', 'direction',
            'affectationActive.direction', 'affectationActive.service',
            'affectationActive.agent.direction', 'affectationActive.agent.service',
        ]);
        $filtres = false;

        $statut = null;
        foreach (self::STATUTS_EQUIPEMENT as $cle => $libelle) {
            if (preg_match('/\b'.str_replace('_', '[ _]?', $cle).'\b/u', $n)
                || ($cle === 'en_stock' && preg_match('/\bstock\b/u', $n))) {
                $statut = $cle;
                break;
            }
        }
        if ($statut) {
            $query->where('statut', $statut);
            $filtres = true;
        }

        $agent = $this->agentDepuisQuestion($question);
        if ($agent) {
            $query->whereHas('affectationActive', fn (Builder $q) => $q->where('id_agent', $agent->id_agent));
            $filtres = true;
        }

        // Affectation active prioritaire : le service ou la direction effectifs
        // sont ceux de l'affectation (ou de son agent) ; la fiche ne compte
        // qu'en l'absence d'affectation, comme dans la page Inventaires.
        $service = $this->serviceDepuisQuestion($question);
        if ($service) {
            $query->pourDestination('id_service', (int) $service->id_service);
            $filtres = true;
        }

        $direction = $this->directionDepuisQuestion($question);
        if ($direction) {
            $query->pourDestination('id_direction', (int) $direction->id_direction);
            $filtres = true;
        }

        if (preg_match('/\b(non[ _-]?affecte|sans affectation)/u', $n)) {
            $query->whereDoesntHave('affectationActive');
            $filtres = true;
        } elseif (preg_match('/\baffecte/u', $n)) {
            $query->whereHas('affectationActive');
            $filtres = true;
        }

        if (preg_match('/\b(par statut|repartition.*statut)/u', $n)) {
            return 'Répartition des équipements par statut : '
                .$this->phraseDistribution($this->compterPar(Equipement::class, 'statut'), self::STATUTS_EQUIPEMENT).'.';
        }
        if (preg_match('/\b(par direction|repartition.*direction)/u', $n)) {
            return 'Répartition des équipements par direction : '.$this->phraseDistribution($this->equipementsParDirection()).'.';
        }
        if (preg_match('/\b(par categorie|repartition.*categorie)/u', $n)) {
            return 'Répartition des équipements par catégorie : '.$this->phraseDistribution($this->equipementsParCategorie()).'.';
        }
        if (preg_match('/\b(par marque|repartition.*marque)/u', $n)) {
            $valeurs = Equipement::query()
                ->join('marques', 'equipements.id_marque', '=', 'marques.id_marque')
                ->selectRaw('marques.nom_marque as cle, count(*) as total')
                ->groupBy('marques.nom_marque')->orderByDesc('total')
                ->pluck('total', 'cle')->map(fn ($v) => (int) $v)->all();

            return 'Répartition des équipements par marque : '.$this->phraseDistribution($valeurs).'.';
        }
        if (preg_match('/\b(par service|repartition.*service)/u', $n)) {
            $valeurs = Equipement::with([
                'service', 'affectationActive.service', 'affectationActive.agent.service',
            ])->get()
                ->groupBy(fn (Equipement $e) => $e->serviceEnVigueur()?->nom_service ?? 'Non renseigné')
                ->map->count()->sortDesc()->take(6)->all();

            return 'Répartition des équipements par service : '.$this->phraseDistribution($valeurs).'.';
        }

        if (preg_match('/\b(top|classement|plus cher|plus chers|plus couteux)\b/u', $n)) {
            $top = (clone $query)->whereNotNull('prix_acquisition')
                ->orderByDesc('prix_acquisition')->limit(5)->get();
            $lignes = ['Équipements les plus chers :'];
            foreach ($top as $e) {
                $lignes[] = '- '.$e->code_inventaire.' — '.$e->designation.' · '.$this->argent($e->prix_acquisition)
                    .' · '.$this->statutEquipement($e->statut)
                    .($e->serviceEnVigueur() ? ' · '.$e->serviceEnVigueur()->nom_service : '');
            }

            return implode("\n", $lignes);
        }

        if (preg_match('/\b(combien|nombre|total)\b/u', $n)) {
            $total = (clone $query)->count();
            if (! $filtres) {
                $statuts = $this->compterPar(Equipement::class, 'statut');
                $valeur = (float) Equipement::sum('prix_acquisition');

                return 'Le parc compte '.$total.' équipements, pour une valeur de '.$this->argent($valeur).'.'
                    ."\n- Statuts : ".$this->phraseDistribution($statuts, self::STATUTS_EQUIPEMENT);
            }

            $lignes = ["Il y a {$total} équipement(s) correspondant à votre question."];
            $apercu = (clone $query)->latest('id_equipement')->limit(5)->get();
            foreach ($apercu as $e) {
                $lignes[] = $this->ligneEquipement($e);
            }

            return implode("\n", $lignes);
        }

        $equipements = $query->latest('id_equipement')->limit($this->limiteQuestion($n))->get();
        if ($equipements->isEmpty()) {
            return 'Aucun équipement ne correspond à cette recherche dans la base GPI.';
        }

        $contexte = $agent ? ' utilisés par '.$agent->nom_complet : ($service ? ' du service '.$service->nom_service : ($direction ? ' de la direction '.$direction->code_direction : ''));
        $lignes = ['Équipements'.$contexte.($filtres ? ' correspondants' : ' du parc').' :'];
        foreach ($equipements as $e) {
            $lignes[] = $this->ligneEquipement($e);
        }

        return implode("\n", $lignes);
    }

    private function reponseAgents(string $question): string
    {
        $n = $this->normaliser($question);
        $query = Agent::query()->with(['direction', 'service', 'utilisateur.roles']);
        $filtres = false;

        $agent = $this->agentDepuisQuestion($question);
        if ($agent && preg_match('/\b(agent|matricule|qui est|fiche|detail|informations?)\b/u', $n)) {
            return $this->ficheAgent($agent);
        }

        $service = $this->serviceDepuisQuestion($question);
        if ($service) {
            $query->where('id_service', $service->id_service);
            $filtres = true;
        }

        $direction = $this->directionDepuisQuestion($question);
        if ($direction) {
            $query->where('id_direction', $direction->id_direction);
            $filtres = true;
        }

        if (preg_match('/\b(actif|actifs|active|actives)\b/u', $n)) {
            $query->where('statut', 'actif');
            $filtres = true;
        } elseif (preg_match('/\b(conge|conges|congé|congés)\b/u', $n)) {
            $query->where('statut', 'conge');
            $filtres = true;
        }

        if (preg_match('/\b(plus de tickets|plus grand nombre de tickets|classe.*tickets)/u', $n)) {
            $agents = Agent::query()->withCount('tickets')
                ->orderByDesc('tickets_count')->limit(5)->get();
            $lignes = ['Agents ayant le plus de tickets :'];
            foreach ($agents as $agent) {
                $lignes[] = '- '.$agent->nom_complet.' · '.$agent->matricule
                    .' · '.$agent->tickets_count.' ticket(s)'
                    .($agent->service ? ' · '.$agent->service->nom_service : '');
            }

            return implode("\n", $lignes);
        }

        if (preg_match('/\b(par direction|repartition.*direction)/u', $n)) {
            return 'Répartition des agents par direction : '.$this->phraseDistribution($this->agentsParDirection()).'.';
        }
        if (preg_match('/\b(par service|repartition.*service)/u', $n)) {
            $valeurs = Agent::query()
                ->join('services', 'agents.id_service', '=', 'services.id_service')
                ->selectRaw('services.nom_service as cle, count(*) as total')
                ->groupBy('services.nom_service')->orderByDesc('total')
                ->pluck('total', 'cle')->map(fn ($v) => (int) $v)->all();

            return 'Répartition des agents par service : '.$this->phraseDistribution($valeurs).'.';
        }

        if (preg_match('/\b(combien|nombre|total)\b/u', $n)) {
            $total = (clone $query)->count();
            if (! $filtres) {
                $actifs = Agent::where('statut', 'actif')->count();

                return 'La base compte '.$total.' agents, dont '.$actifs.' actifs.'
                    ."\n- Par direction : ".$this->phraseDistribution($this->agentsParDirection());
            }

            return "Il y a {$total} agent(s) correspondant à votre question.";
        }

        $agents = $query->orderBy('nom_naiss')->limit(self::LIMITE)->get();
        if ($agents->isEmpty()) {
            return 'Aucun agent ne correspond à cette recherche dans la base GPI.';
        }

        $contexte = $service ? ' du service '.$service->nom_service : ($direction ? ' de la direction '.$direction->code_direction : '');
        $lignes = ['Agents'.$contexte.' :'];
        foreach ($agents as $a) {
            $lignes[] = $this->ligneAgent($a);
        }

        return implode("\n", $lignes);
    }

    private function reponseOrganisation(string $question): string
    {
        $n = $this->normaliser($question);
        $service = $this->serviceDepuisQuestion($question);
        $direction = $this->directionDepuisQuestion($question);

        if ($service) {
            $agents = Agent::where('id_service', $service->id_service)->count();
            $equipements = Equipement::where('id_service', $service->id_service)->count();
            $tickets = Ticket::where('id_service', $service->id_service)->count();

            return "Service {$service->nom_service} ({$service->code_service})\n"
                .'- Direction : '.($service->direction?->nom_direction ?? '—')."\n"
                .'- Agents : '.$agents."\n"
                .'- Équipements : '.$equipements."\n"
                .'- Tickets : '.$tickets;
        }

        if ($direction) {
            $services = $direction->services()->orderBy('nom_service')->pluck('nom_service');
            $agents = Agent::where('id_direction', $direction->id_direction)->count();
            $equipements = Equipement::where('id_direction', $direction->id_direction)->count();
            $tickets = Ticket::where('id_direction', $direction->id_direction)->count();

            return "Direction {$direction->code_direction} — {$direction->nom_direction}\n"
                .'- Services ('.$services->count().') : '.($services->implode(', ') ?: '—')."\n"
                .'- Agents : '.$agents."\n"
                .'- Équipements : '.$equipements."\n"
                .'- Tickets : '.$tickets;
        }

        if (preg_match('/\bsite/u', $n) && ! preg_match('/\bbatiment/u', $n)) {
            $sites = Site::with('direction')->withCount('batiments')->orderBy('nom_site')->get();
            $lignes = ['Sites ('.$sites->count().') :'];
            foreach ($sites as $site) {
                $lignes[] = '- '.$site->code_site.' — '.$site->nom_site
                    .($site->ville ? ' · '.$site->ville : '')
                    .' · '.$site->batiments_count.' bâtiment(s)'
                    .($site->direction ? ' · '.$site->direction->code_direction : '');
            }

            return implode("\n", $lignes);
        }

        if (preg_match('/\bbatiment/u', $n)) {
            $batiments = Batiment::with('site')->withCount('localisations')->orderBy('nom_batiment')->limit(self::LIMITE)->get();
            $lignes = ['Bâtiments ('.Batiment::count().') :'];
            foreach ($batiments as $batiment) {
                $lignes[] = '- '.$batiment->code_batiment.' — '.$batiment->nom_batiment
                    .($batiment->site ? ' · '.$batiment->site->nom_site : '')
                    .' · '.$batiment->localisations_count.' localisation(s)';
            }

            return implode("\n", $lignes);
        }

        if (preg_match('/\blocalisation/u', $n)) {
            $localisations = Localisation::with('batiment.site')->latest('id_localisation')->limit(self::LIMITE)->get();
            $lignes = ['Localisations ('.Localisation::count().') :'];
            foreach ($localisations as $localisation) {
                $lignes[] = '- '.$localisation->code_localisation.' — '.$localisation->nom_localisation
                    .($localisation->batiment ? ' · '.$localisation->batiment->nom_batiment : '')
                    .($localisation->batiment?->site ? ' · '.$localisation->batiment->site->nom_site : '');
            }

            return implode("\n", $lignes);
        }

        if (preg_match('/\bservice/u', $n)) {
            $services = Service::with('direction')->orderBy('nom_service')->get();
            $lignes = ['Services ('.$services->count().') :'];
            foreach ($services as $s) {
                $lignes[] = '- '.$s->code_service.' — '.$s->nom_service
                    .($s->direction ? ' · '.$s->direction->code_direction : '')
                    .' · '.Agent::where('id_service', $s->id_service)->count().' agent(s)';
            }

            return implode("\n", $lignes);
        }

        if (preg_match('/\bdirection/u', $n)) {
            $directions = Direction::withCount(['services', 'agents'])->orderBy('code_direction')->get();
            $lignes = ['Directions ('.$directions->count().') :'];
            foreach ($directions as $d) {
                $lignes[] = '- '.$d->code_direction.' — '.$d->nom_direction
                    .' · '.$d->services_count.' service(s)'
                    .' · '.$d->agents_count.' agent(s)'
                    .' · '.Equipement::where('id_direction', $d->id_direction)->count().' équipement(s)';
            }

            return implode("\n", $lignes);
        }

        return 'Organisation : '.Direction::count().' directions, '.Service::count().' services, '
            .Site::count().' sites, '.Batiment::count().' bâtiments et '.Localisation::count().' localisations.';
    }

    private function reponseUtilisateurs(string $question, array $roles): string
    {
        $n = $this->normaliser($question);
        $total = Utilisateur::count();
        $actifs = Utilisateur::where('actif', true)->count();
        $rolesCount = DB::table('role_utilisateur')
            ->join('roles', 'role_utilisateur.id_role', '=', 'roles.id_role')
            ->selectRaw('roles.nom_role as cle, count(*) as total')
            ->groupBy('roles.nom_role')
            ->pluck('total', 'cle')
            ->map(fn ($v) => (int) $v)
            ->all();

        $lignes = [
            'Comptes utilisateurs : '.$total.' au total, '.$actifs.' actifs.',
            '- Rôles : '.$this->phraseDistribution($rolesCount).'.',
        ];

        $gestionnaire = in_array('admin', $roles, true) || in_array('gestionnaire_parc', $roles, true);
        if (! $gestionnaire) {
            $lignes[] = '- Le détail des comptes est réservé aux administrateurs et gestionnaires de parc.';

            return implode("\n", $lignes);
        }

        if (preg_match('/\b(combien|nombre|total)\b/u', $n)) {
            return implode("\n", $lignes);
        }

        $utilisateurs = Utilisateur::with(['agent', 'roles'])
            ->orderBy('username')->limit(self::LIMITE)->get();
        $lignes[] = '- Comptes :';
        foreach ($utilisateurs as $utilisateur) {
            $lignes[] = '- '.$utilisateur->username.' · '.($utilisateur->email ?: 'sans email')
                .' · '.($utilisateur->agent?->nom_complet ?? 'sans agent')
                .' · rôles : '.($utilisateur->roles->pluck('nom_role')->implode(', ') ?: 'aucun')
                .' · '.($utilisateur->actif ? 'actif' : 'inactif');
        }

        return implode("\n", $lignes);
    }

    private function reponseNotifications(?int $idUtilisateur): string
    {
        if (! $idUtilisateur) {
            return 'Aucun compte connecté : les notifications personnelles ne peuvent pas être listées.';
        }

        $total = Notification::where('id_utilisateur', $idUtilisateur)->count();
        $nonLues = Notification::where('id_utilisateur', $idUtilisateur)->where('lu', false)->count();
        $dernieres = Notification::where('id_utilisateur', $idUtilisateur)
            ->latest('id_notification')->limit(5)->get();

        $lignes = [
            'Vos notifications : '.$total.' au total, '.$nonLues.' non lue(s).',
        ];
        foreach ($dernieres as $notification) {
            $lignes[] = '- '.($notification->lu ? 'Lue' : 'Nouvelle').' · '.$notification->titre
                .' · '.$this->date($notification->date_creation)
                .($notification->message ? ' — '.$this->texte($notification->message, 90) : '');
        }

        return implode("\n", $lignes);
    }

    private function reponseJournal(): string
    {
        $total = JournalActivite::count();
        $activites = JournalActivite::with('utilisateur.agent')
            ->latest('id_log')->limit(self::LIMITE)->get();

        $lignes = ['Journal d’activité : '.$total.' entrées.'];
        foreach ($activites as $activite) {
            $lignes[] = '- '.$this->date($activite->date_action)
                .' · '.$this->libelle((string) $activite->action)
                .' · '.($activite->table_concernee ?: 'table non renseignée')
                .' · '.($activite->utilisateur?->agent?->nom_complet ?? $activite->utilisateur?->username ?? 'utilisateur inconnu');
        }

        return implode("\n", $lignes);
    }

    private function rechercheGlobale(string $question): ?string
    {
        $tokens = $this->tokensPertinents($question);
        if ($tokens === []) {
            return null;
        }

        $sections = [];
        $equipements = Equipement::with([
            'categorie', 'service', 'direction',
            'affectationActive.direction', 'affectationActive.service',
            'affectationActive.agent.direction', 'affectationActive.agent.service',
        ])
            ->where(function (Builder $q) use ($tokens) {
                foreach ($tokens as $token) {
                    $q->orWhere('code_inventaire', 'like', "%{$token}%")
                        ->orWhere('designation', 'like', "%{$token}%")
                        ->orWhere('numero_serie', 'like', "%{$token}%")
                        ->orWhere('description', 'like', "%{$token}%");
                }
            })->limit(4)->get();
        if ($equipements->isNotEmpty()) {
            $sections[] = "Équipements :\n".$equipements->map(fn ($e) => $this->ligneEquipement($e))->implode("\n");
        }

        $tickets = Ticket::with(['agent', 'equipement', 'service'])
            ->where(function (Builder $q) use ($tokens) {
                foreach ($tokens as $token) {
                    $q->orWhere('reference_ticket', 'like', "%{$token}%")
                        ->orWhere('titre', 'like', "%{$token}%")
                        ->orWhere('motif', 'like', "%{$token}%")
                        ->orWhere('description', 'like', "%{$token}%");
                }
            })->limit(4)->get();
        if ($tickets->isNotEmpty()) {
            $sections[] = "Tickets :\n".$tickets->map(fn ($t) => $this->ligneTicket($t))->implode("\n");
        }

        $agents = Agent::with(['direction', 'service'])
            ->where(function (Builder $q) use ($tokens) {
                foreach ($tokens as $token) {
                    $q->orWhere('nom_naiss', 'like', "%{$token}%")
                        ->orWhere('prenom', 'like', "%{$token}%")
                        ->orWhere('matricule', 'like', "%{$token}%")
                        ->orWhere('email', 'like', "%{$token}%")
                        ->orWhere('fonction', 'like', "%{$token}%");
                }
            })->limit(4)->get();
        if ($agents->isNotEmpty()) {
            $sections[] = "Agents :\n".$agents->map(fn ($a) => $this->ligneAgent($a))->implode("\n");
        }

        $services = Service::with('direction')
            ->where(function (Builder $q) use ($tokens) {
                foreach ($tokens as $token) {
                    $q->orWhere('code_service', 'like', "%{$token}%")
                        ->orWhere('nom_service', 'like', "%{$token}%");
                }
            })->limit(3)->get();
        if ($services->isNotEmpty()) {
            $sections[] = 'Services : '.$services->map(fn ($s) => $s->code_service.' — '.$s->nom_service)->implode(' · ');
        }

        $directions = Direction::query()
            ->where(function (Builder $q) use ($tokens) {
                foreach ($tokens as $token) {
                    $q->orWhere('code_direction', 'like', "%{$token}%")
                        ->orWhere('nom_direction', 'like', "%{$token}%");
                }
            })->limit(3)->get();
        if ($directions->isNotEmpty()) {
            $sections[] = 'Directions : '.$directions->map(fn ($d) => $d->code_direction.' — '.$d->nom_direction)->implode(' · ');
        }

        $fournisseurs = Fournisseur::query()
            ->where(function (Builder $q) use ($tokens) {
                foreach ($tokens as $token) {
                    $q->orWhere('raison_sociale', 'like', "%{$token}%")
                        ->orWhere('contact', 'like', "%{$token}%")
                        ->orWhere('email', 'like', "%{$token}%");
                }
            })->limit(3)->get();
        if ($fournisseurs->isNotEmpty()) {
            $sections[] = 'Fournisseurs : '.$fournisseurs->map(fn ($f) => $f->raison_sociale)->implode(' · ');
        }

        $logiciels = Logiciel::query()
            ->where(function (Builder $q) use ($tokens) {
                foreach ($tokens as $token) {
                    $q->orWhere('nom', 'like', "%{$token}%")
                        ->orWhere('editeur', 'like', "%{$token}%")
                        ->orWhere('version', 'like', "%{$token}%");
                }
            })->limit(3)->get();
        if ($logiciels->isNotEmpty()) {
            $sections[] = 'Logiciels : '.$logiciels->map(fn ($l) => $l->nom.($l->version ? ' '.$l->version : ''))->implode(' · ');
        }

        if ($sections === []) {
            return null;
        }

        return 'Résultats de recherche pour « '.implode(' ', $tokens).' » :'."\n".implode("\n\n", $sections);
    }
}
