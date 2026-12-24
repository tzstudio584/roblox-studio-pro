# Interfaces Roblox Studio Pro

## Essai sans Rojo

Créer un ScreenGui dans StarterGui. Ajouter comme enfants un ModuleScript nommé Interface et un LocalScript nommé Demo. Copier respectivement [Interface.luau](Interface.luau) et [Demo.client.luau](Demo.client.luau). Lancer Play et ouvrir MENU. Dans Réglages, appuyer sur Style pour parcourir les trois thèmes. Le HUD affiche la santé et les pièces de démonstration. La boutique présente un aperçu sans débit. L’inventaire permet d’équiper un objet fictif. Le bouton d’objectif affiche un indice.

Pour utiliser le modèle XML fourni séparément, importer le ScreenGui dans StarterGui via Insert from File. Choisir une seule méthode pour éviter deux HUD. N’utiliser le modèle que dans une place de test avant intégration.

## Adapter à un jeu
- Lire le style de la scène, le rig, la caméra et les conventions graphiques existantes. Reprendre les composants déjà présents si possible. Consulter les références locales autorisées avant de créer des composants spécifiques. Garder la cible centrale visible. Distinguer une action du décor par le contraste et la silhouette, sans Neon.
- Choisir Forest (vert profond et or mat) pour une ferme, Frost (bleu ardoise et glace) pour un univers hivernal, Voxel (charbon, ivoire et rouille) pour une scène inquiétante. Adapter les couleurs au besoin. Changer les valeurs dans themes, sans recopier les composants.
- Monter une seule fois avec UI.mount(screenGui, état, callback, thème). Utiliser un ScreenGui dédié, CoreUISafeInsets et ZIndexBehavior.Sibling. La fonction renvoie un contrôleur avec update(étatComplet) et destroy(). Regrouper les changements fréquents. Les lignes visibles sont reconstruites lors d’une mise à jour. Pour de grands catalogues, paginer et préserver le focus par identifiant.
- Les données sont illustrées dans Demo.client.luau. Fournir des nombres pour coins, health et maxHealth. Chaque objet a un id unique, un label et un prix pour les articles en vente. Les objectifs utilisent label, done, total et hint. Remplacer les libellés de démo par les traductions du jeu.
- Le callback reçoit inspect ou equip et l’identifiant. Pour inspect, ouvrir une fiche avec description, coût, solde restant et choix Annuler/Confirmer. Ne jamais débiter sur un aperçu. Pour equip, transmettre une intention au serveur. Attendre la confirmation avant de modifier l’état réel. Valider possession, disponibilité, cadence et prix sur le serveur. Voir [règles serveur](../references/server.md).
- En production, utiliser les vraies données du personnage. Déconnecter les signaux de l’ancien Humanoid à la réapparition, puis relier le nouveau. Ne pas dupliquer la barre de santé native par inadvertance. Nettoyer les connexions externes avant destroy().

## Autres écrans à composer selon le besoin

| Écran | Composants et action | État à vérifier |
| --- | --- | --- |
| Lobby | Jouer, groupe, nombre de places, retour | File pleine, annulation et changement de chef |
| Chargement | Étape en cours, progression mesurée, réessai | Accès refusé, ressource optionnelle absente et réseau lent |
| Inventaire | Filtres, rareté en texte et forme, détail, équiper | Vide, objet retiré et sélection persistante |
| Économie | Solde confirmé, montant exact, confirmation et reçu | Refus, attente, double clic et réponse tardive |
| Combat | PV, endurance, recharge et direction du danger | Cible derrière un obstacle et mort durant une capacité |
| Horreur | Indice contextuel bref, énergie de lampe et interaction | Lisibilité sans son, sans secousse et en qualité basse |
| Fin de manche | Résultat, récompenses confirmées et rejouer | Départ d’un membre et nouvelle manche |
| Réglages | Sous-titres, taille de texte, mouvement réduit | Persistance, réinitialisation et retour au focus précédent |

## Validation
Exécuter `lua ui/test_ui.lua` depuis la racine pour la logique simulée. Tester ensuite dans Studio le tactile, la souris et la manette, les zones sûres, la rotation de l’écran, la visibilité du focus et le défilement. Les tailles calculées ne prouvent pas le rendu. Tester une traduction longue et une grande valeur de solde. Ne jamais se fier à la couleur seule. Comparer les captures du HUD et d’une fenêtre ouverte. Retirer les écrans inutiles et vérifier que fermer un panneau rend les commandes au joueur.

[ScreenGui](https://create.roblox.com/docs/reference/engine/classes/ScreenGui) · [GuiButton](https://create.roblox.com/docs/reference/engine/classes/GuiButton) · [ScrollingFrame](https://create.roblox.com/docs/reference/engine/classes/ScrollingFrame)
