@echo off
setlocal
cd /d "%~dp0python"

set "NOTEBOOKS=CRUD-usuarios.ipynb CRUD-categorias.ipynb CRUD-oportunidades.ipynb CRUD-inscricoes.ipynb"

if exist ".venv\Scripts\panel.exe" (
    ".venv\Scripts\panel.exe" serve %NOTEBOOKS% --show
) else (
    py -3.11 -m panel serve %NOTEBOOKS% --show
)

if errorlevel 1 (
    echo.
    echo Nao foi possivel iniciar. Confira o ambiente Python e o PostgreSQL.
    pause
)

endlocal
