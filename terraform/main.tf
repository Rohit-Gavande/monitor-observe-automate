#############################
# Terraform EC2 Project
# Control + Worker Nodes
#############################

# Get default VPC
data "aws_vpc" "default" {
  default = true
}

# Get default subnet
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

#############################
# Security Group
#############################

resource "aws_security_group" "project_sg" {
  name        = "devops-project-sg"
  description = "Allow SSH, HTTP, and monitoring ports"
  vpc_id      = data.aws_vpc.default.id

  # SSH
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTP (Nginx)
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Notes App
  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Prometheus
  ingress {
    from_port   = 9090
    to_port     = 9090
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Grafana
  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Node Exporter
  ingress {
    from_port   = 9100
    to_port     = 9100
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # cAdvisor
  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "devops-project-sg"
  }
}

#############################
# EC2 Instances
#############################

# 1) Control Node
resource "aws_instance" "control" {
  ami                    = var.ami
  instance_type          = var.instance_type
  #subnet_id              = data.aws_subnets.default.ids[0]
  vpc_security_group_ids = [aws_security_group.project_sg.id]
  key_name               = var.key_name

  tags = {
    Name = "control-node"
    Role = "ansible-master"
  }
}

# 2) Worker Node 1 (Notes App)
resource "aws_instance" "worker1" {
  ami                    = var.ami
  instance_type          = var.instance_type
  #subnet_id              = data.aws_subnets.default.ids[0]
  vpc_security_group_ids = [aws_security_group.project_sg.id]
  key_name               = var.key_name

  tags = {
    Name = "worker-node-1"
    Role = "notes-app"
  }
}

# 3) Worker Node 2 (Nginx App)
resource "aws_instance" "worker2" {
  ami                    = var.ami
  instance_type          = var.instance_type
  #subnet_id              = data.aws_subnets.default.ids[0]
  vpc_security_group_ids = [aws_security_group.project_sg.id]
  key_name               = var.key_name

  tags = {
    Name = "worker-node-2"
    Role = "nginx-app"
  }
}
