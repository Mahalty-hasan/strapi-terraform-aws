output "instance_public_ip" {
  description = "Public IP of the Strapi server"
  value       = aws_instance.strapi.public_ip
}
