$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
python -m venv venv
if ($LASTEXITCODE -ne 0) { exit 1 }
$py = '.\venv\Scripts\python.exe'
& $py -m pip install -r requirements.txt
if ($LASTEXITCODE -ne 0) { exit 1 }
& $py manage.py migrate
if ($LASTEXITCODE -ne 0) { exit 1 }
& $py manage.py loaddata alunos
if ($LASTEXITCODE -ne 0) { exit 1 }
& $py manage.py test
if ($LASTEXITCODE -ne 0) { exit 1 }
& $py manage.py createsuperuser
if ($LASTEXITCODE -ne 0) { exit 1 }
& $py manage.py runserver
