#!/bin/bash
docker exec -i tema-infrastructura-db-1 psql -U utilizator_fictiv baza_date_demo < $1
echo "Restore done!"
