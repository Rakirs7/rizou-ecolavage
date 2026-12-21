# RIZOU Command Center — mode preview

Ce paquet prépare l'installation initiale de l'application mobile RIZOU.
Il ne s'exécute pas automatiquement et ne modifie pas votre dépôt à la simple ouverture.

## Contenu
- `INSTALL_RIZOU.sh` : installateur avec mode `preview` par défaut.
- `README_RIZOU_INSTALLATION.md` : instructions.

## Prérequis
- Un Codespace ouvert à la racine du dépôt GitHub `rizou-ecolavage`.
- Node.js, npm et Git disponibles dans le Codespace.

## Utilisation
1. Ajoutez `INSTALL_RIZOU.sh` à la racine du dépôt.
2. Dans le terminal du Codespace, vérifiez le plan :
   `bash INSTALL_RIZOU.sh`
3. Si le plan vous convient, lancez explicitement :
   `bash INSTALL_RIZOU.sh apply`

Le script crée `rizou-mobile/` uniquement si ce dossier n'existe pas déjà.
Il ne pousse rien sur GitHub, ne crée pas de projet Supabase et ne configure aucun secret.
Après installation, vérifiez le projet avant tout commit/push.

## Important
Ce paquet est un premier installateur de fondation Expo, pas l'application RIZOU complète.
Les espaces client, employé, responsable et directeur, les règles métier, la sécurité
serveur, les intégrations et les tests fonctionnels seront construits et vérifiés ensuite.
