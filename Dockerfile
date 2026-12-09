# ==========================================
# ÉTAPE 1 : CONSTRUCTION DES DÉPENDANCES
# ==========================================

FROM python:3.12-slim AS builder

WORKDIR /build

# Copie du fichier des dépendances
COPY requirements.txt .

# Installation des dépendances dans un répertoire dédié
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt


# ==========================================
# ÉTAPE 2 : IMAGE FINALE
# ==========================================

FROM python:3.12-slim AS runtime

# Variables d'environnement Python
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Création d'un utilisateur non privilégié
RUN groupadd --system --gid 10001 app \
    && useradd --system --uid 10001 --gid app \
       --no-create-home app

# Récupération des dépendances installées dans le builder
COPY --from=builder /install /usr/local

# Copie du code de l'application
COPY --chown=10001:10001 . .

# Passage à un utilisateur non root
USER 10001:10001

# Port utilisé par l'application
EXPOSE 5000

# Démarrage de l'application
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]