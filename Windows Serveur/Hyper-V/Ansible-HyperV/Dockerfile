FROM python:3.11-slim

LABEL maintainer="G2-KAHN — TP Evaluation AYNE"
LABEL description="Streamlit + Ansible manager pour Hyper-V"

# Dépendances système
RUN apt-get update && apt-get install -y --no-install-recommends \
    openssh-client \
    curl \
    git \
    krb5-user \
    libkrb5-dev \
    gcc \
    python3-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Dépendances Python
COPY streamlit/requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copie du code Streamlit
COPY streamlit/ /app/streamlit/

# Configuration Streamlit
COPY streamlit/.streamlit/config.toml /app/.streamlit/config.toml

# Dossier de logs
RUN mkdir -p /app/logs

EXPOSE 8501

CMD ["streamlit", "run", "streamlit/app.py", \
     "--server.port=8501", \
     "--server.address=0.0.0.0", \
     "--server.headless=true"]
