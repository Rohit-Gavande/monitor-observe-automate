# SSH Key for EC2 — replace with your actual key name
variable "key_name" {
  description = "SSH key name for EC2"
  type        = string
  default     = "terraform-key"
}

# EC2 Instance Type
variable "instance_type" {
  description = "Type of EC2 instance"
  default     = "t3.small"
}

# Ubuntu 20.04 AMI ID
variable "ami" {
  description = "Ubuntu 20.04 LTS AMI ID"
  type        = string
  default     = "ami-0ecb62995f68bb549"
}
