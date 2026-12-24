# Direction artistique, surfaces et export

## Lire la scène
Depuis la caméra de jeu, identifier sujet, chemin praticable, danger et fond. Donner au sujet le contraste principal. Garder libres les lignes de vue et l’espace de passage R6. Varier les silhouettes à grande échelle avant d’ajouter des détails. Donner une fonction aux points d’intérêt (abri, ressource, interaction, indice). Examiner une vue réduite et une vue en niveaux de gris.

## Choisir les textures sans demander à chaque objet
Sélectionner un matériau dominant, un secondaire et un accent fonctionnel pour chaque famille. Adapter au style en place. Conserver une échelle de motif cohérente entre modules, respecter le sens des fibres et éviter les coutures dans les zones visibles.

| Situation | Choix de départ | Contrôle |
| --- | --- | --- |
| Tycoon cubique | Sol vert à studs, plastique satiné, bois peint | Garder les studs sur les grandes surfaces, économiser les petits détails loin de la caméra |
| Horreur | Métal peint usé aux poignées, sol mat, humidité localisée | Distinguer la silhouette du danger même en qualité basse |
| Hiver | Neige mate, bois sombre, métal brossé | Garder une réserve dans les blancs et différencier le chemin de la glace |
| Combat | Sol discret, bords contrastés, accessoires lisibles | La zone d’impact reste identifiable sans couleur seule |

Préférer les matériaux intégrés quand ils suffisent. Pour une famille répétée, évaluer une variante de matériau partagée. Pour une pièce unique dépliée, choisir SurfaceAppearance sur MeshPart quand le relief le justifie. Préparer couleur sans ombre cuite, rugosité, métal et normales tangentes selon le besoin. Couleur en sRGB, données en Non-Color dans Blender. Vérifier le sens du relief après import. Cuire les nœuds procéduraux utiles. Réutiliser les cartes, réduire les tailles des surfaces secondaires et contrôler le rendu à distance. Utiliser des textures originales ou autorisées. Aucun identifiant inventé ni chemin local dans le jeu livré.

## Z-fighting
1. Reproduire le scintillement de face, en angle rasant et en reculant. Isoler les objets en cause sur une copie. Distinguer deux faces en concurrence du bruit d’une ombre, d’un motif trop fin ou du tri des transparences.
2. Supprimer la face cachée ou le doublon. Découper un panneau dans son support ou intégrer une ligne dans la texture. Pour une plaque réellement en relief, modéliser son épaisseur et déplacer la face visible le long de la normale. Éviter les décalages arbitraires appliqués à toute la scène.
3. Vérifier les jonctions entre modules, sols superposés, panneaux, vitres et modèles générés deux fois au redémarrage. Tester près, loin, avec caméra mobile et plusieurs niveaux graphiques.

## Lighting sans néon
Établir d’abord la direction du soleil, l’ambiance et l’exposition dans Lighting. Placer les sources locales uniquement près d’une source plausible. Utiliser SpotLight pour un cône, SurfaceLight pour une surface et PointLight pour une ampoule. Limiter la portée, le chevauchement et les ombres des petites sources. Régler ensuite Atmosphere et la correction colorimétrique. Laisser Bloom désactivé par défaut. Rendre un objet précieux lisible par sa matière, son mouvement et son contraste. Tester sans post-traitement. Éviter de remplacer globalement les réglages d’un jeu existant pour corriger une seule pièce.

## Blender vers Studio
- Faire le blocage aux dimensions du jeu avec un gabarit R6. Tester une pièce étalon avant d’exporter le lot. Garder les primitives simples dans Studio si cela facilite les collisions ou l’édition.
- Séparer ce qui pivote ou s’anime. Placer les origines sur charnières, axes ou points de prise. Sur une copie d’export, contrôler les transformations sans casser armatures ou animations. Vérifier normales, faces internes, sommets isolés, biseaux, ombrage, densité UV et silhouettes.
- Exécuter depuis la racine du skill, uniquement sur une scène de confiance, avec Blender disponible
  `blender --background --disable-autoexec modele.blend --python-exit-code 1 --python scripts/audit_blender.py`
  Lire la ligne RBX_AUDIT. Le contrôle observe les maillages visibles dans le calque actif à l’image courante, après modificateurs. Les doublons sont des candidats par sommets arrondis en coordonnées monde. Il ignore les recouvrements partiels, les instances non réalisées et le matériau réellement attribué dans Studio. Le nom Neon est un indice. Une UV absente peut convenir à une pièce unie. Examiner aussi les triangles UV aplatis, le dépassement de tuile et les échelles nulles ou inversées.
- Exporter uniquement la sélection utile en FBX ou glTF selon les options d’import disponibles. Exclure caméras, lumières et gabarit. Importer une copie dans Studio, contrôler dimensions, avant, pivot, couleurs et collisions simples séparées du décor visuel. Contrôler les accessoires sur le R6 en course, saut et rotation.
- Comparer au modèle de référence sous deux angles et depuis la caméra du joueur. Vérifier les autorisations des assets dans un client distinct. Consulter les spécifications courantes avant de fixer un budget.

[Modèles](https://create.roblox.com/docs/art/modeling/specifications) · [PBR](https://create.roblox.com/docs/art/modeling/surface-appearance) · [Éclairage](https://create.roblox.com/docs/environment/lighting)
