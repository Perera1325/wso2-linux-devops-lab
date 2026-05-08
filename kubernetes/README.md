# Kubernetes Migration (Future Roadmap)

This folder contains baseline manifests for migrating the WSO2 Linux DevOps Lab from Docker Compose to a Kubernetes environment (e.g., Minikube, EKS, or GKE).

## Usage

If you have a local Minikube or Kind cluster running, you can apply these manifests as follows:

```bash
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
```

Check the status of the pods:
```bash
kubectl get pods -l app=wso2mi
```

## To-Do for Production
For a true production Kubernetes setup, consider adding the following:
1. **ConfigMaps/Secrets:** Extract configurations (`deployment.toml`) out of the container image.
2. **Ingress Controller:** Replace `NodePort` with an NGINX Ingress for better routing.
3. **Horizontal Pod Autoscaler (HPA):** Scale replicas based on CPU or Memory usage.
