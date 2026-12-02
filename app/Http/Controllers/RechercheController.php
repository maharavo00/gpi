<?php

namespace App\Http\Controllers;

use App\Models\Achat;
use App\Models\Agent;
use App\Models\Batiment;
use App\Models\Categorie;
use App\Models\Direction;
use App\Models\Equipement;
use App\Models\Fournisseur;
use App\Models\Localisation;
use App\Models\Logiciel;
use App\Models\Maintenance;
use App\Models\Marque;
use App\Models\Modele;
use App\Models\Service;
use App\Models\Site;
use App\Models\Ticket;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/**
 * Recherche globale de la barre du haut : retrouve les équipements, les agents,
 * les tickets, les achats, les maintenances, les logiciels et les référentiels,
 * avec l'URL de la page à ouvrir. Chaque groupe est plafonné ; la recherche
 * démarre à deux caractères.
 */
class RechercheController extends Controller
{
    private const LIMITE = 5;

    private const LIMITE_REFERENTIELS = 8;

    public function index(Request $request): JsonResponse
    {
        $q = trim((string) $request->input('q', ''));

        if (mb_strlen($q) < 2) {
            return response()->json(['groupes' => []]);
        }

        $groupes = array_values(array_filter([
            $this->equipements($q),
            $this->agents($q),
            $this->tickets($q),
            $this->achats($q),
            $this->maintenances($q),
            $this->logiciels($q),
            $this->referentiels($q),
        ]));

        return response()->json(['q' => $q, 'groupes' => $groupes]);
    }

    private function equipements(string $q): ?array
    {
        $lignes = Equipement::query()
            ->where(fn ($sub) => $sub
                ->where('code_inventaire', 'like', "%{$q}%")
                ->orWhere('numero_serie', 'like', "%{$q}%")
                ->orWhere('designation', 'like', "%{$q}%"))
            ->orderBy('code_inventaire')
            ->limit(self::LIMITE + 1)
            ->get(['id_equipement', 'code_inventaire', 'designation', 'numero_serie']);

        return $this->groupe('equipements', $lignes->map(fn (Equipement $eq) => [
            'id' => $eq->id_equipement,
            'titre' => $eq->code_inventaire.' — '.$eq->designation,
            'detail' => $eq->numero_serie ? 'N° '.$eq->numero_serie : null,
            'url' => '/equipements/'.$eq->id_equipement,
        ])->all());
    }

    private function agents(string $q): ?array
    {
        $lignes = Agent::query()
            ->where(fn ($sub) => $sub
                ->where('matricule', 'like', "%{$q}%")
                ->orWhere('nom_naiss', 'like', "%{$q}%")
                ->orWhere('prenom', 'like', "%{$q}%")
                ->orWhere('fonction', 'like', "%{$q}%"))
            ->orderBy('nom_naiss')
            ->limit(self::LIMITE + 1)
            ->get(['id_agent', 'matricule', 'nom_naiss', 'prenom', 'fonction']);

        return $this->groupe('agents', $lignes->map(fn (Agent $agent) => [
            'id' => $agent->id_agent,
            'titre' => trim($agent->prenom.' '.$agent->nom_naiss),
            'detail' => trim($agent->matricule.($agent->fonction ? ' · '.$agent->fonction : '')),
            'url' => '/agents?agent='.$agent->id_agent.'&q='.rawurlencode($agent->matricule),
        ])->all());
    }

    private function tickets(string $q): ?array
    {
        $lignes = Ticket::query()
            ->where(fn ($sub) => $sub
                ->where('reference_ticket', 'like', "%{$q}%")
                ->orWhere('titre', 'like', "%{$q}%")
                ->orWhere('motif', 'like', "%{$q}%"))
            ->orderByDesc('id_ticket')
            ->limit(self::LIMITE + 1)
            ->get(['id_ticket', 'reference_ticket', 'titre']);

        return $this->groupe('tickets', $lignes->map(fn (Ticket $ticket) => [
            'id' => $ticket->id_ticket,
            'titre' => $ticket->titre,
            'detail' => $ticket->reference_ticket,
            'url' => '/tickets?ticket='.$ticket->id_ticket.'&q='.rawurlencode($ticket->reference_ticket),
        ])->all());
    }

    private function achats(string $q): ?array
    {
        $lignes = Achat::query()
            ->with('fournisseur')
            ->where(fn ($sub) => $sub
                ->where('reference_achat', 'like', "%{$q}%")
                ->orWhere('numero_facture', 'like', "%{$q}%")
                ->orWhere('bon_commande', 'like', "%{$q}%"))
            ->orderByDesc('date_achat')
            ->orderByDesc('id_achat')
            ->limit(self::LIMITE + 1)
            ->get(['id_achat', 'reference_achat', 'numero_facture', 'id_fournisseur']);

        return $this->groupe('achats', $lignes->map(fn (Achat $achat) => [
            'id' => $achat->id_achat,
            'titre' => $achat->reference_achat ?: 'Achat #'.$achat->id_achat,
            'detail' => $achat->fournisseur?->raison_sociale ?? $achat->numero_facture,
            'url' => '/achats?detail='.$achat->id_achat
                .($achat->reference_achat ? '&q='.rawurlencode($achat->reference_achat) : ''),
        ])->all());
    }

    private function maintenances(string $q): ?array
    {
        $lignes = Maintenance::query()
            ->with(['equipement', 'type'])
            ->where(fn ($sub) => $sub
                ->where('technicien', 'like', "%{$q}%")
                ->orWhere('description_probleme', 'like', "%{$q}%")
                ->orWhere('diagnostic', 'like', "%{$q}%")
                ->orWhereHas('equipement', fn ($eq) => $eq
                    ->where('code_inventaire', 'like', "%{$q}%")
                    ->orWhere('designation', 'like', "%{$q}%"))
                ->orWhereHas('type', fn ($type) => $type->where('nom_type', 'like', "%{$q}%")))
            ->orderByDesc('id_maintenance')
            ->limit(self::LIMITE + 1)
            ->get(['id_maintenance', 'id_equipement', 'id_type_maintenance', 'technicien', 'date_demande']);

        return $this->groupe('maintenances', $lignes->map(fn (Maintenance $maintenance) => [
            'id' => $maintenance->id_maintenance,
            'titre' => $maintenance->equipement
                ? $maintenance->equipement->code_inventaire.' — '.$maintenance->equipement->designation
                : 'Maintenance #'.$maintenance->id_maintenance,
            'detail' => '#'.$maintenance->id_maintenance
                .($maintenance->type?->nom_type ? ' · '.$maintenance->type->nom_type : '')
                .($maintenance->technicien ? ' · '.$maintenance->technicien : ''),
            'url' => '/maintenances?detail='.$maintenance->id_maintenance
                .($maintenance->equipement?->code_inventaire
                    ? '&q='.rawurlencode($maintenance->equipement->code_inventaire)
                    : ''),
        ])->all());
    }

    private function logiciels(string $q): ?array
    {
        $lignes = Logiciel::query()
            ->where(fn ($sub) => $sub
                ->where('nom', 'like', "%{$q}%")
                ->orWhere('editeur', 'like', "%{$q}%")
                ->orWhere('version', 'like', "%{$q}%"))
            ->orderBy('nom')
            ->limit(self::LIMITE + 1)
            ->get(['id_logiciel', 'nom', 'version', 'editeur']);

        return $this->groupe('logiciels', $lignes->map(fn (Logiciel $logiciel) => [
            'id' => $logiciel->id_logiciel,
            'titre' => trim($logiciel->nom.' '.($logiciel->version ?? '')),
            'detail' => $logiciel->editeur,
            'url' => '/logiciels?detail='.$logiciel->id_logiciel.'&q='.rawurlencode($logiciel->nom),
        ])->all());
    }

    /**
     * Référentiels gérables depuis leurs pages dédiées. Le libellé et le code
     * servent de texte de recherche et d'ouverture de la page filtrée.
     */
    private function referentiels(string $q): ?array
    {
        $types = [
            ['type' => 'Direction', 'modele' => Direction::class, 'cle' => 'id_direction', 'libelle' => 'nom_direction', 'code' => 'code_direction', 'page' => '/directions'],
            ['type' => 'Service', 'modele' => Service::class, 'cle' => 'id_service', 'libelle' => 'nom_service', 'code' => 'code_service', 'page' => '/services'],
            ['type' => 'Site', 'modele' => Site::class, 'cle' => 'id_site', 'libelle' => 'nom_site', 'code' => 'code_site', 'page' => '/sites'],
            ['type' => 'Bâtiment', 'modele' => Batiment::class, 'cle' => 'id_batiment', 'libelle' => 'nom_batiment', 'code' => 'code_batiment', 'page' => '/batiments'],
            ['type' => 'Localisation', 'modele' => Localisation::class, 'cle' => 'id_localisation', 'libelle' => 'nom_localisation', 'code' => 'code_localisation', 'page' => '/localisations'],
            ['type' => 'Catégorie', 'modele' => Categorie::class, 'cle' => 'id_categorie', 'libelle' => 'nom_categorie', 'code' => 'code_categorie', 'page' => '/categories'],
            ['type' => 'Marque', 'modele' => Marque::class, 'cle' => 'id_marque', 'libelle' => 'nom_marque', 'code' => null, 'page' => '/marques'],
            ['type' => 'Modèle', 'modele' => Modele::class, 'cle' => 'id_modele', 'libelle' => 'nom_modele', 'code' => 'reference_modele', 'page' => '/modeles'],
            ['type' => 'Fournisseur', 'modele' => Fournisseur::class, 'cle' => 'id_fournisseur', 'libelle' => 'raison_sociale', 'code' => null, 'page' => '/fournisseurs'],
        ];

        $elements = [];
        $cible = mb_strtolower($q);

        foreach ($types as $type) {
            $colonnes = array_values(array_filter([$type['libelle'], $type['code']]));
            $lignes = $type['modele']::query()
                ->where(fn ($sub) => collect($colonnes)->each(
                    fn (string $colonne) => $sub->orWhere($colonne, 'like', "%{$q}%")
                ))
                ->orderBy($type['libelle'])
                ->limit(3)
                ->get(array_values(array_filter([$type['cle'], $type['libelle'], $type['code']])));

            foreach ($lignes as $ligne) {
                $code = $type['code'] ? $ligne->{$type['code']} : null;
                $libelle = $ligne->{$type['libelle']};
                $elements[] = [
                    'pertinence' => $this->pertinence($cible, [$code, $libelle]),
                    'element' => [
                        'id' => $ligne->{$type['cle']},
                        'titre' => $code ? $code.' — '.$libelle : $libelle,
                        'detail' => $type['type'],
                        'url' => $type['page'].'?q='.rawurlencode($code ?: $libelle),
                    ],
                ];
            }
        }

        /* Les types sont parcourus dans un ordre fixe : sans tri, une recherche
           large laisserait le plafond écarter les derniers (marques, modèles,
           fournisseurs) même quand ils correspondent le mieux. */
        usort($elements, fn (array $a, array $b) => $a['pertinence'] <=> $b['pertinence']);

        return $this->groupe(
            'referentiels',
            array_column($elements, 'element'),
            self::LIMITE_REFERENTIELS,
        );
    }

    /**
     * 0 si le code ou le libellé est exactement la saisie, 1 s'il commence
     * par elle, 2 s'il la contient seulement.
     */
    private function pertinence(string $cible, array $valeurs): int
    {
        $meilleur = 3;

        foreach ($valeurs as $valeur) {
            $valeur = mb_strtolower((string) $valeur);
            if ($valeur === '') {
                continue;
            }
            if ($valeur === $cible) {
                return 0;
            }
            if (str_starts_with($valeur, $cible)) {
                $meilleur = 1;
            } elseif ($meilleur > 2 && str_contains($valeur, $cible)) {
                $meilleur = 2;
            }
        }

        return $meilleur;
    }

    /** Groupe prêt pour l'affichage, ou null s'il n'a aucun résultat. */
    private function groupe(string $cle, array $elements, int $limite = self::LIMITE): ?array
    {
        if ($elements === []) {
            return null;
        }

        return [
            'cle' => $cle,
            'elements' => array_slice($elements, 0, $limite),
        ];
    }
}
