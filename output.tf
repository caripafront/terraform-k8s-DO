output "cluster_id" {
  description = "ID del cluster Kubernetes"
  value       = digitalocean_kubernetes_cluster.k8s_cluster.id
}

output "cluster_endpoint" {
  description = "Endpoint del cluster"
  value       = digitalocean_kubernetes_cluster.k8s_cluster.endpoint
}

output "cluster_status" {
  description = "Estado del cluster"
  value       = digitalocean_kubernetes_cluster.k8s_cluster.status
}

output "kubeconfig_file" {
  description = "Ruta del archivo kubeconfig"
  value       = local_file.kubeconfig.filename
  sensitive   = true
}

output "node_pool_info" {
  description = "Información del node pool"
  value = {
    name       = digitalocean_kubernetes_cluster.k8s_cluster.node_pool[0].name
    node_count = digitalocean_kubernetes_cluster.k8s_cluster.node_pool[0].node_count
    size       = digitalocean_kubernetes_cluster.k8s_cluster.node_pool[0].size
  }
}
