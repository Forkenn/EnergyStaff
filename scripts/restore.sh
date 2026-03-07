#!/bin/bash
if [ -f "../.env" ]; then
    set -a
    source "../.env"
    set +a
else
    echo "The .env file was not found. Please create a file to continue..."
    exit 1
fi

last_dump=$(ls -1 ../backup/dump_*.sql 2>/dev/null | sort -r | head -n1)

docker exec -i $DB_HOST sh -c "psql --username $DB_USER --dbname $DB_NAME -c \"DROP SCHEMA public CASCADE; CREATE SCHEMA public;\""
docker exec -i $DB_HOST sh -c "psql --username $DB_USER --dbname $DB_NAME  -f /backup/$last_dump"
echo "Restored dump $last_dump"
