resource "local_file" "serveur_file" {
  filename = "${path.module}/${var.nom}.txt"
  content  = "${var.env == "prod" ? "# Production" : "# Développement"}\nServeur : ${var.nom}"
}
