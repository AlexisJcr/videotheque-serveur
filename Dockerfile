# Python 3
FROM python:3.10-slim

# Répertoire de travail de l'application
WORKDIR /app

# Installation de Flask
RUN pip install --no-cache-dir Flask requests

# Configuration des variables d'environnement pour Flask
ENV FLASK_APP=app.py
ENV FLASK_DEBUG=1
ENV FLASK_RUN_HOST=0.0.0.0

# Port par défaut exposé par le conteneur
EXPOSE 5000

# Commande par défaut pour démarrer le serveur Flask
CMD ["flask", "run"]
