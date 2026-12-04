import { useCallback, useEffect, useRef, useState } from 'react';
import { createPortal } from 'react-dom';
import { Plus, ArrowLeftRight, Undo2, X, FileDown, Eye, Pencil } from 'lucide-react';
import { api } from '../../api';
import {
    Spinner, PageHeader, EmptyState, Badge, Field, inputClass, ErrorText,
    ConfirmModal, EditModal,
} from '../../components/ui';
import { formatDate, STATUTS_EQUIPEMENT } from '../../lib/constants';
import { telechargerExport, nomExport } from '../../lib/exports';
import { useAuth, aRole, ROLES_ECRITURE } from '../../auth';
import { useT } from '../../lib/i18n';
import useDialogue from '../../lib/useDialogue';

const aujourdhui = () => new Date().toISOString().slice(0, 10);
const MOTIFS_AFFECTATION = ['Dotation', 'Bon'];

const affectationVide = () => ({
    id_equipement: '',
    id_direction: '',
    id_service: '',
    date_affectation: aujourdhui(),
    date_fin: '',
    motif: '',
    commentaire: '',
});

const dateIso = (valeur) => (valeur ? String(valeur).slice(0, 10) : '');

const nomAgent = (affectation) => (
    affectation.agent
        ? `${affectation.agent.prenom} ${affectation.agent.nom_naiss}`
        : '—'
);

const directionDe = (affectation) => affectation.direction ?? affectation.agent?.direction;
const serviceDe = (affectation) => affectation.service ?? affectation.agent?.service;

const nomDestinataire = (affectation) => (
    affectation.agent
        ? `${affectation.agent.prenom} ${affectation.agent.nom_naiss}`
        : serviceDe(affectation)?.nom_service ?? directionDe(affectation)?.nom_direction ?? '—'
);

const libelleDirection = (affectation) => {
    const direction = directionDe(affectation);
    if (! direction) return '—';
    return direction.code_direction
        ? `${direction.code_direction} — ${direction.nom_direction}`
        : direction.nom_direction;
};

const libelleService = (affectation) => serviceDe(affectation)?.nom_service ?? '—';

function Ligne({ label, children }) {
    return (
        <div className="flex items-start justify-between gap-4 py-2 border-b border-slate-100 last:border-0">
            <span className="text-xs text-slate-500 shrink-0">{label}</span>
            <span className="text-sm font-medium text-slate-800 text-right">{children ?? '—'}</span>
        </div>
    );
}

function AffectationDetail({ affectation }) {
    const { t } = useT();
    const agent = affectation.agent;

    return (
        <div className="space-y-4">
            <div className="rounded-xl border border-blue-200 bg-blue-50 p-4">
                <div className="flex items-start justify-between gap-3">
                    <div className="min-w-0">
                        <div className="text-[10px] font-bold uppercase tracking-wider text-blue-400">
                            {t(agent ? 'Agent' : 'Service destinataire')}
                        </div>
                        <div className="mt-0.5 text-sm font-bold text-slate-800">
                            {agent ? nomAgent(affectation) : (serviceDe(affectation)?.nom_service ?? libelleDirection(affectation))}
                        </div>
                        <div className="text-[11px] text-slate-500">
                            {agent
                                ? `${agent.matricule ?? '—'}${agent.fonction ? ` · ${agent.fonction}` : ''}`
                                : libelleDirection(affectation)}
                        </div>
                    </div>
                    <Badge color={affectation.date_fin
                        ? 'bg-slate-100 text-slate-500 border-slate-200'
                        : 'bg-vert-100 text-vert-400 border-vert-200'}>
                        {affectation.date_fin ? t('Terminée') : t('En cours')}
                    </Badge>
                </div>

                <div className="mt-3 grid grid-cols-1 sm:grid-cols-2 gap-2">
                    <div className="rounded-lg border border-blue-100 bg-card p-2.5">
                        <div className="text-[10px] font-bold uppercase tracking-wider text-slate-400">
                            {t('Direction')}
                        </div>
                        <div className="mt-0.5 text-xs font-semibold text-slate-700">
                            {libelleDirection(affectation)}
                        </div>
                    </div>
                    <div className="rounded-lg border border-blue-100 bg-card p-2.5">
                        <div className="text-[10px] font-bold uppercase tracking-wider text-slate-400">
                            {t('Service')}
                        </div>
                        <div className="mt-0.5 text-xs font-semibold text-slate-700">
                            {libelleService(affectation)}
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <Ligne label={t('Équipement')}>
                    <span className="font-mono text-xs font-bold text-blue-300">
                        {affectation.equipement?.code_inventaire ?? '—'}
                    </span>
                    {affectation.equipement?.designation && (
                        <span className="text-slate-600"> — {affectation.equipement.designation}</span>
                    )}
                </Ligne>
                <Ligne label={t('Date de début')}>{formatDate(affectation.date_affectation)}</Ligne>
                <Ligne label={t('Date de fin')}>
                    {affectation.date_fin ? formatDate(affectation.date_fin) : t('En cours')}
                </Ligne>
                <Ligne label={t('Motif')}>{affectation.motif || '—'}</Ligne>
            </div>

            <div className="rounded-xl border border-slate-200 bg-slate-50 p-3">
                <div className="text-[10px] font-bold uppercase tracking-wider text-slate-400">
                    {t('Commentaire')}
                </div>
                <p className="mt-1 whitespace-pre-line text-xs leading-relaxed text-slate-600">
                    {affectation.commentaire || t('Aucun commentaire.')}
                </p>
            </div>
        </div>
    );
}

export default function Affectations() {
    const { user } = useAuth();
    const { t } = useT();
    const peutEcrire = aRole(user, ROLES_ECRITURE);
    const [items, setItems] = useState(null);
    const [equipements, setEquipements] = useState([]);
    const [ref, setRef] = useState(null);
    const [modal, setModal] = useState(null);
    const [form, setForm] = useState(() => affectationVide());
    const [errors, setErrors] = useState(null);
    const [busy, setBusy] = useState(false);
    const [pdfEnCours, setPdfEnCours] = useState(false);
    const [aRestituer, setARestituer] = useState(null);
    const [busyRestitution, setBusyRestitution] = useState(false);
    const [aConsulter, setAConsulter] = useState(null);
    const fichePanneau = useRef(null);
    const fermerFiche = useCallback(() => setAConsulter(null), []);
    useDialogue(!! aConsulter, fichePanneau, fermerFiche, { repli: 'titre-page' });

    const imprimerPdf = async () => {
        setPdfEnCours(true);
        try {
            await telechargerExport('/rapports/pdf/ressource/affectations', {}, nomExport('registre_affectations'));
        } finally {
            setPdfEnCours(false);
        }
    };

    const load = useCallback(async () => {
        const { data } = await api.get('/affectations');
        setItems(data);
    }, []);

    useEffect(() => { load(); }, [load]);
    useEffect(() => {
        api.get('/equipements', { params: { per_page: 100 } }).then(({ data }) => setEquipements(data.data));
        api.get('/referentiel').then(({ data }) => setRef(data));
    }, []);

    const ouvrirCreation = () => {
        setForm(affectationVide());
        setErrors(null);
        setModal({ mode: 'create' });
    };

    const ouvrirEdition = (affectation) => {
        setForm({
            id_equipement: affectation.id_equipement,
            id_direction: affectation.id_direction ?? affectation.agent?.direction?.id_direction ?? '',
            id_service: affectation.id_service ?? affectation.agent?.service?.id_service ?? '',
            date_affectation: dateIso(affectation.date_affectation),
            date_fin: dateIso(affectation.date_fin),
            motif: affectation.motif ?? '',
            commentaire: affectation.commentaire ?? '',
        });
        setErrors(null);
        setModal({ mode: 'edit', affectation });
    };

    const submit = async (e) => {
        e.preventDefault();
        setBusy(true);
        setErrors(null);
        try {
            const payload = {
                id_equipement: Number(form.id_equipement),
                id_direction: form.id_direction ? Number(form.id_direction) : null,
                id_service: form.id_service ? Number(form.id_service) : null,
                date_affectation: form.date_affectation,
                date_fin: form.date_fin || null,
                motif: form.motif || null,
                commentaire: form.commentaire || null,
            };

            if (modal?.mode === 'edit') {
                await api.put(`/affectations/${modal.affectation.id_affectation}`, payload);
            } else {
                await api.post('/affectations', payload);
            }

            setModal(null);
            setForm(affectationVide());
            await load();
        } catch (err) {
            setErrors(err.response?.data?.errors ?? { erreur: [t('Affectation impossible.')] });
        } finally {
            setBusy(false);
        }
    };

    const restituer = (affectation) => {
        setARestituer(affectation);
    };

    const confirmerRestitution = async () => {
        if (! aRestituer) return;
        setBusyRestitution(true);
        try {
            await api.post(`/affectations/${aRestituer.id_affectation}/restitution`, {});
            await load();
            setARestituer(null);
        } finally {
            setBusyRestitution(false);
        }
    };

    if (! items) return <Spinner label={t('Chargement des affectations…')} />;

    const actives = items.filter((a) => ! a.date_fin);
    const passees = items.filter((a) => a.date_fin);

    const equipementAffiche = equipements.find((eq) => String(eq.id_equipement) === String(form.id_equipement))
        ?? modal?.affectation?.equipement;

    const directionsDisponibles = [...new Map(
        [
            ...(ref?.directions ?? []),
            ...(modal?.affectation?.direction ? [modal.affectation.direction] : []),
            ...(modal?.affectation?.agent?.direction ? [modal.affectation.agent.direction] : []),
        ].map((d) => [d.id_direction, d]),
    ).values()].sort((a, b) => `${a.code_direction ?? ''} ${a.nom_direction}`.localeCompare(`${b.code_direction ?? ''} ${b.nom_direction}`, 'fr'));

    const servicesDisponibles = [...new Map(
        [
            ...(ref?.services ?? []),
            ...(modal?.affectation?.service ? [modal.affectation.service] : []),
            ...(modal?.affectation?.agent?.service ? [modal.affectation.agent.service] : []),
        ]
            .filter((s) => String(s.id_direction) === String(form.id_direction))
            .map((s) => [s.id_service, s]),
    ).values()].sort((a, b) => `${a.code_service ?? ''} ${a.nom_service}`.localeCompare(`${b.code_service ?? ''} ${b.nom_service}`, 'fr'));

    return (
        <div>
            <PageHeader
                title={t('Affectations')}
                subtitle={`${actives.length} ${t(' en cours · ')}${passees.length} ${t(' terminée(s)')}`}
                actions={
                    <>
                        <button
                            onClick={imprimerPdf}
                            disabled={pdfEnCours}
                            className="inline-flex items-center gap-1.5 px-3 py-2 rounded-lg border border-blue-200 bg-blue-50 hover:bg-blue-100 text-blue-300 text-sm font-bold transition-all disabled:opacity-60"
                        >
                            <FileDown size={15} /> {pdfEnCours ? t('Génération…') : t('Imprimer PDF')}
                        </button>
                        {peutEcrire && (
                            <button onClick={ouvrirCreation} className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl bg-blue-700 hover:bg-blue-800 text-white text-sm font-bold shadow-sm">
                                <Plus size={15} /> {t('Affecter un équipement')}
                            </button>
                        )}
                    </>
                }
            />

            <div className="bg-card rounded-2xl border border-slate-200 shadow-sm overflow-hidden mb-4">
                <div className="px-4 py-3 bg-slate-50 border-b border-slate-200 text-xs font-bold uppercase tracking-wide text-slate-500">
                    {t('Affectations en cours')}
                </div>
                <div className="divide-y divide-slate-100">
                    {actives.map((a) => (
                        <div key={a.id_affectation} className="p-4 flex flex-col sm:flex-row sm:items-center justify-between gap-3 hover:bg-blue-50/40 transition">
                            <div className="flex items-center gap-3 min-w-0">
                                <div className="w-9 h-9 rounded-xl bg-blue-100 text-blue-400 flex items-center justify-center shrink-0">
                                    <ArrowLeftRight size={16} />
                                </div>
                                <div className="min-w-0">
                                    <div className="font-semibold text-slate-800 text-sm truncate">
                                        {nomDestinataire(a)}
                                        {a.agent?.fonction && (
                                            <span className="text-slate-400 font-normal"> · {a.agent.fonction}</span>
                                        )}
                                    </div>
                                    <div className="text-[11px] text-slate-500">
                                        {a.equipement?.code_inventaire} — {a.equipement?.designation}{t(' · depuis le ')}{formatDate(a.date_affectation)}
                                    </div>
                                    <div className="mt-0.5 flex flex-wrap gap-x-2 gap-y-0.5 text-[11px] text-slate-500">
                                        <span><span className="text-slate-400">{t('Direction')} :</span> {libelleDirection(a)}</span>
                                        <span className="text-slate-300">·</span>
                                        <span><span className="text-slate-400">{t('Service')} :</span> {libelleService(a)}</span>
                                    </div>
                                </div>
                            </div>
                            <div className="flex flex-wrap items-center justify-end gap-1.5 shrink-0">
                                <button
                                    onClick={() => setAConsulter(a)}
                                    title={t('Voir le détail')}
                                    className="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-lg border border-blue-200/60 bg-blue-50 hover:bg-blue-100 text-blue-300 text-xs font-semibold transition-all"
                                >
                                    <Eye size={13} /> {t('Détail')}
                                </button>
                                {peutEcrire && (
                                    <button
                                        onClick={() => ouvrirEdition(a)}
                                        title={t('Modifier')}
                                        className="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-lg border border-orange-200/60 bg-orange-100 hover:bg-orange-200 text-orange-400 text-xs font-semibold transition-all"
                                    >
                                        <Pencil size={13} /> <span className="hidden sm:inline">{t('Modifier')}</span>
                                    </button>
                                )}
                                <button
                                    onClick={() => restituer(a)}
                                    disabled={! peutEcrire}
                                    title={peutEcrire ? t('Restituer au stock') : t('Restitution réservée aux gestionnaires')}
                                    className="shrink-0 inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg border border-slate-300 text-xs font-bold text-slate-600 hover:bg-slate-50 hover:text-slate-700 hover:border-slate-300 disabled:opacity-40 disabled:cursor-not-allowed"
                                >
                                    <Undo2 size={13} /> {t('Restituer')}
                                </button>
                            </div>
                        </div>
                    ))}
                    {actives.length === 0 && <EmptyState icon={ArrowLeftRight} title={t('Aucune affectation active')} />}
                </div>
            </div>

            {passees.length > 0 && (
                <div className="bg-card rounded-2xl border border-slate-200 shadow-sm overflow-hidden">
                    <div className="px-4 py-3 bg-slate-50 border-b border-slate-200 text-xs font-bold uppercase tracking-wide text-slate-500">
                        {t('Historique')}
                    </div>
                    <div className="divide-y divide-slate-100">
                        {passees.map((a) => (
                            <div key={a.id_affectation} className="p-3.5 flex flex-col sm:flex-row sm:items-center justify-between gap-2 text-sm">
                                <div className="min-w-0">
                                    <div>
                                        <span className="font-medium text-slate-700">{nomDestinataire(a)}</span>
                                        <span className="text-slate-500"> · {a.equipement?.code_inventaire}</span>
                                    </div>
                                    <div className="flex flex-wrap gap-x-2 gap-y-0.5 text-[11px] text-slate-500">
                                        <span><span className="text-slate-400">{t('Direction')} :</span> {libelleDirection(a)}</span>
                                        <span className="text-slate-300">·</span>
                                        <span><span className="text-slate-400">{t('Service')} :</span> {libelleService(a)}</span>
                                    </div>
                                    <div className="text-[11px] text-slate-400 whitespace-nowrap">
                                        {formatDate(a.date_affectation)} → {formatDate(a.date_fin)}
                                    </div>
                                </div>
                                <div className="flex flex-wrap items-center justify-end gap-1.5 shrink-0">
                                    <button
                                        onClick={() => setAConsulter(a)}
                                        title={t('Voir le détail')}
                                        className="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-lg border border-blue-200/60 bg-blue-50 hover:bg-blue-100 text-blue-300 text-xs font-semibold transition-all"
                                    >
                                        <Eye size={13} /> {t('Détail')}
                                    </button>
                                    {peutEcrire && (
                                        <button
                                            onClick={() => ouvrirEdition(a)}
                                            title={t('Modifier')}
                                            className="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-lg border border-orange-200/60 bg-orange-100 hover:bg-orange-200 text-orange-400 text-xs font-semibold transition-all"
                                        >
                                            <Pencil size={13} /> <span className="hidden sm:inline">{t('Modifier')}</span>
                                        </button>
                                    )}
                                </div>
                            </div>
                        ))}
                    </div>
                </div>
            )}

            {/* Fiche détaillée de l'affectation */}
            {aConsulter && createPortal(
                <div
                    className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-950/70 backdrop-blur-sm anim-fade-in"
                    onMouseDown={(e) => { if (e.target === e.currentTarget) fermerFiche(); }}
                >
                    <div
                        ref={fichePanneau}
                        role="dialog"
                        aria-modal="true"
                        aria-labelledby="fiche-affectation"
                        className="anim-pop bg-card rounded-2xl shadow-2xl w-full max-w-xl max-h-[90vh] flex flex-col border border-slate-200/50"
                    >
                        <div className="flex items-center justify-between gap-3 px-5 py-4 border-b border-slate-200/50 shrink-0">
                            <h2 id="fiche-affectation" className="font-bold text-slate-800">
                                {t("Détail de l'affectation")}
                                <span className="ml-2 font-mono text-xs font-semibold text-blue-300">
                                    {aConsulter.equipement?.code_inventaire ?? ''}
                                </span>
                            </h2>
                            <button onClick={fermerFiche} aria-label={t('Fermer')} className="p-1.5 text-slate-400 hover:text-slate-800 transition">
                                <X size={18} />
                            </button>
                        </div>
                        <div className="p-5 overflow-y-auto flex-1">
                            <AffectationDetail affectation={aConsulter} />
                        </div>
                    </div>
                </div>,
                document.body,
            )}

            {/* Création / modification d'une affectation */}
            <EditModal
                open={!! modal}
                mode={modal?.mode}
                onClose={() => setModal(null)}
                onSubmit={submit}
                busy={busy}
                title={modal?.mode === 'edit'
                    ? `${t('Modifier')} — ${modal.affectation?.equipement?.code_inventaire ?? ''}`
                    : t('Affecter un équipement')}
                submitLabel={modal?.mode === 'edit' ? t('Enregistrer les modifications') : t('Affecter')}
                width="max-w-lg"
            >
                <div className="space-y-3">
                    <ErrorText errors={errors} />

                    {modal?.mode === 'edit' ? (
                    <div className="mb-3 rounded-lg border border-slate-200 bg-slate-50 px-3 py-2">
                        <div className="text-[10px] font-bold uppercase tracking-wider text-slate-400">
                            {t('Équipement')}
                        </div>
                        <div className="mt-0.5 text-sm font-semibold text-slate-700">
                            {equipementAffiche?.code_inventaire ?? '—'}
                            {equipementAffiche?.designation ? ` — ${equipementAffiche.designation}` : ''}
                        </div>
                    </div>
                ) : (
                    <Field label={t('Équipement')} required>
                        <select required value={form.id_equipement} onChange={(e) => setForm({ ...form, id_equipement: e.target.value })} className={inputClass}>
                            <option value="">{t('Choisir un équipement…')}</option>
                            {equipements.map((eq) => (
                                <option key={eq.id_equipement} value={eq.id_equipement}>
                                    {eq.code_inventaire} — {eq.designation} ({STATUTS_EQUIPEMENT[eq.statut]?.label ?? eq.statut})
                                </option>
                            ))}
                        </select>
                    </Field>
                )}

                <Field label={t('Direction')} required>
                    <select
                        required
                        value={form.id_direction}
                        onChange={(e) => setForm({ ...form, id_direction: e.target.value, id_service: '' })}
                        className={inputClass}
                    >
                        <option value="">{t('Choisir la direction…')}</option>
                        {directionsDisponibles.map((d) => (
                            <option key={d.id_direction} value={d.id_direction}>
                                {d.code_direction ? `${d.code_direction} — ` : ''}{d.nom_direction}
                            </option>
                        ))}
                    </select>
                </Field>

                <Field label={t('Service')}>
                    <select
                        disabled={! form.id_direction}
                        value={form.id_service}
                        onChange={(e) => setForm({ ...form, id_service: e.target.value })}
                        className={inputClass}
                    >
                        <option value="">{t('Aucun service')}</option>
                        {servicesDisponibles.map((s) => (
                            <option key={s.id_service} value={s.id_service}>
                                {s.code_service ? `${s.code_service} — ` : ''}{s.nom_service}
                            </option>
                        ))}
                    </select>
                </Field>

                <Field label={t("Date d'affectation")} required>
                    <input type="date" required value={form.date_affectation} onChange={(e) => setForm({ ...form, date_affectation: e.target.value })} className={inputClass} />
                </Field>

                {modal?.mode === 'edit' && form.date_fin && (
                    <Field label={t('Date de fin')}>
                        <div className="block w-full px-3 py-2 bg-slate-100 border border-slate-200/50 rounded-lg text-sm text-slate-500">
                            {formatDate(form.date_fin)}
                        </div>
                    </Field>
                )}

                <Field label={t('Motif')}>
                    <select value={form.motif} onChange={(e) => setForm({ ...form, motif: e.target.value })} className={inputClass}>
                        <option value="">{t('Choisir un motif…')}</option>
                        {MOTIFS_AFFECTATION.map((motif) => (
                            <option key={motif} value={motif}>{t(motif)}</option>
                        ))}
                        {form.motif && ! MOTIFS_AFFECTATION.includes(form.motif) && (
                            <option value={form.motif}>{form.motif}</option>
                        )}
                    </select>
                </Field>

                    <Field label={t('Commentaire')}>
                        <textarea rows={3} value={form.commentaire} onChange={(e) => setForm({ ...form, commentaire: e.target.value })} className={inputClass} />
                    </Field>
                </div>
            </EditModal>

            {/* Confirmation de restitution */}
            <ConfirmModal
                open={!! aRestituer}
                title={t('Confirmer la restitution')}
                message={aRestituer
                    ? <>{t("L'équipement ")}<strong className="text-slate-700">{aRestituer.equipement?.code_inventaire} — {aRestituer.equipement?.designation}</strong>{t(" sera rendu au stock et l'affectation de ")}<strong className="text-slate-700">{nomDestinataire(aRestituer)}</strong>{t(' sera clôturée.')}</>
                    : ''}
                confirmLabel={t('Restituer')}
                danger={false}
                busy={busyRestitution}
                onConfirm={confirmerRestitution}
                onClose={() => setARestituer(null)}
            />
        </div>
    );
}
