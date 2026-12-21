# Task 6 — Log Aggregation with Grafana Loki

## How the Stack Was Started
Brought up Loki, Promtail, and Grafana from the repository root using Docker Compose:

- `docker compose -f monitoring/docker-compose.yaml config --quiet`
- `docker compose -f monitoring/docker-compose.yaml up -d`
- `docker compose -f monitoring/docker-compose.yaml ps`

## Label Set Applied
Promtail scrapes Docker container JSON logs (`/var/lib/docker/containers/*/*-json.log`) and attaches:
- `job`: `nginx-app`
- `service`: `nginx-app`
- `container`: extracted from Docker log metadata (`attrs.tag`)
- `stream`: extracted from Docker log output (`stdout` / `stderr`)

## LogQL Queries & Observed Results
1. Triggered a missing path against the NGINX endpoint to generate a non-200 access log:
   - `curl -i http://127.0.0.1:8080/nonexistent-check || true`
2. Connected Grafana (`http://localhost:3000`) to Loki (`http://loki:3100`) and opened **Explore**.
3. Ran LogQL query:
   - `{job="nginx-app"} |= " 404 "`
4. Observed result: Filtered NGINX access log lines showing `404` appeared in Explore. Screenshot saved at `../docs/screenshots/grafana-explore-logql.png`.

## Problems Encountered & Resolutions
- **YAML indentation and `git add` pathspec errors:** Fixed list and nested-key indentation in `monitoring/loki-config.yaml`, `monitoring/promtail-config.yaml`, and `monitoring/docker-compose.yaml`, verified with `docker compose -f monitoring/docker-compose.yaml config --quiet`, and confirmed `monitoring/` and `docs/screenshots/` existed before staging.

- **Consul / Nomad dev environment availability:** When local Consul was unavailable during dev runs, Docker container JSON log scraping was used as the ingestion source for Task 6.

