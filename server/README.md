# Backend

![Python](https://img.shields.io/badge/python-3.13-3776AB?style=flat&logo=python&logoColor=white)
![Poetry](https://img.shields.io/badge/poetry-2.1.1%2B-blueviolet?logo=python&logoColor=white)

### Local Development (Without Docker)

1. Navigate to this directory:

```bash
cd server
```

2. Install dependencies:

```bash
poetry install
```

3. Set up environment variables (inside server folder):

```bash
cp .env.example .env
```

**Warning! This is an example file! Using the default data is not recommended!**

4. Launch PostgreSQL

5. Run database migrations:

```bash
alembic upgrade head
```

6. Start the server:

```bash
uvicorn src.main:app --reload
```

## Schemacrawler

1. Connecting the container to the network

```bash
docker run -v $(pwd):/home/schcrwlr/share --name schemacrawler --rm -i -t --entrypoint=/bin/bash schemacrawler/schemacrawler
docker network connect ... schemacrawler
```

2. Activating the container shell

```bash
schemacrawler --shell
```

3. Connecting to the database and building a diagram

```bash
connect --server=postgresql --host=<DB_HOST> --user=<DB_USER> --password=<DB_PASS> --database=<DB_NAME>
load --info-level=maximum
execute --command list
execute --command=schema --output-format=png --output-file=graph.png
```