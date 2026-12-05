data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }
}

resource "aws_instance" "backend" {
  ami                    = data.aws_ami.al2023.id
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public_a.id
  vpc_security_group_ids = [aws_security_group.backend_sg.id]

  user_data = <<-EOF
    #!/bin/bash
    dnf update -y
    dnf install -y docker
    systemctl enable --now docker
    # Replace with your Docker Hub / ECR image pull & run:
    # docker run -d -p 3000:3000 \
    #   -e MYSQL_HOST=${aws_db_instance.db.address} \
    #   -e MYSQL_USER=${var.db_username} \
    #   -e MYSQL_PASSWORD=${var.db_password} \
    #   -e MYSQL_DB=${var.db_name} \
    #   your-dockerhub-user/todo-backend:latest
  EOF

  tags = {
    Name = "${var.project_name}-backend"
  }
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.al2023.id
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public_a.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  user_data = <<-EOF
    #!/bin/bash
    dnf update -y
    dnf install -y docker
    systemctl enable --now docker
    # Replace with your Docker Hub / ECR image pull & run:
    # docker run -d -p 80:80 \
    #   -e BACKEND_URL=http://${aws_instance.backend.private_ip}:3000 \
    #   your-dockerhub-user/todo-client:latest
  EOF

  tags = {
    Name = "${var.project_name}-web"
  }
}