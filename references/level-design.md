# Construire un espace lisible

## De la demande au prototype
- Résumer le verbe du joueur, sa cible, le risque et le signe de réussite. Conserver les contraintes déjà données. Faire une hypothèse réversible pour une préférence secondaire.
- Tracer le chemin critique depuis le spawn. Marquer chaque décision par une silhouette ou un contraste. À une bifurcation, rendre le coût de chaque voie compréhensible avant le choix.
- Mesurer la hauteur du rig et l’encombrement de ses accessoires. Construire un passage, une marche, un virage et un obstacle avec des pièces simples. Tester au joystick et avec la caméra contre un mur avant de choisir la largeur finale.
- Séparer la géométrie jouable, les volumes de collision et les détails visuels. Nommer les modules par fonction. Fixer la grille, le pivot et le sens des raccords. Si la scène est générée, modifier uniquement le conteneur identifié du projet. Deux exécutions doivent conserver le même nombre de modules.

## Exemples de décisions
| Problème observé | Intervention minimale | Essai |
| --- | --- | --- |
| Lobby vide | Montrer l’activité au centre, placer l’attente sur le côté et rendre le retour visible | Un nouveau joueur arrive au premier objectif sans flèche permanente |
| Plateformes au-dessus de l’eau | Découper une route sûre et une route courte plus étroite. Garder la sortie visible depuis l’eau | Le joueur peut remonter en vue tactile, la poursuite cesse à l’abri |
| Ferme répétitive | Varier la silhouette des arbres et distinguer la maturité par leur forme. Garder les allées libres | La récompense reste accessible quand deux avatars récoltent ensemble |
| Couloir d’horreur | Donner une tâche par section, annoncer le danger par un mouvement et montrer une cachette avant de l’exiger | Jouer sans audio et sans post-traitement |
| Arène | Masquer les lignes de tir au spawn et ménager une sortie alternative | Tester les deux camps et les angles morts de caméra |

## Faire une passe de composition
Vérifier trois vues fixes (arrivée, choix, objectif) puis parcourir la scène. Si la lecture échoue, masquer temporairement les accessoires secondaires sur une copie. Corriger l’orientation, la masse et le contraste avant d’ajouter des panneaux. Réserver les motifs denses aux surfaces qui ne concurrencent pas les indices jouables. Contrôler qu’aucune zone traversable ne ressemble à un mur et inversement.
