# DevOps Intern Final Assessment — `devops-intern-final`

[![CI](https://github.com/mahedimrifat/devops-intern-final/actions/workflows/ci.yml/badge.svg)](https://github.com/mahedimrifat/devops-intern-final/actions/workflows/ci.yml)

- **Author:** Mahedi M Rifath *(replace with your full display name if needed)*
- **Submission Date:** 2026-12-21
- **Assigned By:** Friendy (DevOps Department)

## Architecture Overview

End-to-end flow from source code to orchestrated deployment and log aggregation:

```text
[GitHub Repo] ---> [GitHub Actions CI] ---> [GHCR Image] ---> [Nomad + Consul] ---> [Promtail -> Loki -> Grafana]
 (feat/* -> main)   (lint, build, test,     (sha + latest)     (100MHz / 64MB,      (docker logs + labels:
                    publish on main)                          /healthz check)       job, container, service)
