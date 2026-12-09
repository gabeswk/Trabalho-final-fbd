"""Configuração central da conexão PostgreSQL."""
import os
from pathlib import Path

from dotenv import load_dotenv
from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL

pasta_python = Path(__file__).resolve().parent
# Aceita a configuração da raiz e, quando presente, a configuração local da pasta.
load_dotenv(pasta_python.parent / ".env")
load_dotenv(pasta_python / ".env", override=True)

host = os.getenv("DB_HOST", "localhost")
port = int(os.getenv("DB_PORT", "5432"))
database = os.getenv("DB_NAME", "oportunidades_inclusao")
user = os.getenv("DB_USER", "postgres")
password = os.getenv("DB_PASSWORD") or os.getenv("DB_PASS", "")

if not password:
    raise RuntimeError(
        "Defina DB_PASSWORD (ou DB_PASS) no arquivo .env da raiz ou de python/."
    )

DATABASE_URL = URL.create(
    "postgresql+psycopg2",
    username=user,
    password=password,
    host=host,
    port=port,
    database=database,
)
engine = create_engine(DATABASE_URL, pool_pre_ping=True)


def testar_conexao():
    """Confirma a conexão e imprime a versão do PostgreSQL."""
    try:
        with engine.connect() as conexao:
            versao = conexao.execute(text("SELECT version()")).scalar_one()
        print("Conexão realizada com sucesso!")
        print(versao)
        return True
    except Exception as erro:
        print(f"Erro ao conectar ao banco: {erro}")
        return False


if __name__ == "__main__":
    testar_conexao()
