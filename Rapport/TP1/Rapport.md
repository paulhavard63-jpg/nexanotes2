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

<h1 align="center"><u>TP1 - Premier pipeline, analyse statique et secrets</u></h1>

<h2 align="center"><u>Sommaire</u></h2>

- [Etape 1 - Importer NexaNotes](#etape-1-importer-nexanotes)
- [Etape 2 - Ecrire le workflow CI](#etape-2-ecrire-le-workflow-ci)
- [Etape 3 - Passer par une pull request](#etape-3-passer-par-une-pull-request)
- [Etape 4 - Constater un échec](#etape-4-constater-un-echec)
- [Etape 5 - Protéger main](#etape-5-protéger-main)

<h2 align="center"><u>Etape 1 - Importer NexaNotes</u></h2>

<div style="page-break-after: always;">
    <p>Nexanotes a bien été importé et le repo Github personnel a été monté : </p>
    <img src="Etape 1 - CE1.png" alt="Etape 1 - CE1" width="600">
    <p style="text-align: center; font-style: italic;">Repo Github personnel monté</p>
    <p>Ici, nous pouvons voir que le Repo github a bien été monté en se basant sur le repo de NexaNotes patagé par le professeur. Le lien pour accéder au Repo est <a href="https://github.com/paulhavard63-jpg/nexanotes">https://github.com/paulhavard63-jpg/nexanotes</a></p>
    <p style="font-style: italic"> 2. pas fait car problème techniques donc sauté</p> 
</div>

<h2 align="center"><u>Etape 2 - Ecrire le workflow CI</u></h2>

<div style="page-break-after: always;">
    <p>Le workflow CI a été écrit et est disponible dans le repo de NexaNotes.</p>
    <p>Le lien pour accéder au workflow CI est <a href="https://github.com/paulhavard63-jpg/nexanotes/actions/workflows/main.yml">https://github.com/paulhavard63-jpg/nexanotes/actions/workflows/main.yml</a></p>
    <p>Celui-ci se base sur le CI partagé par le professeur.</p> 
</div>

<h2 align="center"><u>Etape 3 - Passer par une pull request</u></h2>

<div style="page-break-after: always;">
    <p>Les différentes commandes données dans le sujet se sont déroulés sans problème et n'ont pas retourné d'erreur. Une fois que cela a été fait, nous pouvons voir que Github a été mis à jour :</p>
    <img src="Etape 3.png" alt="Etape 3" width="600">
    <p style="text-align: center; font-style: italic;">Note : Vu que la capture d'écran a été faite plus tard dans le cours, il y a plus de pull request qui apparaissent dans Github. Celle qui nous intéresse est la première en partant du bas.</p>
    <p>Sur cette capture d'écran, nous pouvons voir que la pull request a été créée et que le workflow CI a été lancé.</p>
</div>

<h2 align="center"><u>Etape 4 - Constater un échec</u></h2>

<div style="page-break-after: always;">
    <p>Afin de provoquer un échec dans le pull request, nous avons modifier le fichier "test_notes.py" :</p>
    <img src="Etape 4 - CE1.png" alt="Etape 4 - CE1.png" width="600">
    <p>Sur cette capture d'écran, nous pouvons voir que j'ai modifié le code de sortie de la fonction "test_create_and_get" pour que la fonction renvoie une erreur. Ainsi, lors du test effectué par Github, la fonction renvoie une erreur et le workflow CI est arrêté :</p>
    <img src="Etape 3.png" alt="Etape 3 - CE2.png" width="600">
    <p style="text-align: center; font-style: italic;">Note : Vu que la capture d'écran a été faite plus tard dans le cours, il y a plus de pull request qui apparaissent dans Github. Celle qui nous intéresse est la deuxième en partant du bas.</p>
    <p>Ici, nous pouvons voir que la pull request a échoué à cause de l'erreur que nous avons provoqué</p>
</div>

<h2 align="center"><u>Etape 5 - Protéger main</u></h2>

<div style="page-break-after: always;">
    <p>Voici la nouvelle règle ajouté sur le repo Github :
    <img src="Etape 5 - CE1.png" alt="Etape 5 - CE1.png" width="600">
    <img src="Etape 5 - CE2.png" alt="Etape 5 - CE2.png" width="600">
    <p>La règle permet donc de :</p>
    <ul>
        <li>Restreindre la suppression de fichiers dans la branche main</li>
        <li>Demander une pull request avant de fusionner avec la branche princiaple</li>
        <li>Vérifier le status build-test avant de passer à l'étape suivante</li>
        <li>Bloquer les push forcés</li>
    </ul>
    <p>Ainsi, la branche principale ne peut plus subir de modification malveillante ou involontaire qui nuirait à l'application. </p>
</div>
