# 1. Obraz bazowy: lekka wersja Pythona 3.11 oparta na Debianie
FROM python:3.11-slim

# 2. Aktualizacja pakietow systemowych (usuniecie podatnosci CVE w systemie)
RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*

# 3. Katalog roboczy wewnatrz kontenera
WORKDIR /app

# 4. Kopiowanie pliku zaleznosci do kontenera
COPY requirements.txt .

# 5. Aktualizacja narzedzi bazowych oraz instalacja bibliotek aplikacji
RUN pip install --no-cache-dir --upgrade pip setuptools wheel && \
    pip install --no-cache-dir -r requirements.txt

# 6. Kopiowanie kodu aplikacji
COPY app.py .

# 7. Informacja o porcie, na ktorym nasluchuje aplikacja
EXPOSE 5000

# 8. Utworzenie uzytkownika nieuprzywilejowanego (wazna praktyka bezpieczenstwa)
RUN useradd -u 8888 appuser && chown -R appuser /app
USER appuser

# 9. Komenda uruchamiajaca aplikacje po starcie kontenera
CMD ["python", "app.py"]