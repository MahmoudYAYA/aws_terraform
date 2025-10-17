terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# ============================================
# FRONTEND : Bucket S3 pour site web statique
# ============================================

resource "aws_s3_bucket" "frontend" {
  bucket = "${var.project_name}-frontend-${random_id.bucket_id.hex}"

  tags = {
    Name        = "Frontend Angular"
    Environment = var.environment
    Project     = var.project_name
  }
}

# Configuration du site web statique
resource "aws_s3_bucket_website_configuration" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "index.html"  # Pour le routing Angular
  }
}

# Rendre le bucket public
resource "aws_s3_bucket_public_access_block" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Policy pour accès public en lecture
resource "aws_s3_bucket_policy" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.frontend.arn}/*"
      }
    ]
  })

  depends_on = [aws_s3_bucket_public_access_block.frontend]
}

# ============================================
# BACKEND : Security Group pour EC2
# ============================================

resource "aws_security_group" "backend" {
  name        = "${var.project_name}-backend-sg"
  description = "Security group for Node.js backend"

  # Port 3000 pour l'API
  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "API Node.js"
  }

  # Port 22 pour SSH (administration)
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH"
  }

  # Autoriser tout le trafic sortant
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-backend-sg"
  }
}

# ============================================
# BACKEND : Instance EC2
# ============================================

resource "aws_instance" "backend" {
  ami           = var.ami_id
  instance_type = var.instance_type

  vpc_security_group_ids = [aws_security_group.backend.id]

  # Script d'installation au démarrage
  user_data = <<-EOF
              #!/bin/bash
              # Mise à jour du système
              apt-get update
              
              # Installation de Node.js 18
              curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
              apt-get install -y nodejs
              
              # Installation de PM2 (gestionnaire de processus)
              npm install -g pm2
              
              echo "✅ Node.js et PM2 installés"
              EOF

  tags = {
    Name        = "${var.project_name}-backend"
    Environment = var.environment
  }
}

# ============================================
# UTILITAIRES
# ============================================

# Générer un ID aléatoire pour les noms uniques
resource "random_id" "bucket_id" {
  byte_length = 4
}