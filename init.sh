#!/bin/bash
if [ -f "$(dirname "$0")/.env" ]; then
    set -a
    source "$(dirname "$0")/.env"
    set +a
else
    echo "The .env file was not found. Please create a file to continue..."
    exit 1
fi

docker exec -i $DB_HOST sh -c "psql --username $DB_USER --dbname $DB_NAME -f /init/insert_edu_institutions.sql"
docker exec -i $DB_HOST sh -c "psql --username $DB_USER --dbname $DB_NAME -f /init/insert_locations.sql"
docker exec -i $DB_HOST sh -c "psql --username $DB_USER --dbname $DB_NAME -f /init/insert_catalogs.sql"
