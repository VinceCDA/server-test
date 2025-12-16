#!/bin/bash
set -euo pipefail
if [ "$#" -ne 1 ]; then
echo "Usage: $0 <fichier_sql>"
exit 1
fi
SQL_FILE="$1"
if [ ! -f "$SQL_FILE" ]; then
echo "Fichier SQL introuvable : $SQL_FILE"
exit 1
fi
if [ -f .env ]; then
set -a
source .env
set +a
else
echo ".env introuvable"
exit 1
fi
MYSQL_CONTAINER="$(docker compose ps -q database)"
#SQL_FILE="sql/repository/00_req.sql"
#docker exec -i \
#-e MYSQL_PWD="${MYSQL_PASSWORD}" \
#"${MYSQL_CONTAINER}" \
#mysql -t -u"${MYSQL_USER}" "${MYSQL_DATABASE}" \
#< "${SQL_FILE}"
#MYSQL_CONTAINER = "entreprise"
#MYSQL_DATABASE = "app_entreprise"
#MYSQL_USER = "app_vince"
#MYSQL_PASSWORD = "password"
#SQL_FILE = "/sql/repositoty/00_req.sql"
docker exec -i "${MYSQL_CONTAINER}" mysql -u"${MYSQL_USER}" -p"${MYSQL_PASSWORD}" "${MYSQL_DATABASE}" < "${SQL_FILE}"
#docker exec -i entreprise mysql -uapp_vince -ppassword app_entreprise < sql/repository/00_req.sql