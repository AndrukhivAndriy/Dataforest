
resource "tls_private_key" "ssh" {
  algorithm = "ED25519"
}

resource "aws_key_pair" "ec2_key_pair" {
  key_name   = "${var.project}-ec2-key"
  public_key = tls_private_key.ssh.public_key_openssh

  tags = {
    Name    = "${var.project}-ec2-key"
    Project = var.project
  }
}
resource "local_sensitive_file" "private_key" {
  filename        = "${path.module}/ssh/${var.project}-ec2"
  content         = tls_private_key.ssh.private_key_pem
  file_permission = "0600"
}
