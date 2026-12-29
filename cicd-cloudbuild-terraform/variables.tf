variable "project_id" {
  description = "ID do projeto GCP"
  type        = string
}

variable "network_name" {
  description = "Nome da rede"
  type        = string
  default     = "terraform-network"
}

variable "centro_custo" {
  description = "Label de centro de custo"
  type        = string
  default     = "rh"
}
