# Dazai Osamu — Dossier romantique

Site statique compatible GitHub Pages. Ouvrir index.html pour tester en mode local (un serveur HTTP local est préférable). Les réponses sont sauvegardées dans le navigateur. La synchronisation nécessite Supabase.

## Publication
Dans Settings → Pages, choisir Deploy from a branch, branche main, dossier / (root), puis enregistrer.

## Synchronisation et administration
1. Créer un projet Supabase dédié. Dans Authentication → Sign In / Providers, activer Anonymous Sign-Ins et Email. Configurer les URL de redirection vers le site GitHub Pages.
2. Dans supabase.sql, remplacer VOTRE_EMAIL@example.com par votre adresse, puis exécuter le script dans SQL Editor.
3. Dans config.js, renseigner l'URL du projet et la clé publique (publishable ou anon), jamais la clé secrète/service_role.
4. Publier config.js sur GitHub.
5. Les réponses sont synchronisées sous le compte anonyme et accessibles dans Supabase (Table Editor → romance_responses) ou via la page du site ?admin=1 après connexion par lien e-mail.

La reprise automatique fonctionne sur le même navigateur tant que sa session n'est pas effacée. L'export Markdown reste disponible. La synchronisation enregistre les réponses après 650 ms d'inactivité.