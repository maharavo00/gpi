<?php

namespace Database\Seeders;

use App\Models\Logiciel;
use Illuminate\Database\Seeder;

class LogicielConditionsSeeder extends Seeder
{
    public function run(): void
    {
        Logiciel::query()
            ->orderBy('id_logiciel')
            ->each(function (Logiciel $logiciel): void {
                $logiciel->forceFill([
                    'cgu' => $logiciel->cgu ?: $this->cgu($logiciel->nom),
                    'cgv' => $logiciel->cgv ?: $this->cgv($logiciel->nom),
                ])->save();
            });
    }

    private function cgu(string $nom): string
    {
        return <<<TXT
EXEMPLE — CONDITIONS GÉNÉRALES D'UTILISATION

Logiciel : {$nom}

1. Objet
Les présentes conditions régissent l'utilisation du logiciel au sein de la DGSR.

2. Licence d'utilisation
Le logiciel est fourni pour un usage professionnel interne, non transférable, dans la limite du nombre de postes autorisés.

3. Obligations de l'utilisateur
L'utilisateur s'engage à ne pas copier, modifier, revendre ou diffuser le logiciel sans autorisation écrite de l'éditeur.

4. Données et confidentialité
Les données traitées restent la propriété de la DGSR. L'utilisateur doit respecter les règles de sécurité et de confidentialité en vigueur.

5. Support et mises à jour
Le support et les mises à jour sont assurés selon les conditions du contrat de maintenance ou de licence en vigueur.

6. Durée et résiliation
L'utilisation prend fin avec la licence ou en cas de manquement aux présentes conditions.

Document d'exemple — à adapter avant toute utilisation contractuelle.
TXT;
    }

    private function cgv(string $nom): string
    {
        return <<<TXT
EXEMPLE — CONDITIONS GÉNÉRALES DE VENTE

Logiciel : {$nom}

1. Objet
Les présentes conditions encadrent la vente, la livraison et la maintenance des licences du logiciel.

2. Commande
Toute commande est formalisée par un bon de commande ou un contrat signé par les parties.

3. Prix et paiement
Les prix sont indiqués en ariary, hors taxes. Le paiement est effectué selon les modalités du bon de commande.

4. Livraison et installation
Les licences et supports sont livrés selon le calendrier convenu. L'installation est réalisée par le service informatique ou le prestataire désigné.

5. Garantie et support
La garantie couvre les défauts de conformité du logiciel. Le support est assuré pendant la durée de la licence.

6. Responsabilité
Le vendeur ne peut être tenu responsable des dommages indirects liés à une utilisation non conforme du logiciel.

7. Litiges
Tout litige relève des juridictions compétentes d'Antananarivo, après tentative de règlement amiable.

Document d'exemple — à adapter avant toute utilisation contractuelle.
TXT;
    }
}
