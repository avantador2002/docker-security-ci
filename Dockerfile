
# Obraz bazowy Python 3.11
FROM python:3.11-slim

# Aktualizacja pakietow systemowych Debiana
RUN apt-get update && apt-get upgrade -y \
    && rm -rf /var/lib/apt/lists/*

# Aktualizacja narzedzi Pythona i usuniecie znanych podatnosci
RUN python -m pip uninstall -y setuptools \
    && python -m pip install --no-cache-dir --upgrade \
    pip "setuptools>=78.1.1" "wheel>=0.46.2" "jaraco.context>=6.1.0"

# Katalog roboczy
WORKDIR /app

# Kopiowanie zaleznosci
COPY requirements.txt .

# Instalacja bibliotek aplikacji
RUN pip install --no-cache-dir -r requirements.txt

# Kopiowanie kodu aplikacji
COPY app.py .

# Port aplikacji
EXPOSE 5000

# Uzytkownik nieuprzywilejowany
RUN useradd -u 8888 appuser && chown -R appuser /app
USER appuser

# Uruchomienie aplikacji
CMD ["python", "app.py"]
