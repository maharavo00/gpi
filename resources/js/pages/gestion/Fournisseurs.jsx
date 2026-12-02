import ResourcePage from '../../components/ResourcePage';
import { Badge } from '../../components/ui';
import { badgeActif } from '../../lib/constants';
import { useT } from '../../lib/i18n';

const badgeStatut = (v) => (v === 'actif'
    ? badgeActif('actif')
    : badgeActif('inactif'));

function Ligne({ label, children }) {
    return (
        <div className="flex items-start justify-between gap-4 py-2 border-b border-slate-100 last:border-0">
            <span className="text-xs text-slate-500 shrink-0">{label}</span>
            <span className="text-sm font-medium text-slate-800 text-right break-words">{children ?? '—'}</span>
        </div>
    );
}

function FournisseurDetail({ fournisseur }) {
    const { t } = useT();

    return (
        <div className="space-y-4">
            <div className="rounded-xl border border-blue-200 bg-blue-50 p-4">
                <div className="flex items-start justify-between gap-3">
                    <div className="min-w-0">
                        <div className="text-[10px] font-bold uppercase tracking-wider text-blue-400">
                            {t('Fournisseur')}
                        </div>
                        <div className="mt-0.5 text-sm font-bold text-slate-800">
                            {fournisseur.raison_sociale ?? '—'}
                        </div>
                        {fournisseur.contact && (
                            <div className="text-[11px] text-slate-500">{fournisseur.contact}</div>
                        )}
                    </div>
                    <Badge color={badgeStatut(fournisseur.statut)}>
                        {t(fournisseur.statut ?? '—')}
                    </Badge>
                </div>
            </div>

            <div>
                <Ligne label={t('NIF')}>{fournisseur.nif ?? '—'}</Ligne>
                <Ligne label={t('STAT')}>{fournisseur.stat ?? '—'}</Ligne>
                <Ligne label={t('RCS')}>{fournisseur.rcs ?? '—'}</Ligne>
                <Ligne label={t('Contact')}>{fournisseur.contact ?? '—'}</Ligne>
                <Ligne label={t('Téléphone')}>{fournisseur.telephone ?? '—'}</Ligne>
                <Ligne label={t('Email')}>{fournisseur.email ?? '—'}</Ligne>
                <Ligne label={t('Adresse exacte')}>{fournisseur.adresse ?? '—'}</Ligne>
            </div>
        </div>
    );
}

export default function Fournisseurs() {
    return (
        <ResourcePage
            titre="Fournisseurs"
            endpoint="/referentiel/fournisseurs"
            nomRessource="fournisseurs"
            idKey="id_fournisseur"
            labelElement="Fournisseur"
            filtreStatut={[['actif', 'Actif'], ['inactif', 'Inactif']]}
            detail={(fournisseur) => <FournisseurDetail fournisseur={fournisseur} />}
            colonnes={[
                { key: 'raison_sociale', label: 'Raison sociale' },
                { key: 'nif', label: 'NIF', mono: true },
                { key: 'stat', label: 'STAT', mono: true },
                { key: 'contact', label: 'Contact' },
                { key: 'telephone', label: 'Téléphone' },
                { key: 'email', label: 'Email' },
                { key: 'adresse', label: 'Adresse exacte' },
                { key: 'rcs', label: 'RCS', mono: true },
                { key: 'statut', label: 'Statut', badge: badgeStatut },
            ]}
            champs={[
                { key: 'raison_sociale', label: 'Raison sociale', required: true },
                { key: 'nif', label: 'NIF' },
                { key: 'stat', label: 'STAT' },
                { key: 'contact', label: 'Contact' },
                { key: 'telephone', label: 'Téléphone' },
                { key: 'email', label: 'Email', type: 'email' },
                { key: 'adresse', label: 'Adresse exacte' },
                { key: 'rcs', label: 'RCS' },
                { key: 'statut', label: 'Statut', type: 'select', options: [['actif', 'Actif'], ['inactif', 'Inactif']] },
            ]}
        />
    );
}
