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

<h1 align="center"><u>Scans IaC bloquants</u></h1>

<h2 align="center"><u>Sommaire</u></h2>

- [Etape 1 - Checkov en local](#etape-1-checkov-en-local)
- [Etape 2 - Job iac](#etape-2-job-iac)
- [Etape 3 - Corriger Terraform](#etape-3-corriger-terraform)
- [Etape 4 - Durcir le Deployment Kubernetes](#etape-4-durcir-le-deployment-kubernetes)
- [Etape 5 - Écarter ce qui ne s'applique pas](#etape-5-écarter-ce-qui-ne-s'applique-pas)
- [Etape 6 - Rendre iac obligatoire](#etape-6-rendre-iac-obligatoire)

<h2 align="center"><u>Etape 1 - Checkov en local</u></h2>

<div style="page-break-after: always;">
 <p>Voici le résultat des analyses effectuées avec Checkov en local :
 <img src="Etape 1.png" alt="sca" width="600">
 <p>Note : Ceci n'est qu'une partie du résultat</p>
 <p>La commande "checkov -d infra/ --compact" a provoqué 12 contrôles en échec tandis que la commande "checkov -d k8s/ --framework kubernetes --compact" a provoqué 10 contrôles en échec</p>
</div>

<h2 align="center"><u>Etape 2 - Job iac</u></h2>

<div style="page-break-after: always;">
    <p>Voici le nouveau job iac ajouté dans mon fichier ci.yml :</p>
    <img src="Etape 2 - CE1.png" alt="sca" width="600">
    <p>Ensuite, j'ai push de nouveau l'ensemble des fichiers vers le repo Github afin d'activer ce nouveau job :</p>
    <img src="Etape 2 - CE2.png" alt="sca" width="600">
    <p>Comme attendu, le nouveau job a échoué.</p>
</div>

<h2 align="center"><u>Etape 3 - Job iac</u></h2>

<div style="page-break-after: always;">
    <p>Voici le fichier Terraform corigé</p>
    <img src="Etape 3.png" alt="sca" width="600">