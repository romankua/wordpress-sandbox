# Wordpress sandbox using Docker

> Supposed Docker and Docker Compose are installed and host.docker.internal fqdn is created in hosts. Otherwise configure your own server name instead of `host.docker.internal`.
>
> And ports :80 and :443 are not being in use by other services, or change ports exposed by nginx service in `docker-compose.yml`.

1. Clone the repository.

2. Copy `.env.example` file into `.env` and set values.

3. Generate certificate and private key and put them in `nginx/certs` folder:

    `$ openssl req -x509 -newkey rsa:2048 -nodes -keyout host.docker.internal.key -out host.docker.internal.crt -days 365 -subj "/O=Local Software Development/CN=host.docker.internal/emailAddress=admin@example.com"`

4. Run Docker compose:

    `$ docker compose -f 'docker-compose.yml' up -d --build`

5. Access server using `https://host.docker.internal` or `https://<your configured server name>:<port>`

6. Use `wp-content` folder to update themes and plugins etc.
