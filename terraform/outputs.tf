output "public_ip" {
  value = aws_instance.service.public_ip
}

output "service_url" {
  value = "http://${aws_instance.service.public_ip}:8080"
}
