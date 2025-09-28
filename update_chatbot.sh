#!/bin/bash
echo "🔧 MISE À JOUR CHATBOT - SUPPRESSION RÉPONSE DÉPLOIEMENT"
echo "======================================================="

# Arrêter le service
sudo systemctl stop kidjamo-chatbot

# Backup ancien fichier
sudo cp /opt/kidjamo-chatbot/kidjamo_chatbot_production.py /opt/kidjamo-chatbot/kidjamo_chatbot_production.py.backup

# Télécharger la nouvelle version
cd /opt/kidjamo-chatbot
sudo aws s3 cp s3://kidjamo-chatbot-deployment-temp/kidjamo_chatbot_production_fixed.py kidjamo_chatbot_production.py

# Vérifier les permissions
sudo chown ubuntu:ubuntu kidjamo_chatbot_production.py
sudo chmod +x kidjamo_chatbot_production.py

# Redémarrer le service
sudo systemctl start kidjamo-chatbot
sudo systemctl status kidjamo-chatbot --no-pager

echo "✅ CHATBOT MIS À JOUR - TEST IMMÉDIAT:"
sleep 3
curl -X POST http://localhost/api/v1/chat -H "Content-Type: application/json" -d '{"message":"Bonjour, pouvez-vous me parler de la drépanocytose?","session_id":"test123"}'
