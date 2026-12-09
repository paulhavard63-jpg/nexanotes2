# Politique de gestion des vulnérabilités · NexaNotes

Version : 1.0 Date : 9/12/2026 Auteur(s) : Paul HAVARD

## Seuils appliqués par le pipeline

| Criticité | Dans le pipeline (bloquant / informatif) | Délai de correction | Exception possible (qui valide ?) |
|---|---|---|---|
| Critical | bloquant | Court terme | Impossible |
| High | bloquant | Court terme | Impossible |
| Medium | informatif | Moyen/long terme | Possible, validé par RSSI |
| Low | informatif | Moyen/long terme | Possible, validé par RSSI |
| CISA KEV / EPSS élevé | bloquant | Court terme | Impossible |

## Exceptions
Où sont-elles déclarées ? Quelles informations sont obligatoires ? Que se passe-t-il à leur expiration ?

Toutes les exceptions sont défini clairements et explicitements dans Tenacy (outil de management SI) et précisent l'application/image concernée, le numéro de la CVE, la criticité de la vulnérabilité (comme vu précédemment) et la raison pour laquelle l'exception a été émise. Une fois expiré, il est nécessaire de vérifier si la CVE a été patché et à défaut, refaire une analyse de risque pour voir si le risque est toujours acceptable ou non.  

## Interdits

Il est interdit d'utiliser une application ou une image qui possède une ou plusieursvulnérabilités critiques, hautes ou CISA KEV / EPSS élevé. Dans le cas où des CVE mineurs ou moyennes sont présentes, il est interdit d'utiliser l'application/l'image si aucune exception n'a été défini dans Tenacy.

## Responsabilités

| Personne | Responsabilité |
| RSSI | Valide les exceptions et renseigne les dérogations dans Tenacy |
| Equipe informatique (avec équipe cybersécurité) | Réalise l'analyse de risque |
| Equipe cybersécurité | Analyse périodiquement les applications et images utilisées et remontent toutes nouvelles alertes | 