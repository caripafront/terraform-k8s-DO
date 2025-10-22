variable "do_token" {
  description = "Digital Ocean API token"
  type        = string
  sensitive   = true
}

variable "cluster_name" {
  description = "Nombre del cluster Kubernetes"
  type        = string
  default     = "k8s-cluster"
}

variable "region" {
  description = "Región de Digital Ocean"
  type        = string
  default     = "nyc1"
}

variable "k8s_version" {
  description = "Versión de Kubernetes"
  type        = string
  default     = "1.33.1-do.5"
}

variable "node_size" {
  description = "Tamaño de los nodos worker"
  type        = string
  default     = "s-2vcpu-4gb"
}

variable "node_count" {
  description = "Número de nodos worker"
  type        = number
  default     = 3
}

variable "node_tags" {
  description = "Tags para los nodos"
  type        = list(string)
  default     = ["k8s", "worker"]
}

variable "node_labels" {
  description = "Labels para los nodos"
  type        = map(string)
  default = {
    "environment" = "development"
    "project"     = "k8s-cluster"
  }
}

variable "cluster_tags" {
  description = "Tags para el cluster"
  type        = list(string)
  default     = ["kubernetes", "terraform"]
}
