<table width="100%">
  <tr>
    <td valign="middle">
      <strong>Paul Havard</strong><br>
      M2 Cybersécurité Engi.
    </td>
    <td align="right" valign="middle">
      <img src="logo.png" alt="Logo" width="242">
    </td>
  </tr>
</table>

<h1 align="center"><u>TP3 - Dépendances, image et politique</u></h1>

<h2 align="center"><u>Sommaire</u></h2>

- [Etape 1 - Job sca](#etape-1-job-sca)
- [Etape 2 - Job image-scan](#etape-2-job-image-scan)
- [Etape 3 - Lire les résultats](#etape-3-lire-les-résultats)
- [Etape 4 - Écrire SECURITY-POLICY.md](#etape-4-écrire-security-policy-md)
- [Etape 5 - Corriger les dépendances](#etape-5-corriger-les-dépendances)
- [Etape 6 - Durcir le Dockerfile](#etape-6-durcir-le-dockerfile)
- [Etape 7 - Une exception datée](#etape-7-une-exception-datée)

<h2 align="center"><u>Etape 1 - Job sca</u></h2>

<div style="page-break-after: always;">
    <p>Voici le nouveau job ajouté dans le fichier ci.yaml :</p>
    <img src="Etape 1.png" alt="sca" width="600">
    <p>Ce nouveau job permet de faire un scan grâce à Trivy. Nous utilisons le SHA de Trivy afin de nous assurer d'utiliser la bonne version et non une version usurpée ou vérolée.</p>
</div>

<h2 align="center"><u>Etape 2 - Job image-scan</u></h2>

<div style="page-break-after: always;">
    <p>Voici le nouveau job ajouté dans le fichier ci.yml :</p>
    <img src="Etape 2.png" alt="image-scan" width="600">
</div>

<h2 align="center"><u>Etape 3 - Lire les résultats</u></h2>

<div style="page-break-after: always;">
    <p>Pour voir les scans, il faut d'abord push le nouveau fichier ci.yaml sur le repo Github. Une fois fait, j'obtiens le résultat suivant :</p>
    
    <p>Note : La capture d'écran ne montre qu'une partie du résultat.
    <p>En étudiant le résultat, j'ai remarqué que Trivy avait remonté 173 CVE dont 3 Critiques et 170 Hautes.</p>
</div>

<h2 align="center"><u>Etape 4 - Écrire SECURITY-POLICY.md</u></h2>

<div style="page-break-after: always;">
  <p>Voir le fichier "SECURITY-POLICY.md" (dans le même répertoire)</p>
</div>

<h2 align="center"><u>Etape 5 - Corriger les dépendances</u></h2>

<div style="page-break-after: always;">
  <p>En me basant sur le résultat d'analyse de Trivy, j'ai modifié le fichier "requirement.txt" comme suivi :
  <img src="Etape 5 - CE1.png" alt="scans" width="600">
  <p>Nous pouvons voir que j'ai mis à jour les dépendances qui corrigent les différentes CVE que Trivy avait remonté lors de son analyse. Ainsi, les CVE ont reçu les patchs adéquats et ne seront plus exploitables. Lorsuqe je réessaie la commande "pytest" je reçois le résultat suivant :</p>
  <img src="Etape 5 - CE2.png" alt="scans" width="600">
  <p>Nous pouvons voir que quelques alertes sont remontées mais aucune vulnérabilités.
</div>

<h2 align="center"><u>Etape 6 - Durcir le Dockerfile</u></h2>

<div style="page-break-after: always;">
  <p>Voici le fichier Dockerfile une fois durcit :</p>
  <img src="Etape 6.png" alt="scans" width="600">
  <p>Nous pouvons voir que la construction de l'image se déroule en deux étapes : la partie "builder" et la partie "runtime". La partie builder construit l'image, il télécharge l'image et les dépendances nécessaires au bon fonctionnement de l'application. La partie runtime définit les paramètres de l'image.</p>
</div>

<h2 align="center"><u>Etape 7 - Une exception datée</u></h2>

<div style="page-break-after: always;">
  <p>Voici le fichier .trivyignore avec les modifications demandées :
  <img src="Etape 7.png" alt="scans" width="600">
  <p>Nous pouvons voir que Trivy ignore désormais la CVE-2024-34069. Cette exception aurait été posé dans le cas où la migration vers une version suppérieure n'atit pas possible car l'application doit rester disponible pour les utilisateurs malgré le risque associé. Par conséquent, une analyse de risque doit être effectué puis validé par le RSSI.</p>
</div>