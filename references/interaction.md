# Animation, interface et effets

## R6 et animation
1. Inspecter le rig, les articulations et le point de prise. Garder les parties natives et les Motor6D existants. Ajuster l’accessoire au sommet, à l’épaule ou à la main via les Attachments appropriés. Vérifier la pose de repos, le saut et la course avant le rendu final.
2. Bloquer les poses clés en silhouette. Placer l’appui avant le transfert du poids, distinguer anticipation, contact et récupération. Sur une boucle, vérifier la couture et le glissement des pieds en avançant dans le jeu.
3. Vérifier l’Animator et ses conditions de réplication, le propriétaire de l’animation et les priorités. Nettoyer les pistes et les connexions aux marqueurs après interruption, changement de personnage ou mort. Ne pas reconnecter un événement à chaque image.
4. Pour un coup de marteau, prévoir une rotation du torse en préparation, accélération vers le sol, arrêt au contact, rebond court et retour contrôlé. Au marqueur visuel Impact, orienter les débris selon la normale de la surface. Le serveur décide des touches. Annuler les effets restants si le coup est interrompu.

## Effets lisibles sans néon
- Définir l’information à communiquer, puis le plus petit effet capable de le faire. Pour une zone dangereuse, utiliser une bordure mate contrastée et une animation de contraction. Conserver un indice de forme pour les joueurs qui distinguent mal les couleurs.
- Séparer anticipation, impact et résidu. Une poussière courte et des fragments orientés rendent la direction plus claire qu’une explosion sphérique. Conserver la cible visible au centre. Réserver les effets coûteux à la proximité et les réduire à distance.
- Réutiliser les objets fréquents si les mesures le justifient. Réinitialiser chaque état réutilisé. Prévoir une option de mouvement réduit, couper les secousses répétées et vérifier que le gameplay fonctionne sans VFX.

## Interface pilotée par états
| État | Affichage | Interaction |
| --- | --- | --- |
| Disponible | Verbe et coût explicites | Une seule intention sur Activated |
| En attente | Progression discrète, valeur inchangée | Bloquer le double envoi |
| Accepté | Valeur confirmée et retour bref | Restaurer le focus |
| Refusé | Cause et action utile | Réactiver quand la règle le permet |
| Réponse perdue | Afficher la synchronisation | Relire l’état avant de répéter une transaction |

Conserver les conventions graphiques du projet. Utiliser une grille et une famille de caractères lisible, une hiérarchie basée sur la fonction, des contraintes de taille et les zones sûres. Tester un libellé deux fois plus long, un petit écran, un écran large et une manette. Vérifier la navigation au focus et le retour depuis chaque fenêtre. Ne jamais couvrir le joystick, le saut ou la cible. Mesurer AbsoluteSize après mise en page. Le contrôle statique de la taille ne connaît pas les contraintes finales.
