# Roblox Studio Pro

Ce skill aide un assistant à construire et tester un jeu Roblox. Les deux outils de contrôle fonctionnent aussi séparément. Ils lisent la scène sans corriger ni supprimer les objets.

## Kit UI

[Installer le HUD et les menus](ui/README.md) dans StarterGui. Trois styles sans néon, une boutique en aperçu, un inventaire, des objectifs et un sélecteur de thème. La démo fonctionne localement sans achat réel.

## Essayer en deux minutes

1. Dans une place de test, créer un bloc ancré. Le dupliquer exactement au même endroit et appliquer Neon à une seule copie.
2. Lire le [script Studio](scripts/audit_studio.luau), puis le coller dans la barre de commande en mode édition. Consulter la fenêtre Output.
3. Chercher COINCIDENT_BLOCK et NEON. Déplacer la copie, remplacer le néon par du bois et recommencer. Comparer les résultats à ceux de la scène initiale.

Ce scénario est un essai manuel à réaliser dans Studio. Le test automatisé Lua emploie des objets simulés.

## Utiliser le skill

Copier le dossier complet sous `.agents/skills/roblox-studio-pro/` dans un projet Codex, puis ouvrir une nouvelle session. Les instructions, les guides et les outils doivent rester ensemble. L’accès à Studio dépend de la connexion disponible.

> Utilise $roblox-studio-pro pour construire un lobby de pétanque enneigé. Garde des avatars R6, choisis les textures, rends le terrain lisible sans néon et vérifie les raccords depuis la caméra mobile.

## Choisir une fiche

- [Construire un parcours et orienter le joueur](references/level-design.md)
- [Choisir les matières et préparer un export Blender](references/art.md)
- [Concevoir les combats et le multijoueur](references/gameplay.md)
- [Protéger récompenses et sauvegardes](references/server.md)
- [Animer les personnages et tester les interfaces](references/interaction.md)
- [Lancer les contrôles, comprendre les limites et mesurer les performances](references/verification.md)

Pour contribuer, fournir une scène synthétique et le résultat attendu. Garder les modèles privés et les noms d’objets sensibles hors des rapports publics. Projet indépendant sous [licence MIT](LICENSE).
