#!/bin/bash
# Kubernetes Observability Stack - Deployment Script

set -e

echo "========================================"
echo "Kubernetes Observability Stack Deployment"
echo "========================================"
echo ""

# Check for kubectl
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl is not installed. Please install it first."
    exit 1
fi
echo "✅ kubectl: $(kubectl version --client --short 2>/dev/null || kubectl version --client)"

# Check for Helm
if ! command -v helm &> /dev/null; then
    echo "⚠️  Helm not found. Will use kubectl for deployment."
    USE_HELM=false
else
    echo "✅ Helm: $(helm version --short)"
    USE_HELM=true
fi

echo ""
echo "📦 Deploying Observability Stack..."
echo ""

# Create namespace
echo "Creating observability namespace..."
kubectl apply -f manifests/00-namespace.yaml

# Deploy Prometheus
echo "Deploying Prometheus..."
kubectl apply -f manifests/01-prometheus-config.yaml
kubectl apply -f manifests/02-prometheus-deployment.yaml
kubectl apply -f manifests/03-prometheus-rules.yaml

# Deploy Grafana
echo "Deploying Grafana..."
kubectl apply -f manifests/04-grafana-deployment.yaml
kubectl apply -f manifests/05-grafana-config.yaml

# Deploy AlertManager
echo "Deploying AlertManager..."
kubectl apply -f alertmanager/alertmanager-config.yaml

# Deploy Node Exporter (for host metrics)
echo "Deploying Node Exporter..."
kubectl apply -f manifests/06-node-exporter.yaml 2>/dev/null || echo "Node Exporter manifest not found, skipping..."

# Deploy kube-state-metrics
echo "Deploying kube-state-metrics..."
kubectl apply -f manifests/07-kube-state-metrics.yaml 2>/dev/null || echo "kube-state-metrics manifest not found, skipping..."

echo ""
echo "⏳ Waiting for pods to be ready..."
sleep 10

# Check pod status
echo ""
echo "📊 Pod Status:"
kubectl get pods -n observability

echo ""
echo "========================================"
echo "✅ Deployment Complete!"
echo "========================================"
echo ""
echo "Access URLs:"
echo "  Prometheus:  kubectl port-forward svc/prometheus -n observability 9090:9090"
echo "  Grafana:     kubectl port-forward svc/grafana -n observability 8080:80"
echo "               Default credentials: admin / admin123"
echo "  AlertManager: kubectl port-forward svc/alertmanager -n observability 9093:9093"
echo ""
echo "To change Grafana password:"
echo "  kubectl edit secret grafana-credentials -n observability"
echo ""
