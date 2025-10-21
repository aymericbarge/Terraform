variable "serveurs" {
  description = "Liste des serveurs à créer"
  type        = list(string)
  default     = ["web", "db", "backup"]
}

variable "env" {
  description = "Environnement actif (dev ou prod)"
  type        = string
  default     = "dev"
}
