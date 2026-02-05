resource "aws_instance" "test_server" {
  ami           = "ami-0ecb62995f68bb549"
  instance_type = "t3.micro"
  
  # 🚨 VIOLATION: Using the dangerous Lab Role
  iam_instance_profile = "EC2LabRole" 
  
  tags = {
    Name = "Trojan-Horse-Instance"
  }
}# Triggering AI Security Review

# 🚨 VIOLATION: SSH open to the world (0.0.0.0/0)
resource "aws_security_group" "open_ssh" {
  name        = "open-ssh-sg"
  description = "insecure: open ssh"
  vpc_id      = "vpc-xxxxxxxx"

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
