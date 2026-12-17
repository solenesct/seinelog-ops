# Découverte du module — <Prénom Nom>

## Escale 1 — Scripts robustes
Q1 : set -e arrête immédiatement le script dès qu'une commande renvoie une erreur. Sans cette option, le script continue d'exécuter les lignes suivantes et affiche que tout s'est bien passé alors que la copie a échoué. Pour un script de sauvegarde lancé la nuit, c'est important pour éviter de continuer sur des données incomplètes ou de faire croire que la sauvegarde a réussi alors qu'elle est ratée.

## Escale 2 — Disque et journaux
Q2 : <REMPLACER PAR VOTRE POURCENTAGE, ex: 12%>
Q3 : Le dossier /var/log pèse <REMPLACER PAR LA TAILLE, ex: 45M>. Si les journaux grossissent sans jamais être supprimés, le disque finit par être plein à 100 %, ce qui bloque l'écriture de nouveaux fichiers et peut faire planter les applications ou le serveur.

## Escale 3 — Utilisateurs et droits
Q4 : <REMPLACER PAR LE NOMBRE AFFICHÉ par grep -c . /etc/passwd, ex: 34>
Q5 : /etc/passwd a des droits -rw-r--r-- (lisible par tout le monde), alors que /etc/shadow a des droits -rw-r----- (ou -rw-------). Seul root (et parfois le groupe shadow) peut lire /etc/shadow car il contient les empreintes des mots de passe : s'il était lisible par tous, n'importe qui pourrait tenter de casser les mots de passe des autres utilisateurs.

## Escale 4 — Planification avec cron
Q6 :
- 0 * * * * /opt/seinelog/check_disk.sh : lance le script check_disk.sh toutes les heures pile (à la minute 0).
- 0 8 * * 1 /opt/seinelog/rapport.sh : lance le script rapport.sh tous les lundis à 8h00.

## Escale 5 — Fichiers de données avec Python
Q7 : cat affiche le JSON brut sur une seule ligne, difficile à lire. python3 -m json.tool le reformate proprement avec des indentations et des sauts de ligne, et vérifie sa syntaxe. Si on supprime une accolade, json.tool affiche une erreur de syntaxe indiquant que le fichier JSON est invalide.

## Escale 6 — Services distants (API)
Q8 : created_at : <REMPLACER PAR LA DATE> - public_repos : <REMPLACER PAR LE NOMBRE>

## Escale 7 — Git
Q9 : Mon dépôt contient <REMPLACER PAR LE NOMBRE DE COMMITS> commits. Une entreprise versionne ses scripts comme du code d'application pour garder un historique des modifications (qui a changé quoi, quand et pourquoi), pouvoir revenir en arrière en cas de bug et travailler à plusieurs sans écraser le travail des collègues.