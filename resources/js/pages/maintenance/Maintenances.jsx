import ResourcePage from '../../components/ResourcePage';
import { ROLES_INTERVENTION } from '../../auth';
import { formatDate } from '../../lib/constants';

const STATUT_BOOT = {
    demandee: 'bg-slate-100 text-slate-600 border-slate-200',
    planifiee: 'bg-slate-100 text-sky-400 border-slate-200',
    en_cours: 'bg-sky-100 text-sky-400 border-sky-200',
    en_attente_piece: 'bg-jaune-100 text-jaune-400 border-jaune-200',
    terminee: 'bg-blue-600 text-white border-blue-600',
    succes: 'bg-vert-100 text-vert-400 border-vert-200',
    hors_service: 'bg-rose-100 text-rose-400 border-rose-200',
    annulee: 'bg-slate-200 text-slate-700 border-slate-300',
};
const STATUT_LIBELLE = {
    demandee: 'Demandée',
    planifiee: 'Planifiée',
    en_cours: 'En cours',
    en_attente_piece: 'En attente de pièce',
    terminee: 'Terminée',
    succes: 'Succès',
    hors_service: 'Hors service',
    annulee: 'Annulée',
};

function Ligne({ label, children }) {
    return (
        <div className="flex items-start justify-between gap-4 py-2 border-b border-slate-100 last:border-0">
            <span className="text-xs text-slate-500 shrink-0">{label}</span>
            <span className="text-sm font-medium text-slate-800 text-right">{children ?? '—'}</span>
        </div>
    );
}

/* Fiche en lecture seule : ouverte par le bouton « Détail » ou par la
   recherche globale (/maintenances?detail=12). */
function MaintenanceDetail({ maintenance: m }) {
    return (
        <div className="space-y-4">
            <div>
                <Ligne label="Équipement">
                    {m.equipement ? `${m.equipement.code_inventaire} — ${m.equipement.designation}` : '—'}
                </Ligne>
                <Ligne label="Type">{m.type?.nom_type}</Ligne>
                <Ligne label="Statut">{STATUT_LIBELLE[m.statut] ?? m.statut}</Ligne>
                <Ligne label="Technicien">{m.technicien}</Ligne>
                <Ligne label="Mode d'intervention">
                    {m.mode_intervention === 'externe' ? 'Externe' : m.mode_intervention === 'interne' ? 'Interne' : null}
                </Ligne>
                <Ligne label="Demandée le">{formatDate(m.date_demande)}</Ligne>
                <Ligne label="Ouverture">{formatDate(m.date_debut)}</Ligne>
                <Ligne label="Clôture">{formatDate(m.date_fin)}</Ligne>
            </div>

            {m.description_probleme && (
                <section className="rounded-xl border border-slate-200 bg-slate-50 p-3">
                    <div className="text-[10px] font-bold uppercase tracking-wider text-slate-400">Problème décrit</div>
                    <p className="mt-1 whitespace-pre-line text-xs leading-relaxed text-slate-600">{m.description_probleme}</p>
                </section>
            )}
            {m.diagnostic && (
                <section className="rounded-xl border border-slate-200 bg-slate-50 p-3">
                    <div className="text-[10px] font-bold uppercase tracking-wider text-slate-400">Diagnostic</div>
                    <p className="mt-1 whitespace-pre-line text-xs leading-relaxed text-slate-600">{m.diagnostic}</p>
                </section>
            )}
        </div>
    );
}

export default function Maintenances() {
    return (
        <ResourcePage
            titre="Maintenances"
            endpoint="/maintenances"
            nomRessource="maintenances"
            rolesEcriture={ROLES_INTERVENTION}
            idKey="id_maintenance"
            labelElement="Maintenance"
            titreFiche={(m) => `#${m.id_maintenance}${m.equipement ? ` — ${m.equipement.code_inventaire}` : ''}`}
            filtreStatut={Object.entries(STATUT_LIBELLE).map(([v, l]) => [v, l])}
            detail={(m) => <MaintenanceDetail maintenance={m} />}
            colonnes={[
                { key: 'equipement', label: 'Équipement', render: (m) => m.equipement ? `${m.equipement.code_inventaire} — ${m.equipement.designation}` : '—' },
                { key: 'type', label: 'Type', render: (m) => m.type?.nom_type ?? '—' },
                { key: 'date_demande', label: 'Demandée le', date: true },
                { key: 'date_debut', label: 'Ouverture', date: true },
                { key: 'date_fin', label: 'Clôture', date: true },
                { key: 'technicien', label: 'Technicien' },
                { key: 'mode_intervention', label: "Mode d'intervention", render: (m) => m.mode_intervention
                    ? <span className={m.mode_intervention === 'externe' ? 'text-orange-500 font-semibold' : 'text-sky-500 font-semibold'}>
                        {m.mode_intervention === 'externe' ? 'Externe' : 'Interne'}
                    </span>
                    : '—' },
                { key: 'statut', label: 'Statut', badge: (v) => STATUT_BOOT[v] ?? 'bg-slate-100 text-slate-700 border-slate-200', badgeLabel: (v) => STATUT_LIBELLE[v] ?? v },
            ]}
            champs={[
                { key: 'id_equipement', label: 'Équipement', type: 'ref', source: 'equipementsMini', idSource: 'id_equipement', get: (e) => `${e.code_inventaire} — ${e.designation}`, required: true },
                { key: 'id_type_maintenance', label: 'Type de maintenance', type: 'ref', source: 'typeMaintenances', idSource: 'id_type_maintenance', get: (t) => t.nom_type, required: true },
                { key: 'statut', label: 'Statut', type: 'select', options: Object.entries(STATUT_LIBELLE) },
                { key: 'technicien', label: 'Technicien' },
                { key: 'mode_intervention', label: "Mode d'intervention", type: 'select', options: [['interne', 'Technicien interne'], ['externe', 'Technicien externe']] },
                { key: 'date_demande', label: 'Date de demande', type: 'date' },
                { key: 'date_debut', label: "Date d'ouverture", type: 'date' },
                { key: 'date_fin', label: 'Date de clôture', type: 'date' },
                { key: 'description_probleme', label: 'Problème décrit', type: 'textarea' },
                { key: 'diagnostic', label: 'Diagnostic', type: 'textarea' },
            ]}
        />
    );
}
