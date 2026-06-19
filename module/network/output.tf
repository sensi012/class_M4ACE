output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.me-vpc.id
  
}

output "public" {
  description = "The ID of the public subnet"
  value       = aws_subnet.public.id
}

output "private" {
  description = "The ID of the private subnet"
  value       = aws_subnet.private.id
}