#!/bin/bash

echo "🚀 Applying all manifests..."

kubectl apply -f 01-mysql-headless.yaml
echo "✅ Headless service created"

kubectl apply -f 02-mysql-init-configmap.yaml
echo "✅ ConfigMap created"

kubectl apply -f 03-mysql-statefulset.yaml
echo "✅ StatefulSet created"

echo "⏳ Waiting for pods to start (30 seconds)..."
sleep 30

echo "🏷️ Labeling pods..."
bash 04-label-primary.sh

kubectl apply -f 05-mysql-write-service.yaml
echo "✅ Write service created"

kubectl apply -f 06-mysql-read-service.yaml
echo "✅ Read service created"

kubectl apply -f 07-mysql-client.yaml
echo "✅ Client pod created"

echo ""
echo "🎉 All set! Checking status:"
kubectl get all