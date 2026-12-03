questions de reflexion :

1)
=> chmod 644 donne : Le propriétaire peut lire et modifier le fichier.Le groupe peut uniquement lire le fichier.Les autres utilisateurs peuvent également uniquement lire le fichier. ==> pas executable

2)
=> Les guillemets autour de "$UTILISATION" traite la valeur comme un seul element et empêchent le découpage de de cette derniere en plusieurs mots si elle contient des espaces

3)
=> Sans set -Eeuo pipefail le script peut continuer même si une commande échoue ce qui peut provoquer des erreurs ou afficher un résultat incorrect

==>- '-e' : arrête le script si une commande échoue.
-'-u' : détecte l'utilisation d'une variable non définie.
- '-o pipefail' : permet de détecter les erreurs dans les commandes enchaînées avec des pipes ('|').
-'-E' : transmettre le trap ERR aux fonctions 

5)
=> Pour transformer ce script en pipeline CI on pourrait ajouter des tests automatisés, une analyse du code et le déploiement de l'application.

=> Les points de défaillance seraient l'échec du clonage ou de la mise à jour du dépôt, les erreurs dans les tests ou les erreurs de déploiement. 



**REMARQUE CONCERNANT L'EXECUTION DES FICHIERS:**


J'ai essayé de rendre les scripts exécutables avec la commande 'chmod', mais les permissions ne changent pas dans l'affichage de 'ls -l'
mais les trois scripts fonctionnent. Pour les exécuter j'ai utilise la commande 'bash' suivie du nom du script et arguments si y en a :

- 'bash check_disk.sh'
- 'bash backup.sh logs'
- 'bash ci.sh https://github.com/Mell046/tp-bash' 

Cette méthode permet d'exécuter les scripts même s'ils ne sont pas marqués comme exécutables.