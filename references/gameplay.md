# Gameplay, combat et validation

## Construire une boucle
Écrire en une phrase ce que le joueur fait, le retour immédiat et le prochain objectif. Au spawn, montrer le premier but et permettre d’agir sans lire un long tutoriel. Conserver la mécanique demandée. Par exemple, pour une poursuite déclenchée par l’eau, tester le passage sec, la chute, la détection serveur, la poursuite, le retour à l’abri et la réapparition. Ne pas ajouter de combat à un jeu de fuite sans demande.

## Combat si pertinent
- Définir les phases préparation, impact, récupération, interruption et retour au repos. Regrouper durée, portée, angle, coût, dégâts et délai dans une configuration serveur par attaque. Aligner l’impact visible sur le contact réel. Donner un signal esquivable avant une attaque forte.
- Le client déclenche l’animation et envoie une intention. Le serveur valide type, valeurs finies, état, équipement, ressource, cadence, équipe, portée et ligne de vue. Déduire l’origine depuis l’état serveur validé. Ne jamais accepter les dégâts ou une liste de victimes fournie par le client.
- Pour la mêlée, filtrer la requête spatiale, exclure l’attaquant, regrouper par cible et compter une touche par cible et par fenêtre prévue. Utiliser un rayon entre origine et cible pour vérifier les obstacles. Pour les projectiles rapides, balayer le segment entre deux positions. Nettoyer les états à la mort, au changement d’arme et au départ.
- Garder les marqueurs d’animation pour les effets synchronisés. Une notification locale ne doit pas décider du dégât. Limiter les particules, éviter les flashs et proposer un retour lisible sur écran tactile.
- Essais à deux clients avec latence simulée si disponible. Vérifier coups simultanés, cible hors portée, mur, attaque répétée, mort pendant l’attaque, allié et reconnexion. Comparer les points de vie vus par les deux joueurs.

## Luau, UI et performances
- Suivre l’arborescence existante. Pour un nouveau projet, logique autoritaire dans ServerScriptService, modèles privés dans ServerStorage, modules publics et RemoteEvents dans ReplicatedStorage, interfaces dans StarterGui et entrées dans StarterPlayerScripts. Préférer Luau typé pour les nouveaux modules. Éviter les scripts dupliqués par objet.
- Borner la fréquence et la taille des messages. Rendre les récompenses idempotentes. En cas d’échec de lecture d’une sauvegarde, bloquer l’écriture des valeurs par défaut. Tester avec des données de développement isolées.
- Afficher une action principale, un état et un retour clair. Adapter ancrages, contraintes et zones sûres à la caméra et aux commandes tactiles. Vérifier formats étroits et larges, texte français long, manette et souris. Un bouton doit avoir des états disponible, pressé et indisponible.
- Mesurer sur le même trajet avant et après modification. Distinguer appareil réel et émulation. Observer pics de durée de trame, mémoire, scripts, physique et chargements. Éviter les recherches globales par image, déconnecter les événements et détruire les effets terminés. Vérifier le chargement partiel des objets avec StreamingEnabled.
- Diagnostiquer les assets absents à partir des erreurs concrètes et de l’instance concernée. Distinguer chemin local, ID temporaire, accès refusé, modération et chargement tardif. Ne pas masquer les erreurs par une attente illimitée.

[Validation client-serveur](https://create.roblox.com/docs/scripting/security/client-server-boundary)
