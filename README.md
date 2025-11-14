# Zoos Global – Monitoring & Observability Assignment

This repository contains the implementation for the Zoos Global take-home assignment using Terraform, Azure, Docker, Nginx, Flask, and Datadog.

---

## 1. Infrastructure

The Azure VM (Ubuntu 22.04) is provisioned using Terraform.
Resources created:

* Resource Group
* Virtual Network + Subnet
* Network Interface
* Public IP
* Linux VM (SSH key auth)

Deploy:

```
terraform init
terraform apply
```

---

## 2. VM Setup

The VM includes:

* Docker Engine
* Nginx container (`nginx-demo`)
* Python + Flask application
* Datadog Agent (metrics, logs, APM)

---

## 3. Datadog Integration

### Metrics

Host metrics collected: CPU, memory, disk, network, Docker.

### Logs

Nginx log paths:

* `/var/log/nginx/access.log`
* `/var/log/nginx/error.log`

### APM

Flask is instrumented using `ddtrace`:

```
ddtrace-run python app.py
```

The service appears under **Datadog → APM → Services → flask-demo**.

---

## 4. Flask Application

`/` endpoint returns a basic response.
`/slow` endpoint includes a small delay for trace visibility.

---

## 5. Dashboard

A Datadog dashboard includes:

* CPU usage
* Memory usage
* Disk utilization
* Network I/O
* Nginx log metrics
* APM latency (p95)

Screenshots are located in `docs/screenshots/`.

---

## 6. Alerts

Monitors created:

* CPU usage > 80% (5 min)
* Nginx 5xx errors
* APM error rate > 5%

---

## 7. Repository Structure

```
cloud-monitoring-datadog/
├── terraform/
├── flaskapp/
├── datadog/
└── docs/
```

---

## 8. Notes

* No API keys or sensitive data are stored in the repository.
* Terraform state and `.terraform/` directories are excluded.
* Setup is reproducible using the provided Terraform files.

---
