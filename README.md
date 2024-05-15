# Boilerplate

### install dependencies
```
pip3 install pipenv
pipenv shell
pipenv install
```

### Set environment variables
use .env or export.

### Run
```
cd src
python3 -m boilerplate
```
## Test

We are using `tox` to execute the test suite.

Install requirements

- `pipenv install --dev`

Set environment variables

- `export GOOGLE_APPLICATION_CREDENTIALS=/path/to/GCP/SA/sa.json`

Execute tests

- `tox`
