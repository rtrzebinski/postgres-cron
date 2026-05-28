A PostgreSQL image with pg_cron extension pre-installed.

# Docker Hub

https://hub.docker.com/r/rtrzebinski/postgres

# Available images

- [rtrzebinski/postgres:15-cron](https://hub.docker.com/layers/rtrzebinski/postgres/15-cron/images/sha256-020bfe6c0ac7c34e59c692c3ca7eef2dc760f470b4fc3d3718958a11030a34aa)
- [rtrzebinski/postgres:16-cron](https://hub.docker.com/layers/rtrzebinski/postgres/16-cron/images/sha256-587b5d02dc3797c2dfb52f95414ce767f7c3d06f60bfdfafe33bf63fcfdb6ce5)
- [rtrzebinski/postgres:17-cron](https://hub.docker.com/layers/rtrzebinski/postgres/17-cron/images/sha256-c3354bfc6cab71893147df11fb2f46902dc97101167c97957284d891981563aa)
- [rtrzebinski/postgres:18-cron](https://hub.docker.com/layers/rtrzebinski/postgres/18-cron/images/sha256-a7d3e8278771507fb45cc41fea9a59481909fa9465580795930edd3ff78d423e)
- [rtrzebinski/postgres:18.3-cron](https://hub.docker.com/layers/rtrzebinski/postgres/18.3-cron/images/sha256-d730a0381787c4a33893d59ef21ff30cda038924556729241e1b3a67ab120d74)

# Usage

### Build
docker build -t rtrzebinski/postgres:18.3-cron .

### Push
docker push rtrzebinski/postgres:18.3-cron

### Run the container
docker run --name pg-cron-test -e POSTGRES_PASSWORD=secret -d rtrzebinski/postgres:18.3-cron

### Wait a few seconds, then check if the extension is loaded
docker exec -it pg-cron-test psql -U postgres -c "SELECT * FROM cron.job_run_details;"
