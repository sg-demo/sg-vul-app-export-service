# sg-vul-app-export-service

Export service: a service in the fictional sg-vul-app platform (Sourcegraph demo data).

- Owner: `team-fulfillment`
- Version: 1.8.0

## Build

```
docker build -t export-service .
```

## Local development

Use `Dockerfile.dev` (or the devcontainer) for a hot-reload JVM with a debug port on 5005.

## Operations

Helm values live in `deploy/values.yaml`. Page `team-fulfillment` for incidents.
