# Vérifier sans confondre simulation et jeu réel

## Vérifications reproductibles depuis la racine
| Outil | Commande | Preuve |
| --- | --- | --- |
| Lua 5.3 ou 5.4 | `lua scripts/test_studio.lua` | Six catégories détectées une fois, cas propre sans alerte |
| Blender | `blender -b --factory-startup --disable-autoexec --python-exit-code 1 --python scripts/test_blender.py` | Cas synthétiques sur le cube par défaut, sans écriture de scène |
| Blender sur une copie de confiance | `blender -b --disable-autoexec scene.blend --python-exit-code 1 --python scripts/audit_blender.py` | Ligne JSON RBX_AUDIT, aucun fichier modifié |
| Roblox Studio | Lire scripts/audit_studio.luau, le coller dans la barre de commande en édition, consulter Output | Exemples limités à cinq par catégorie, puis totaux |

Le test Lua utilise des objets simulés. Il ne valide ni les API du moteur ni le comportement multijoueur. Le script Studio inspecte Workspace, Lighting, ReplicatedStorage, ServerStorage et StarterGui déjà présents. Les compteurs incluent les modèles stockés. Ils ne mesurent pas la charge du rendu. Conserver les noms d’objets en local.

## Interpréter le rapport
- NEON : vérifier si le matériau est intentionnel. Sinon remplacer selon l’usage et contrôler le contraste. BLOOM : comparer avec l’effet désactivé sur une copie.
- COINCIDENT_BLOCK : deux blocs ancrés visibles de même taille et transformation arrondie dans Workspace. Examiner les deux chemins. L’outil ignore les faces partiellement superposées, pièces déplacées et MeshParts. Ne rien supprimer sans vérifier les scripts et collisions.
- INVISIBLE_COLLIDER : confirmer qu’il s’agit d’une limite voulue. SHADOW_LIGHT : mesurer le coût réel avant suppression. SMALL_BUTTON_CANDIDATE : seuil indicatif de 40 pixels sur les dimensions fixes, à valider après mise en page.
- Blender : une UV hors du carré unité peut être un pavage volontaire. Une UV aplatie ne convient pas à une texture de détail. Corriger l’objet source et revérifier après export. Inspecter l’échelle avant toute application sur une armature.

## Essai manuel de référence dans Studio
Sur un projet de test vierge, créer deux Parts de type Block ancrées au même CFrame et de même taille. Appliquer Neon à une seule. Attendre une occurrence de COINCIDENT_BLOCK et une de NEON en plus des valeurs initiales. Déplacer une Part et choisir Wood à la place du Neon. Refaire le contrôle. Comparer à l’état initial et vérifier que l’audit n’a créé aucune instance.

## Matrice de sortie
1. En mode édition, vérifier arborescence, erreurs de référence, doublons, colliders et chemins d’assets.
2. Jouer avec un client. Tester démarrage à froid, objectif, perte, réapparition et sortie. Observer séparément le serveur et le client.
3. Lancer un serveur et deux clients. Tester une action simultanée, un joueur tardif et le départ du propriétaire d’un objet. Vérifier le résultat final chez les deux joueurs.
4. Utiliser l’émulateur pour écrans, entrées et caméra. Sur appareil réel, rejouer un trajet identique avant et après correction. Séparer chargement et régime stable. Comparer les temps de trame médians et au 95e percentile, la mémoire et la latence. Pour un objectif de 60 images/s, le budget théorique est de 16,7 ms par trame. À 30 images/s il est de 33,3 ms. Indiquer modèle et qualité graphique.
5. Avec MicroProfiler, isoler la zone lente. Faire varier un facteur à la fois (ombres, transparences, fréquence des tâches, collisions). Rejouer le même trajet et rechercher les régressions.
6. Sur un environnement de test autorisé, vérifier les permissions d’assets publiés avec un autre client. Garder les sauvegardes et les achats de production isolés.

Pour chaque essai noter environnement, action, résultat attendu, observation et verdict (réussi, échoué, non exécuté). Un essai non exécuté reste visible dans la livraison.

[Modes de test](https://create.roblox.com/docs/studio/testing-modes) · [MicroProfiler](https://create.roblox.com/docs/performance-optimization/microprofiler)
