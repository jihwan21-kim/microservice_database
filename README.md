# Patients Microservice DB

## Local (Docker)
1) cd db
2) docker compose up -d
3) Adminer: http://localhost:8080  
   - System: MySQL, Server: mysql, User: patients, Password: patientspass, DB: patients_ms

## Running the FastAPI App
- In the parent directory, create a .env file and set the DATABASE_URL value.
- `uvicorn main:app --reload`
- Check with `GET http://localhost:8000/patients`

## VM (GCP/AWS)
```bash
sudo apt-get update && sudo apt-get install -y mysql-server
sudo systemctl enable --now mysql
mysql -uroot -p -e "CREATE DATABASE patients_ms; \
  CREATE USER 'patients'@'%' IDENTIFIED BY 'patientspass'; \
  GRANT ALL ON patients_ms.* TO 'patients'@'%'; FLUSH PRIVILEGES;"
mysql -uroot -p patients_ms < db/schema.sql
mysql -uroot -p patients_ms < db/seed.sql
