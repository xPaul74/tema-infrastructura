\## Rulare de la zero



\### Cerințe

\- Ubuntu Server curat (testat pe 26.04)

\- Ansible și git instalate:

```bash

sudo apt update \&\& sudo apt install -y ansible git

```



\### Pași



\*\*1. Descarcă doar playbook-ul și inventory-ul:\*\*

```bash

curl -O https://raw.githubusercontent.com/xPaul74/tema-infrastructura/main/ansible/playbook.yml

curl -O https://raw.githubusercontent.com/xPaul74/tema-infrastructura/main/ansible/inventory.yml

```



\*\*2. Rulează playbook-ul:\*\*

```bash

ansible-playbook -i inventory.yml playbook.yml

```



Asta face automat:

\- Instalează Docker și docker-compose-plugin

\- Clonează repo-ul complet de pe GitHub

\- Pornește toate serviciile cu `docker compose up -d`



\*\*3. Accesează serviciile:\*\*

\- Adminer: `http://SERVER\_IP`

\- Traefik dashboard: `http://SERVER\_IP:8080`

\- Prometheus: `http://SERVER\_IP:9090`

\- Grafana: `http://SERVER\_IP:3000` (admin/admin)



\## Backup și Restore PostgreSQL

chmod +x scripts/backup.sh

chmod +x scripts/restore.sh



\*\*Backup:\*\*

```bash

sudo ./scripts/backup.sh

```

Creează un fișier `backup\_YYYYMMDD\_HHMMSS.sql` în directorul curent.



\*\*Restore:\*\*

```bash

sudo ./scripts/restore.sh backup\_YYYYMMDD\_HHMMSS.sql

```



\*\*Demonstrație testată:\*\*

1. Creat tabel cu date in Adminer

2. Rulat backup → fișier SQL creat

3. Șters tabel din Adminer

4. Rulat restore cu fișierul de backup

5. Tabelul și datele au revenit complet



\---



\## Monitorizare



Prometheus colectează metrici la fiecare 15 secunde de la:

\- \*\*node-exporter\*\* — CPU, RAM, disk, network ale serverului

\- \*\*cAdvisor\*\* — metrici per container



Grafana vizualizează datele cu dashboard-ul \*\*Node Exporter Full\*\* (ID: 1860).



\### Alerte configurate

\- \*\*MemoryUsageHigh\*\* — se declanșează când RAM > 80% timp de 1 minut

\- \*\*NodeExporterDown\*\* — se declanșează când node-exporter nu răspunde > 1 minut



\### Screenshots

Vezi folderul `/docs`:

\- `grafana-dashboard.png` — dashboard cu metrici sistem

\- `alert-firing.png` — alertă activă în Prometheus



\---



\## Decizii tehnice



\*\*De ce Traefik în loc de Nginx?\*\*

Traefik detectează automat containerele Docker prin labels și le rutează fără să modifici configurația manual la fiecare serviciu nou. Mai potrivit pentru un mediu dinamic cu mai multe servicii.



\*\*De ce Adminer în loc de o aplicație custom?\*\*

Tema cere să demonstrez rularea, conectarea și expunerea unui serviciu web — nu codul aplicației. Adminer demonstrează clar legătura web app → bază de date fără overhead de setup.



\*\*De ce Ansible cu connection: local?\*\*

Din cauza limitărilor de networking între WSL2 și Multipass pe Windows, playbook-ul rulează direct pe server cu `connection: local`. Într-un mediu real, Ansible ar rula de pe un nod de control separat care se conectează prin SSH la server.



\*\*De ce PostgreSQL 15?\*\*

Versiune stabilă LTS, bine documentată, cu suport complet pentru `pg\_dump`/`psql` pentru backup/restore.



\---



\## Ce aș îmbunătăți cu mai mult timp



\- \*\*HTTPS\*\* pe Traefik cu certificat Let's Encrypt sau self-signed

\- \*\*Alertmanager\*\* pentru notificări reale (email, Slack) când alertele se declanșează- \*\*Healthchecks\*\* în docker-compose pentru fiecare serviciu

\- \*\*Secrets management\*\* — parolele din docker-compose.yml să fie în Docker Secrets sau Vault, nu în plaintext

\- \*\*Nod de control Ansible separat\*\* — să nu mai depindă de `connection: local`



