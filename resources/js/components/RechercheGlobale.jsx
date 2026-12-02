import { useEffect, useRef, useState } from 'react';
import { createPortal } from 'react-dom';
import { useNavigate } from 'react-router-dom';
import {
    Search, X, FolderTree, LifeBuoy, Loader2, Monitor, Package,
    ShoppingCart, Users, Wrench,
} from 'lucide-react';
import { api } from '../api';
import { useT } from '../lib/i18n';
import { sons } from '../lib/sons';

/* Libellé et icône de chaque groupe renvoyé par /api/recherche. */
const GROUPES = {
    equipements: { label: 'Équipements', Icone: Monitor },
    agents: { label: 'Agents', Icone: Users },
    tickets: { label: 'Tickets', Icone: LifeBuoy },
    achats: { label: 'Achats', Icone: ShoppingCart },
    maintenances: { label: 'Maintenances', Icone: Wrench },
    logiciels: { label: 'Logiciels', Icone: Package },
    referentiels: { label: 'Référentiels', Icone: FolderTree },
};

/**
 * Recherche globale de l'entête : interroge l'API avec un délai court,
 * affiche les résultats groupés et ouvre la page correspondante. Sur mobile,
 * un bouton ouvre le même champ dans un panneau plein écran.
 */
export default function RechercheGlobale() {
    const { t } = useT();
    const navigate = useNavigate();
    const [q, setQ] = useState('');
    const [groupes, setGroupes] = useState([]);
    const [resultatsPour, setResultatsPour] = useState('');
    const [chargement, setChargement] = useState(false);
    const [ouvert, setOuvert] = useState(false);
    const [mobile, setMobile] = useState(false);
    const [actif, setActif] = useState(0);
    const conteneur = useRef(null);
    const boutonMobile = useRef(null);
    const requete = useRef(0);

    const texte = q.trim();
    const afficher = texte.length >= 2;
    /* Les résultats d'une requête précédente ne sont ni affichés ni
       sélectionnables pendant la frappe : pas de choix involontaire. */
    const aJour = resultatsPour === texte;

    /* Numérotation continue des résultats : elle sert au clavier, quel que
       soit le groupe auquel l'élément appartient. */
    let dernierIndex = -1;
    const groupesIndexes = (aJour ? groupes : []).map((groupe) => ({
        ...groupe,
        elements: groupe.elements.map((element) => ({ ...element, index: ++dernierIndex })),
    }));
    const plats = groupesIndexes.flatMap((groupe) => groupe.elements);

    useEffect(() => {
        if (texte.length < 2) {
            setGroupes([]);
            setChargement(false);
            return;
        }

        setChargement(true);
        const numero = ++requete.current;
        const minuteur = setTimeout(() => {
            api.get('/recherche', { params: { q: texte } })
                .then(({ data }) => {
                    if (numero !== requete.current) return;
                    setGroupes(data.groupes ?? []);
                    setResultatsPour(texte);
                    setActif(0);
                })
                .catch(() => {
                    if (numero === requete.current) {
                        setGroupes([]);
                        setResultatsPour(texte);
                    }
                })
                .finally(() => {
                    if (numero === requete.current) setChargement(false);
                });
        }, 220);

        return () => clearTimeout(minuteur);
    }, [texte]);

    /* Fermeture au clic hors du champ (bureau uniquement : sur mobile le
       panneau gère lui-même sa fermeture). */
    useEffect(() => {
        if (! ouvert || mobile) return;
        const dehors = (e) => {
            if (conteneur.current && ! conteneur.current.contains(e.target)) setOuvert(false);
        };
        document.addEventListener('mousedown', dehors);
        return () => document.removeEventListener('mousedown', dehors);
    }, [ouvert, mobile]);

    useEffect(() => {
        if (plats.length === 0) return;
        document.querySelectorAll(`[data-recherche-index="${actif}"]`)
            .forEach((el) => el.scrollIntoView({ block: 'nearest' }));
    }, [actif, plats.length]);

    const fermer = () => {
        setOuvert(false);
        if (mobile) {
            setMobile(false);
            setQ('');
            setGroupes([]);
            setActif(0);
            boutonMobile.current?.focus();
        }
    };

    const choisir = (element) => {
        if (! element) return;
        sons.clic();
        setQ('');
        setGroupes([]);
        setOuvert(false);
        setMobile(false);
        navigate(element.url);
    };

    const surTouche = (e) => {
        if (e.key === 'Escape') {
            fermer();
            return;
        }
        if (! afficher || plats.length === 0) return;

        if (e.key === 'ArrowDown') {
            e.preventDefault();
            setActif((i) => (i + 1) % plats.length);
        } else if (e.key === 'ArrowUp') {
            e.preventDefault();
            setActif((i) => (i - 1 + plats.length) % plats.length);
        } else if (e.key === 'Enter') {
            e.preventDefault();
            choisir(plats[actif]);
        }
    };

    const etatVide = texte.length < 2 ? (
        <p className="px-4 py-4 text-xs text-slate-500">{t('Saisissez au moins 2 caractères pour rechercher.')}</p>
    ) : chargement || ! aJour ? (
        <p className="flex items-center gap-2 px-4 py-3 text-xs text-slate-500">
            <Loader2 size={14} className="animate-spin" /> {t('Recherche…')}
        </p>
    ) : (
        <p className="px-4 py-3 text-xs text-slate-500">{t('Aucun résultat pour')} « {texte} »</p>
    );

    /* Résultats communs aux deux panneaux ; le préfixe évite deux fois le
       même identifiant quand le panneau mobile est ouvert. */
    const resultats = (prefixe) => {
        if (plats.length === 0) return etatVide;

        return groupesIndexes.map((groupe) => {
            const meta = GROUPES[groupe.cle] ?? { label: groupe.cle, Icone: Search };

            return (
                <div key={groupe.cle} className="py-1">
                    <div className="flex items-center gap-1.5 px-3 py-1.5 text-[10px] font-bold uppercase tracking-wider text-slate-400">
                        <meta.Icone size={11} />
                        {t(meta.label)}
                    </div>
                    {groupe.elements.map((element) => {
                        const selectionne = element.index === actif;

                        return (
                            <div
                                key={`${groupe.cle}-${element.index}`}
                                id={`${prefixe}-${element.index}`}
                                data-recherche-index={element.index}
                                role="option"
                                aria-selected={selectionne}
                                onMouseEnter={() => setActif(element.index)}
                                onMouseDown={(e) => e.preventDefault()}
                                onClick={() => choisir(element)}
                                className={`px-3 py-2 cursor-pointer transition-colors ${selectionne ? 'bg-blue-50' : 'hover:bg-slate-50'}`}
                            >
                                <span className="block text-[13px] font-semibold text-slate-700 truncate">{element.titre}</span>
                                {element.detail && (
                                    <span className="block text-[11px] text-slate-500 truncate">{element.detail}</span>
                                )}
                            </div>
                        );
                    })}
                </div>
            );
        });
    };

    return (
        <>
            <button
                type="button"
                ref={boutonMobile}
                onClick={() => { setMobile(true); setOuvert(true); }}
                aria-label={t('Recherche globale')}
                title={t('Recherche globale')}
                className="sm:hidden shrink-0 p-1.5 text-slate-400 hover:text-slate-800"
            >
                <Search size={19} />
            </button>

            <div ref={conteneur} className="relative hidden sm:block w-full min-w-0 max-w-md">
                <Search size={16} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400 pointer-events-none" />
                <input
                    type="text"
                    value={q}
                    onChange={(e) => { setQ(e.target.value); setOuvert(true); }}
                    onFocus={() => setOuvert(true)}
                    onKeyDown={surTouche}
                    className="w-full min-w-0 h-10 pl-9 pr-9 bg-card-high rounded-lg text-slate-700 placeholder:text-slate-400 text-[12px] focus:outline-none focus:bg-slate-50 transition-colors"
                    placeholder={t('Rechercher…')}
                    title={t('Recherche globale : équipements, agents, tickets, achats, maintenances, logiciels, référentiels')}
                    aria-label={t('Recherche globale')}
                    role="combobox"
                    aria-expanded={ouvert && afficher}
                    aria-controls="gpi-recherche-resultats"
                    aria-autocomplete="list"
                    aria-activedescendant={afficher && plats[actif] ? `gpi-recherche-option-${actif}` : undefined}
                />
                {q !== '' && (
                    <button
                        type="button"
                        onClick={() => { setQ(''); setGroupes([]); setOuvert(false); }}
                        aria-label={t('Effacer la recherche')}
                        className="absolute right-1.5 top-1/2 -translate-y-1/2 p-1 rounded-md text-slate-400 hover:text-slate-700 hover:bg-slate-200/60 transition-colors"
                    >
                        <X size={13} />
                    </button>
                )}

                {ouvert && afficher && (
                    <div
                        id="gpi-recherche-resultats"
                        role="listbox"
                        className="anim-pop absolute left-0 right-0 top-full mt-1.5 z-50 max-h-[70vh] overflow-y-auto bg-card border border-slate-200/60 rounded-xl shadow-2xl text-slate-700"
                    >
                        {resultats('gpi-recherche-option')}
                    </div>
                )}
            </div>

            {/* Portail : l'entête a un backdrop-filter, qui ferait de lui le
                repère du position:fixed et réduirait le panneau à sa hauteur. */}
            {mobile && createPortal(
                <div
                    role="dialog"
                    aria-modal="true"
                    aria-label={t('Recherche globale')}
                    className="sm:hidden fixed inset-0 z-[60] bg-slate-950/70 backdrop-blur-sm"
                    onMouseDown={(e) => { if (e.target === e.currentTarget) fermer(); }}
                >
                    <div className="anim-pop m-3 bg-card rounded-2xl border border-slate-200/60 shadow-2xl overflow-hidden">
                        <div className="flex items-center gap-1.5 p-2 border-b border-slate-200/60">
                            <Search size={17} className="ml-1 shrink-0 text-slate-400" />
                            <input
                                autoFocus
                                type="text"
                                value={q}
                                onChange={(e) => { setQ(e.target.value); setOuvert(true); }}
                                onKeyDown={surTouche}
                                className="flex-1 min-w-0 h-10 px-1 bg-transparent text-sm text-slate-700 placeholder:text-slate-400 focus:outline-none"
                                placeholder={t('Rechercher…')}
                                aria-label={t('Recherche globale')}
                                role="combobox"
                                aria-expanded={afficher}
                                aria-controls="gpi-recherche-mobile"
                                aria-autocomplete="list"
                                aria-activedescendant={afficher && plats[actif] ? `gpi-recherche-mobile-option-${actif}` : undefined}
                            />
                            <button
                                type="button"
                                onClick={fermer}
                                aria-label={t('Fermer')}
                                className="p-1.5 rounded-lg text-slate-400 hover:text-slate-700 hover:bg-slate-100"
                            >
                                <X size={18} />
                            </button>
                        </div>
                        <div id="gpi-recherche-mobile" role="listbox" className="max-h-[65vh] overflow-y-auto">
                            {resultats('gpi-recherche-mobile-option')}
                        </div>
                    </div>
                </div>,
                document.body,
            )}
        </>
    );
}
