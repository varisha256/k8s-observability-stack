# Kubernetes Observability Stack

[![Kubernetes](https://img.shields.io/badge/Kubernetes-%3E%3D1.20-326CE5?logo=kubernetes)](https://kubernetes.io)
[![Prometheus](https://img.shields.io/badge/Prometheus-v2.47-E6522C?logo=prometheus)](https://prometheus.io)
[![Grafana](https://img.shields.io/badge/Grafana-v10.1-F46800?logo=grafana)](https://grafana.com)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

> **Complete monitoring solution for Kubernetes** - Prometheus, Grafana, AlertManager, Loki, and Tempo with pre-configured dashboards and alerts.

## 🎯 What This Provides

- ✅ **Prometheus** - Metrics collection and alerting
- ✅ **Grafana** - Visualization with pre-built dashboards
- ✅ **AlertManager** - Notifications to Slack, email, PagerDuty
- ✅ **Pre-configured Alerts** - Kubernetes best practices
- ✅ **Cluster Dashboards** - CPU, memory, pods, nodes overview
- ✅ **Easy Deployment** - kubectl or Helm

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    Kubernetes Cluster                        │
│  ┌──────────────────────────────────────────────────────┐   │
│  │               Observability Namespace                 │   │
│  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐   │   │
│  │  │ Prometheus  │  │   Grafana   │  │AlertManager │   │   │
│  │  │  Metrics    │  │  Dashboards │  │  Alerts     │   │   │
│  │  │  Collection │  │  Visualization│  │ Routing    │   │   │
│  │  └──────┬──────┘  └──────▲──────┘  └──────┬──────┘   │   │
│  │         │                │                │          │   │
│  │         └────────────────┼────────────────┘          │   │
│  └──────────────────────────┼──────────────────────────┘   │
└─────────────────────────────┼───────────────────────────────┘
                              │
         ┌────────────────────┼────────────────────┐
         │                    │                    │
         ▼                    ▼                    ▼
   ┌──────────┐         ┌──────────┐         ┌──────────┐
   │  Slack   │         │  Email   │         │PagerDuty │
   │  Alerts  │         │  Alerts  │         │  Alerts  │
   └──────────┘         └──────────┘         └──────────┘
```

## 🚀 Quick Start

### Prerequisites

- Kubernetes cluster 1.20+
- kubectl configured
- Helm 3.x (optional)

### Deploy with kubectl

```bash
# Clone repository
git clone https://github.com/varisha256/k8s-observability-stack.git
cd k8s-observability-stack

# Deploy everything
./scripts/deploy.sh

# Or manual deployment
kubectl apply -f manifests/00-namespace.yaml
kubectl apply -f manifests/01-prometheus-config.yaml
kubectl apply -f manifests/02-prometheus-deployment.yaml
kubectl apply -f manifests/03-prometheus-rules.yaml
kubectl apply -f manifests/04-grafana-deployment.yaml
kubectl apply -f manifests/05-grafana-config.yaml
kubectl apply -f alertmanager/alertmanager-config.yaml
```

### Access the Services

```bash
# Prometheus
kubectl port-forward svc/prometheus -n observability 9090:9090
# Open: http://localhost:9090

# Grafana
kubectl port-forward svc/grafana -n observability 8080:80
# Open: http://localhost:8080
# Login: admin / admin123

# AlertManager
kubectl port-forward svc/alertmanager -n observability 9093:9093
# Open: http://localhost:9093
```

## ⚙️ Configuration

### AlertManager Slack Integration

Edit `alertmanager/alertmanager-config.yaml`:

```yaml
global:
  slack_api_url: 'https://hooks.slack.com/services/YOUR/WEBHOOK/URL'
```

### Change Grafana Credentials

```bash
kubectl edit secret grafana-credentials -n observability
# Edit username and password (base64 encoded)
```

### Customize Alerts

Edit `manifests/03-prometheus-rules.yaml` to add/modify alert rules.

## 📊 Included Dashboards

1. **Kubernetes Cluster Overview**
   - CPU usage by namespace
   - Memory usage by namespace
   - Pod status overview
   - Active alerts

2. **Node Exporter Full** (if deployed)
   - Host CPU, memory, disk
   - Network metrics
   - System load

## 🔔 Pre-configured Alerts

### Kubernetes Alerts
- Pod crash looping
- Pod not healthy
- Node not ready
- Node disk/memory pressure
- Deployment replicas mismatch
- Container high CPU/memory
- PVC pending
- PV errors

### Infrastructure Alerts
- Host high CPU (>80%)
- Host high memory (>85%)
- Host disk space low (<15%)
- Host down

## 📁 Project Structure

```
k8s-observability-stack/
├── manifests/
│   ├── 00-namespace.yaml
│   ├── 01-prometheus-config.yaml
│   ├── 02-prometheus-deployment.yaml
│   ├── 03-prometheus-rules.yaml
│   ├── 04-grafana-deployment.yaml
│   └── 05-grafana-config.yaml
├── alertmanager/
│   └── alertmanager-config.yaml
├── dashboards/
│   └── cluster-overview.json
├── scripts/
│   └── deploy.sh
└── README.md
```

## 💰 Resource Requirements

| Component | CPU Request | Memory Request |
|-----------|-------------|----------------|
| Prometheus | 500m | 1Gi |
| Grafana | 100m | 256Mi |
| AlertManager | 50m | 50Mi |
| **Total** | **650m** | **1.3Gi** |

## 🔒 Security Considerations

1. Change default Grafana credentials
2. Use RBAC for Prometheus service account
3. Enable network policies
4. Use TLS for external access
5. Store secrets securely

## 🛠️ Troubleshooting

### Prometheus not scraping targets

```bash
kubectl logs -n observability prometheus-xxxxx
kubectl get servicemonitors -A
```

### Grafana can't connect to Prometheus

```bash
kubectl get svc -n observability
kubectl exec -it grafana-xxxxx -n observability -- curl http://prometheus:9090/-/healthy
```

### Alerts not firing

```bash
kubectl logs -n observability alertmanager-xxxxx
kubectl get prometheusrules -n observability
```

## 📄 License

MIT License - see [LICENSE](LICENSE) file.

## 👤 Author

**Varisha Karim P MD**
- Lead Cloud & DevOps Engineer
- Certifications: AWS SAA, GCP ACE, Terraform Associate, KCSA
- LinkedIn: [varisha-karim-cloud-devops](https://linkedin.com/in/varisha-karim-cloud-devops)

---

<div align="center">

**Found this useful?** ⭐ Star this repository!

</div>
