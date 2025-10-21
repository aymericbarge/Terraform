variable "nom" {
  description = "Nom du serveur"
  type        = string
}

variable "env" {
  description = "Environnement (dev ou prod)"
  type        = string
  default     = "dev"
}
