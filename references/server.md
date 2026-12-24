# Contrats serveur et persistance

## Définir les responsabilités
Pour chaque action écrire le message minimal, les règles serveur, la mutation unique, le retour au client et la condition de nettoyage. Ne jamais utiliser un identifiant fourni par le client pour décider qui reçoit une récompense. Limiter les messages par joueur et par type avant le travail coûteux. Rejeter types inattendus, chaînes trop longues, nombres non finis, instances hors du conteneur autorisé et distances impossibles. Un identifiant de requête sert à retrouver une opération, jamais à en prouver la validité.

| Action | Intention | État vérifié par le serveur | Invariant |
| --- | --- | --- | --- |
| Acheter | Référence d’article | Catalogue, prix serveur, propriété, solde, proximité | Débit et ajout ensemble |
| Récolter | Référence de parcelle | Propriétaire, maturité, distance, cycle | Une récolte par cycle |
| Frapper | Type et direction | Équipement, fenêtre, portée, visibilité | Une touche par cible et fenêtre prévue |
| Rejoindre | File choisie | Capacité, phase, présence | Une seule file à la fois |

## Exemple de récolte concurrente
1. Garder sur le serveur le couple parcelle et cycle. Tester la requête contre le cycle courant pour rejeter les anciennes interactions.
2. Dans une même section sans attente, revérifier la maturité, réserver le cycle et mettre à jour le profil en mémoire. Aucun appel réseau pendant la réservation. Si plusieurs serveurs peuvent attribuer la même récompense, traiter le cycle et le solde dans la même mise à jour durable du même profil.
3. Répliquer le résultat confirmé. Si l’animation échoue, reconstruire l’interface à partir de l’état du serveur. Éviter un deuxième crédit au retour du joueur.

## Données durables
- Distinguer profil absent et lecture en erreur. Ne jamais sauver un profil de remplacement après une erreur. Versionner le schéma et tester chaque migration sur une copie anonymisée.
- Pour une concurrence sur une clé, utiliser UpdateAsync avec une transformation pure, sans attente ni effet externe. Elle peut être rejouée. Une écriture sur deux clés ne forme pas une transaction. Prévoir une stratégie de session et de réconciliation pour les échanges.
- Espacer les sauvegardes, réunir les changements, gérer les erreurs par pcall et reprises bornées avec délai croissant. Tester départ et fermeture en environnement de développement. Ne jamais utiliser le magasin de production comme environnement de test.
- Pour les produits développeur, centraliser ProcessReceipt côté serveur. Associer PurchaseId à l’octroi durable dans la même opération. Retourner PurchaseGranted seulement après confirmation ou preuve de traitement antérieur. Si le profil est indisponible, retourner NotProcessedYet. Ne pas accorder sur la fermeture d’une fenêtre d’achat.
- Tester requête répétée, deux clics simultanés, réponse perdue après écriture, déconnexion et nouvelle session. Vérifier le solde final et le nombre d’octrois, pas seulement la notification.

[Data stores](https://create.roblox.com/docs/cloud-services/data-stores) · [Produits développeur](https://create.roblox.com/docs/production/monetization/developer-products)
