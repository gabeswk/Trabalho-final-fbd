# Oportunidades e Inclusão Social

Aplicação acadêmica para cadastrar usuários, organizar oportunidades de emprego, estágio e cursos gratuitos, consultar oportunidades por categoria e administrar inscrições.

## Requisitos

- Python 3.11 ou superior
- PostgreSQL local ou Docker Desktop com Docker Compose

## Preparar o ambiente

No PowerShell, a partir da raiz do projeto:

```powershell
cd python
py -3.11 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
```

Configure `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER` e `DB_PASS` em um arquivo `.env` na raiz ou em `python/.env`. Se ainda não houver configuração local, copie o modelo:

```powershell
Copy-Item .env-example .env
```

Se o PostgreSQL já estiver rodando, confira a conexão com `python conexao.py`. Caso use Docker, inicie-o com `docker compose up -d` dentro da pasta `python`.

## Iniciar a apresentação

Na raiz do projeto, dê dois cliques em `Abrir_Projeto.bat`. Ele abre os quatro notebooks no navegador. O ambiente virtual deve estar configurado e o PostgreSQL ligado.

Também é possível iniciar manualmente na pasta `python`:

```powershell
panel serve CRUD-usuarios.ipynb CRUD-categorias.ipynb CRUD-oportunidades.ipynb CRUD-inscricoes.ipynb --show
```

Os notebooks contêm as operações de consulta e manutenção de usuários, categorias, oportunidades e inscrições. Os IDs principais são gerados pelo banco; para criar registros relacionados, selecione estudantes, oportunidades, organizações e categorias disponíveis.

## Banco de dados

`python/init.sql` cria as tabelas `usuarios`, `categorias`, `oportunidades` e `inscricoes`, com chaves e validações, e insere categorias iniciais. O Docker executa o arquivo na primeira inicialização de um volume novo.

Depois que `init.sql` criar as tabelas, execute `python/povoar_banco.sql` no banco `oportunidades_inclusao` para carregar os dados fictícios da demonstração. O script recria 10 categorias, 20 usuários, 20 oportunidades e 25 inscrições. **Atenção:** ele apaga os registros atuais dessas quatro tabelas antes de inserir os dados de exemplo.
## Vídeo de demonstração

https://youtu.be/3APqZxEdR7w
