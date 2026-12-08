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
- [Etape 6 - Corriger les dépendances](#etape-6-corriger-les-dépendances)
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
    <img src="Etape 3.png" alt="scans" width="600">
    <p>On voit que les deux scans ont été effectués et que les résultats sont disponibles.</p>
</div>
