output "frontend_url" {
  description = "URL du frontend Angular sur S3"
  value       = "http://${aws_s3_bucket_website_configuration.frontend.website_endpoint}"
}

output "backend_ip" {
  description = "Adresse IP publique du backend"
  value       = aws_instance.backend.public_ip
}

output "backend_url" {
  description = "URL de l'API backend"
  value       = "http://${aws_instance.backend.public_ip}:3000"
}

output "s3_bucket_name" {
  description = "Nom du bucket S3 (pour uploader les fichiers)"
  value       = aws_s3_bucket.frontend.id
}

output "ssh_command" {
  description = "Commande pour se connecter au serveur backend"
  value       = "ssh -i your-key.pem ubuntu@${aws_instance.backend.public_ip}"
}