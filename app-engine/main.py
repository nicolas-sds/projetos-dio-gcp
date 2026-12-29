import os

from flask import Flask

app = Flask(__name__)


@app.get("/")
def index():
    return {
        "mensagem": "Deploy no App Engine - Desafio DIO",
        "versao": os.getenv("GAE_VERSION", "local"),
        "instancia": os.getenv("GAE_INSTANCE", "local"),
    }


if __name__ == "__main__":
    app.run(port=8080, debug=True)
