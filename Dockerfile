FROM europe-west3-docker.pkg.dev/urbansportsclub-dev/docker-hub/postgres:18

# Install pg_cron extension
RUN apt-get update && apt-get upgrade -y && apt-get install -y postgresql-18-cron && rm -rf /var/lib/apt/lists/*

# Configure PostgreSQL to load pg_cron
RUN echo "shared_preload_libraries = 'pg_cron'" >> /usr/share/postgresql/postgresql.conf.sample

# Copy initialization script
COPY init-pg-cron.sql /docker-entrypoint-initdb.d/
