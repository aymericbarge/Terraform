# # Ressource : crée un fichier pour chaque serveur
# # resource "local_file" "serveurs" {
# #   for_each = toset(var.serveurs)

# #   filename = "${path.module}/${each.key}.txt"
# #   content  = "Serveur : ${each.key}"
# # }
# # resource "local_file" "serveurs" {
# #   for_each = toset(var.serveurs)

# #   filename = "${path.module}/${each.key}.txt"
# #   content  = "${var.env == "prod" ? "# Production" : "# Développement"}\nServeur : ${each.key}"
# # }
# # resource "local_file" "summary" {
# #   filename = "${path.module}/summary.txt"

# #   content = join("\n", [
# #     for srv in var.serveurs :
# #     "Serveur ${srv} : ${length(srv)} lettres"
# #   ])
# # }

# # module "serveurs" {
# #   for_each = toset(var.serveurs)
# #   source   = "./modules/serveur"

# #   nom = each.key
# #   env = var.env
# # }
# # Génération d'un mot de passe aléatoire pour chaque serveur
# resource "random_password" "serveur_pass" {
#   for_each = toset(var.serveurs)

#   length  = 12    # longueur du mot de passe
#   special = false # pas de caractères spéciaux pour simplifier la lecture
# }

# # Appel du module pour chaque serveur (inchangé)
# module "serveurs" {
#   for_each = toset(var.serveurs)
#   source   = "./modules/serveur"

#   nom = each.key
#   env = var.env
# }

