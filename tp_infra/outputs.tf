output "liste_serveurs" {
  description = "Liste des serveurs définis dans les variables"
  value       = var.serveurs
}
output "fichiers_serveurs" {
  value       = { for s, m in module.serveurs : s => m.fichier }
  description = "Chemins des fichiers créés pour chaque serveur"
}

output "liste_fichiers_crees" {
  description = "Liste des fichiers générés par le module serveur"
  value = join("\n", [
    for nom, mod in module.serveurs :
    "→ Serveur ${nom} : ${mod.fichier}"
  ])
}
output "mots_de_passe_serveurs" {
  description = "Liste des serveurs avec leurs mots de passe générés"
  value       = tomap({ for nom, pass in random_password.serveur_pass : nom => nonsensitive(pass.result) })
  sensitive   = false
}


