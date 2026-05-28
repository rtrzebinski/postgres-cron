A PostgreSQL image with pg_cron extension pre-installed.

Available tags -> https://hub.docker.com/r/rtrzebinski/postgres/tags

- 18-cron
- 17-cron
- 16-cron
- 15-cron

# Build
docker build -t rtrzebinski/postgres:18-cron .

# Push
docker push rtrzebinski/postgres:18-cron

# Run the container
docker run --name pg-cron-test -e POSTGRES_PASSWORD=secret -d rtrzebinski/postgres:18-cron

# Wait a few seconds, then check if the extension is loaded
docker exec -it pg-cron-test psql -U postgres -c "SELECT * FROM cron.job_run_details;"
