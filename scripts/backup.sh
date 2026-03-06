#!/bin/bash
if [ -f "../.env" ]; then
    set -a
    source "../.env"
    set +a
else
    echo "The .env file was not found. Please create a file to continue..."
    exit 1
fi

docker exec $DB_HOST bash -c "pg_dump -U $DB_USER -h 127.0.0.1 $DB_NAME > ./backup/dump_$(date +"%Y_%m_%d_%H_%M_%S").sql"
