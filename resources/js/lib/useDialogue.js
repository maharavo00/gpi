import { useEffect, useRef } from 'react';

const FOCUSABLES = 'a[href], button:not([disabled]), input:not([disabled]), select:not([disabled]), textarea:not([disabled]), [tabindex]:not([tabindex="-1"])';

/* Fenêtres ouvertes, dans l'ordre d'ouverture : seule la dernière répond à
   Échap, sinon une confirmation fermerait aussi l'assistant ou la fiche
   restés ouverts derrière. Chaque entrée retient si la fenêtre est modale,
   pour que seul le piège de la dernière modale agisse. */
const pile = [];

/* Le défilement de la page est bloqué tant qu'une fenêtre modale est ouverte.
   Compté, pour que deux fenêtres superposées ne libèrent pas la page quand
   une seule se ferme. */
let verrous = 0;
let defilementAvant = '';

function verrouillerDefilement() {
    if (verrous++ > 0) return;
    defilementAvant = document.body.style.overflow;
    document.body.style.overflow = 'hidden';
}

function deverrouillerDefilement() {
    if (verrous === 0 || --verrous > 0) return;
    document.body.style.overflow = defilementAvant;
}

/* Le déclencheur peut avoir été démonté, ou masqué par un point de rupture
   (le bouton « Ouvrir le menu » une fois l'écran repassé en desktop) : il ne
   peut alors plus recevoir le focus, et .focus() le laisserait sur body. */
function peutRecevoirFocus(el) {
    if (! (el instanceof HTMLElement) || el === document.body || ! el.isConnected) return false;
    if (el.hasAttribute('disabled') || el.closest('[inert]')) return false;
    if (el.getClientRects().length === 0) return false;
    return getComputedStyle(el).visibility !== 'hidden';
}

/**
 * Comportement clavier commun aux fenêtres de l'application (fiche, formulaires,
 * confirmations, notifications, assistant).
 *
 * - à l'ouverture : le focus va dans le panneau (`initial`, sinon le premier
 *   élément focusable, sinon le panneau lui-même) ;
 * - Échap : ferme la fenêtre ;
 * - `modal` : Tab et Maj+Tab restent à l'intérieur du panneau, et la page
 *   derrière ne défile plus ;
 * - à la fermeture : le focus revient à l'élément qui l'avait avant l'ouverture.
 *
 * `panneau` est une ref vers l'élément racine de la fenêtre, `fermer` un
 * callback stable (useCallback) qui la referme. `repli` : id de l'élément à
 * focaliser quand aucun déclencheur n'avait le focus (ouverture par lien direct).
 */
export default function useDialogue(ouvert, panneau, fermer, { initial = null, modal = true, repli = null } = {}) {
    const declencheur = useRef(null);
    /* Les appelants passent souvent un callback recréé à chaque rendu : on le
       lit par référence pour ne pas relancer l'effet (et voler le focus) à
       chaque frappe ou changement de `busy`. */
    const fermerRef = useRef(fermer);
    fermerRef.current = fermer;

    useEffect(() => {
        if (! ouvert) return undefined;
        const racine = panneau.current;
        if (! racine) return undefined;

        const jeton = Symbol('dialogue');
        pile.push({ jeton, modal });

        /* Mémorisé avant tout déplacement : bouton « Modifier », cloche, etc. */
        declencheur.current = document.activeElement instanceof HTMLElement ? document.activeElement : null;
        const cible = initial?.current ?? racine.querySelector(FOCUSABLES) ?? racine;
        cible?.focus();
        /* Certaines fenêtres apparaissent en fondu : tant que la première image
           n'est pas peinte, un élément encore en visibility:hidden ignore
           .focus(). On retente une fois l'apparition terminée. */
        const rattrapage = setTimeout(() => {
            if (cible?.isConnected && ! racine.contains(document.activeElement)) cible.focus();
        }, 80);
        if (modal) verrouillerDefilement();

        const auClavier = (e) => {
            if (e.key === 'Escape') {
                if (pile[pile.length - 1]?.jeton !== jeton) return;
                e.stopPropagation();
                fermerRef.current();
                return;
            }
            if (! modal || e.key !== 'Tab' || ! racine.isConnected) return;

            /* Deux modales superposées sont deux portails frères : sans ce
               contrôle, celle du dessous ramènerait le focus chez elle à
               chaque Tab. Seule la dernière modale ouverte piège le focus. */
            let dessus = null;
            for (let i = pile.length - 1; i >= 0; i--) {
                if (pile[i].modal) { dessus = pile[i]; break; }
            }
            if (dessus?.jeton !== jeton) return;

            const focusables = [...racine.querySelectorAll(FOCUSABLES)];
            if (focusables.length === 0) {
                e.preventDefault();
                return;
            }
            const premier = focusables[0];
            const dernier = focusables[focusables.length - 1];
            /* Le focus peut être sorti du panneau sans qu'on l'ait voulu (le
               bouton focalisé vient d'être désactivé par `busy`, par exemple) :
               dans les deux sens, Tab le ramène dans la fenêtre. */
            const dehors = ! racine.contains(document.activeElement);
            if (e.shiftKey && (document.activeElement === premier || dehors)) {
                e.preventDefault();
                dernier.focus();
            } else if (! e.shiftKey && (document.activeElement === dernier || dehors)) {
                e.preventDefault();
                premier.focus();
            }
        };

        document.addEventListener('keydown', auClavier);
        return () => {
            document.removeEventListener('keydown', auClavier);
            clearTimeout(rattrapage);
            if (modal) deverrouillerDefilement();
            const rang = pile.findIndex((e) => e.jeton === jeton);
            if (rang !== -1) pile.splice(rang, 1);
            const retour = declencheur.current;
            declencheur.current = null;
            const cible = peutRecevoirFocus(retour)
                ? retour
                : (repli ? document.getElementById(repli) : null);
            cible?.focus();
        };
    }, [ouvert, panneau, initial, modal, repli]);
}
