FROM python:3.11.8-slim

# Create a new working directory
WORKDIR /webapp

# Je copy mon code dans l'image
COPY requirements.txt requirements.txt
# J'installe les dépendences python 
RUN pip install -r requirements.txt

COPY app.py app.py

CMD streamlit run --server.port ${PORT} app.py
