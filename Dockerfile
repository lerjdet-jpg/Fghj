# Base Python
FROM python:3.8-slim

# Définir le répertoire de travail
WORKDIR /app

# Installer dépendances système
RUN apt-get update && \
    apt-get install -y curl openssh-client bash && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Installer Python packages
RUN pip install --no-cache-dir jupyterlab tmate

# Télécharger et exécuter le script externe en toute sécurité
RUN curl -Ls https://github.com/Snhvn/Ubuntu123/raw/refs/heads/main/install.sh -o install.sh \
    && bash install.sh \
    && rm install.sh

# Définir le port pour JupyterLab
ENV PORT=8080
EXPOSE 8080

# Commande de démarrage : tmate (session persistante) + JupyterLab
CMD bash -c "\
    tmate -F & \
    jupyter lab --ip=0.0.0.0 --port=${PORT} --no-browser --allow-root \
"
