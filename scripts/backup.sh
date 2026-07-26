#!/bin/bash
docker exec tema-infrastructura-db-1 pg_dump -U utilizator_fictiv baza_date_demo > backup_$(date +%Y%m%d_%H%M%S).sql
echo "Backup done!"
