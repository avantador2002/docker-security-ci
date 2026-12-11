# 1. Obraz bazowy: lekki i bezpieczny Python 3.12 oparty na Alpine Linux
FROM python:3.12-alpine

# 2. Aktualizacja pakietow systemowych Alpine
RUN apk update && apk upgrade --no-cache

# 3. Katalog roboczy wewnatrz kontenera
WORKDIR /app

# 4. Kopiowanie pliku zaleznosci do kontenera
COPY requirements.txt .

# 5. Aktualizacja narzedzi bazowych oraz instalacja bibliotek aplikacji
RUN rm -rf /usr/local/lib/python3.12/site-packages/setuptools* && \
    pip install --no-cache-dir --upgrade "pip>=25.0" "setuptools>=78.1.1" "wheel>=0.45.1" && \
    pip install --no-cache-dir -r requirements.txt

# 6. Kopiowanie kodu aplikacji
COPY app.py .

# 7. Informacja o porcie, na ktorym nasluchuje aplikacja
EXPOSE 5000

# 8. Utworzenie uzytkownika nieuprzywilejowanego (skladnia dla Alpine)
RUN adduser -D -u 8888 appuser && chown -R appuser /app
USER appuser

# 9. Komenda uruchamiajaca aplikacje po starcie kontenera
CMD ["python", "app.py"]