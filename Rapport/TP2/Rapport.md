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

<h1 align="center"><u>TP2 - SAST, secrets et quality gate bloquant</u></h1>

<h2 align="center"><u>Sommaire</u></h2>

- [Etape 1 - Job sast avec Semgrep](#etape-1-job-sast-avec-semgrep)
- [Etape 2 - Job secrets avec Gitleaks](#etape-2-job-secrets-avec-gitleaks)
- [Etape 3 - Lire les échecs](#etape-3-lire-les-echecs)
- [Etape 4 - Corriger le code](#etape-4-corriger-le-code)
- [Etape 5 - Traiter le secret](#etape-5-traaiter-le-secret)
- [Etape 6 - Rendre les contrôles obligatoires](#etape-6-rendre-les-contrôles-obligatoires-obligatoires)

<h2 align="center"><u>Etape 1 - Job sast avec Semgrep</u></h2>

<div style="page-break-after: always;">
    <p>Voici le job sast avec Semgrep :</p>
    <img src="Etape 1.png" alt="Job sast avec Semgrep" width="600">
    <p>Désomrais, le pipeline effectue une vérification basé sur nos règles Semgrep et écrit son résultatle fichier "semgrep.sarif"</p>
    <p>Les deux règles maisons présentes dans le dossier "rules" permettent de vérifier que le le chargement de fichier yaml utilise "yaml.safe_load" et qu'il n'y a pas d'injection SQL possible dans le script.</p>
</div>

<h2 align="center"><u>Etape 2 - Job secrets avec Gitleaks</u></h2>

<div style="page-break-after: always;">
    <p>Voici le job secrets avec Gitleaks :</p>
    <img src="Etape 2.png" alt="Job secrets avec Gitleaks" width="600">
    <p>Désomrais, le pipeline effectue une vérifie qu'aucun secret n'est écrit en dur dans le code grâce à Gitleaks.</p>
    <p>La commande "fetch-depth: 0" permet de récupérer l'ensemble de l'historique des secrets push sur main afin de s'assurer qu'aucun secret nouveau et passé n'ait fuit.</p>
    <p>La commande "git /repo --redact -v" permet de masquer les secrets qui ont fuité dans le code afin d'empêcher la récupération de ces derniers</p>
</div>

<h2 align="center"><u>Etape 3 - Lire les échecs</u></h2>

<div style="page-break-after: always;">
    <p>Lorsque j'essaie de pousser le nouveau pipeline sur la branche main, j'obtiens les erreurs suivantes :</p>
    <img src="Etape 3.png" alt="Echecs" width="600">
    <img src="Etape 3 - Erreur job sast.png" alt="Echecs" width="600">
    <img src="Etape 3 - Erreur job secret.png" alt="Echecs" width="600">
    <p>Nous pouvons voir que les deux jobs ont échoué mais Github ne semble pas préciser l'erreur associé.</p>
</div>

<h2 align="center"><u>Etape 4 - Corriger le code</u></h2>

<div style="page-break-after: always;">
    <p>Afin de corriger les erreurs rencontrés lors du push dans Github rencontrés lors de l'étape 3, j'ai modifié le fichier "routes.py :</p>
    <img src="Etape 4.png" alt="Fichier ci.yml" width="600">
    <p>Ici nous pouvons voir que la requête SQL utilisé dans "/notes/search" ne concatène plus directeent les chaînes de caractère afin de se prémunir face aux injections SQL et que "/notes/import" utilise désormais "yaml.safe_load".</p>
</div>

<h2 align="center"><u>Etape 5 - Traiter le secret</u></h2>

<div style="page-break-after: always;">
    <p>Vu que le secret a déjà fuit sur le repo, nous devons le révoquer. Après avoir demandé au fournisseur, celui-ci a réalisé les opérations nécessaires. Désormais, nous allons modifier le fichier "config.py" afin d'tiliser une variable d'environnement pour lire le mot de passe</p>
    <img src="Etape 5 - CE1.png" alt="Fichier ci.yml" width="600">
    <p>J'ai donc modifié la ligne 8 qui utilise désormais la fonction "os.environ.get" pour lire le mot de passe via une variable d'environnement. Pour finir je vais rajouté un fichier .gitleaks pour préciser que le secret à bien été révoqué :</p>
</div>

<h2 align="center"><u>Etape 6 - Rendre les contrôles obligatoires obligatoires</u></h2>

<div style="page-break-after: always;">
  <p>Afin de s'assurer que les règles définies dans ci.yml sont respectées, je vais modifier la règle défini dans le TP1 :
  <img src="Etape 6.png" alt="Fichier ci.yml" width="600">
</div>