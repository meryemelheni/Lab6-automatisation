#!/bin/bash
# === TP Linux : Sauvegarde d’un dossier en archive ZIP ===

# 1. Création d’une archive ZIP du dossier /etc
zip -r /tmp/backup.zip /etc

# 2. Vérifier disponibilité d’un site web
if curl -s --head https://example.com | grep "200 OK" > /dev/null; then
    echo "✅ Le site est accessible."
else
    echo "❌ Le site est injoignable."
fi

# 3. Surveiller l’espace disque
DISK=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
if [ "$DISK" -ge 90 ]; then
    echo "⚠️  Alerte : Espace disque inférieur à 10% !"
fi

# 4. Redémarrer un service
sudo systemctl restart nginx
echo "🔁 Service nginx redémarré."

# 5. Lister les utilisateurs connectés
echo "👥 Utilisateurs connectés :"
who

# 6. Envoyer un mail d’alerte (optionnel – nécessite mailutils)
# echo "Alerte disque plein" | mail -s "Alerte Système" ton.email@exemple.com

# 7. Afficher les 5 plus gros fichiers du dossier courant
echo "📂 Les 5 plus gros fichiers :"
du -ah . | sort -rh | head -n 5

# 8. Planifier une tâche dans crontab :
# (à faire une seule fois manuellement)
# echo "0 2 * * * /home/$USER/tp_linux/backup.sh" | crontab -

# 9. Compter le nombre de processus pour un utilisateur
read -p "Entrez un nom d'utilisateur : " USERNAME
COUNT=$(ps -u "$USERNAME" | wc -l)
echo "🔢 Nombre de processus pour $USERNAME : $COUNT"
