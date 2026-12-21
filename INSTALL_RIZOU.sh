#!/usr/bin/env bash
# RIZOU Command Center — installation préparée en mode prudent
# Ce script n'est PAS exécuté automatiquement.
set -Eeuo pipefail

PROJECT_DIR="${RIZOU_PROJECT_DIR:-rizou-mobile}"
TEMPLATE="${RIZOU_EXPO_TEMPLATE:-tabs}"

say() { printf "\n[RIZOU] %s\n" "$*"; }
fail() { printf "\n[ERREUR] %s\n" "$*" >&2; exit 1; }

say "Prévisualisation de l'installation RIZOU"
say "Dossier cible : ${PROJECT_DIR}"
say "Modèle Expo : ${TEMPLATE}"
say "Aucun fichier ne sera créé par ce mode preview."

if [[ "${1:-preview}" != "apply" ]]; then
  cat <<EOF

PLAN QUI SERA EXÉCUTÉ EN MODE APPLY
1. Vérifier Node.js, npm, Git et le dépôt courant.
2. Refuser de continuer si le dossier cible existe déjà.
3. Créer une application Expo TypeScript dans : ${PROJECT_DIR}
4. Vérifier le projet avec Expo Doctor.
5. Afficher les prochaines étapes.

Aucune publication GitHub, aucun déploiement, aucune création Supabase
et aucune modification de droits ne seront effectués.

Pour exécuter après vérification :
  bash INSTALL_RIZOU.sh apply

EOF
  exit 0
fi

say "Vérification des outils"
command -v node >/dev/null 2>&1 || fail "Node.js est introuvable. Ouvre un Codespace avec Node.js."
command -v npm  >/dev/null 2>&1 || fail "npm est introuvable."
command -v git  >/dev/null 2>&1 || fail "Git est introuvable."

node --version
npm --version
git --version

if [[ ! -d .git ]]; then
  fail "Ce dossier ne semble pas être la racine du dépôt GitHub. Ouvre le dépôt dans Codespaces."
fi

if [[ -e "$PROJECT_DIR" ]]; then
  fail "Le dossier ${PROJECT_DIR} existe déjà. Rien n'a été écrasé. Vérifie son contenu avant de relancer."
fi

say "Création de l'application Expo"
npx --yes create-expo-app@latest "$PROJECT_DIR" --template "$TEMPLATE"

cd "$PROJECT_DIR"

say "Vérification de la configuration Expo"
npx --yes expo-doctor

say "Installation terminée"
cat <<EOF

Projet créé dans : ${PROJECT_DIR}

Pour lancer l'aperçu :
  cd ${PROJECT_DIR}
  npx expo start

Pour enregistrer le code sur GitHub après vérification :
  git add ${PROJECT_DIR}
  git commit -m "Initialise RIZOU mobile application"
  git push

Le script n'a pas publié le code et n'a pas touché aux secrets.
EOF
