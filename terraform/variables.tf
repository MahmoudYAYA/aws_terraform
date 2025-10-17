variable "aws_region" {
  description = "Région AWS pour déployer les ressources"
  type        = string
  default     = "eu-west-1"  # Irlande (proche de la France)
}

variable "project_name" {
  description = "Nom du projet (utilisé pour nommer les ressources)"
  type        = string
  default     = "projet-terraform"
}

variable "environment" {
  description = "Environnement (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
  default     = "t3.micro"  # Gratuit la première année
}

variable "ami_id" {
  description = "AMI ID pour Ubuntu 22.04 LTS en eu-west-1"
  type        = string
  default     = "ami-0c38b837cd80f13bb"  # Ubuntu 22.04 en eu-west-1
}