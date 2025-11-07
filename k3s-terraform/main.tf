locals {
  name_prefix = "canhnq"
  tags = {
    Project = "canhnq-lab"
    Managed = "terraform"
  }
}

# ---------------- Network ----------------
resource "aws_vpc" "this" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags                 = merge(local.tags, { Name = "${local.name_prefix}-vpc" })
}

resource "aws_subnet" "public" {
  count                   = var.public_subnet_count
  vpc_id                  = aws_vpc.this.id
  cidr_block              = cidrsubnet(aws_vpc.this.cidr_block, 8, count.index)
  availability_zone       = element(["${var.aws_region}a", "${var.aws_region}b", "${var.aws_region}c"], count.index)
  map_public_ip_on_launch = true
  tags                    = merge(local.tags, { Name = "${local.name_prefix}-subnet-${count.index}" })
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id
  tags   = merge(local.tags, { Name = "${local.name_prefix}-igw" })
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }
  tags = merge(local.tags, { Name = "${local.name_prefix}-rt-public" })
}

resource "aws_route_table_association" "public" {
  count          = var.public_subnet_count
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

# ---------------- Security ----------------
resource "aws_security_group" "nodes" {
  name        = "${local.name_prefix}-node-sg"
  description = "Security group for K3s nodes"
  vpc_id      = aws_vpc.this.id

  # SSH from your IP/CIDR
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  # K3s API server traffic inside VPC
  ingress {
    description = "K3s server API (6443) within VPC"
    from_port   = 6443
    to_port     = 6443
    protocol    = "tcp"
    cidr_blocks = [aws_vpc.this.cidr_block]
  }

  # (Optional) NodePort range if bạn cần expose service qua nodeport
  # ingress {
  #   description = "K8s NodePort range"
  #   from_port   = 30000
  #   to_port     = 32767
  #   protocol    = "tcp"
  #   cidr_blocks = [aws_vpc.this.cidr_block]
  # }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.tags, { Name = "${local.name_prefix}-node-sg" })
}

# ---------------- AMI ----------------
data "aws_ami" "ubuntu_2204" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# ---------------- EC2: K3s Server ----------------
resource "aws_instance" "k3s_server" {
  ami                         = data.aws_ami.ubuntu_2204.id
  instance_type               = var.server_instance_type
  subnet_id                   = aws_subnet.public[0].id
  vpc_security_group_ids      = [aws_security_group.nodes.id]
  key_name                    = var.ssh_key_name
  associate_public_ip_address = true

  metadata_options {
    http_tokens = "required"
  }

  tags = merge(
    local.tags,
    {
      Name  = "${local.name_prefix}-ec2-server"
      Role  = "k3s_server"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

# ---------------- EC2: K3s Agents ----------------
resource "aws_instance" "k3s_agent" {
  count                       = var.agent_count
  ami                         = data.aws_ami.ubuntu_2204.id
  instance_type               = var.agent_instance_type
  subnet_id                   = aws_subnet.public[count.index % length(aws_subnet.public)].id
  vpc_security_group_ids      = [aws_security_group.nodes.id]
  key_name                    = var.ssh_key_name
  associate_public_ip_address = true

  metadata_options {
    http_tokens = "required"
  }

  tags = merge(
    local.tags,
    {
      Name  = "${local.name_prefix}-ec2-agent-${count.index + 1}"
      Role  = "k3s_agent"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}