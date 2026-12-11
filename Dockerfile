# 1. Obraz bazowy: lekka wersja Pythona 3.11 oparta na Debianie
FROM python:3.11-slim

# 2. Katalog roboczy wewnatrz kontenera
WORKDIR /app

# 3. Kopiowanie pliku zaleznosci do kontenera
COPY requirements.txt .

# 4. Instalacja bibliotek z wylaczeniem buforowania (zmniejsza rozmiar obrazu)
RUN pip install --no-cache-dir -r requirements.txt

# 5. Kopiowanie kodu aplikacji
COPY app.py .

# 6. Informacja o porcie, na ktorym nasluchuje aplikacja
EXPOSE 5000

# 7. Utworzenie uzytkownika nieuprzywilejowanego (wazna praktyka bezpieczenstwa)
RUN useradd -u 8888 appuser && chown -R appuser /app
USER appuser

# 8. Komenda uruchamiajaca aplikacje po starcie kontenera
CMD ["python", "app.py"]