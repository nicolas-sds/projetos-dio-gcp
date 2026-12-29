import os

from flask import Flask

app = Flask(__name__)


@app.get("/")
def index():
    return {
        "mensagem": "Deploy no Cloud Run - Desafio DIO",
        "servico": os.getenv("K_SERVICE", "local"),
        "revisao": os.getenv("K_REVISION", "local"),
    }
