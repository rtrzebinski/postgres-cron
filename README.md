# Build
docker build -t rtrzebinski/postgres:17-cron .

# Push
docker push rtrzebinski/postgres:17-cron

# Run the container
docker run --name pg-cron-test -e POSTGRES_PASSWORD=secret -d rtrzebinski/postgres:17-cron

# Wait a few seconds, then check if the extension is loaded
docker exec -it pg-cron-test psql -U postgres -c "SELECT * FROM cron.job_run_details;"
