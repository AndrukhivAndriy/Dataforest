resource "null_resource" "deploy_compose" {
  depends_on = [module.ec2_public]

  connection {
    type        = "ssh"
    host        = module.ec2_public.public_ip
    user        = "ubuntu"
    private_key = file("${path.module}/ssh/dataforest-task-ec2")
  }

  # 1. Copy docker-compose.yml to EC2
  provisioner "file" {
    source      = "${path.module}/docker"
    destination = "/home/ubuntu/docker"
  }



  provisioner "remote-exec" {
    inline = [
      "sudo apt-get update",
      "sudo apt-get upgrade -y",
      "sudo apt install ca-certificates curl",
      "sudo install -m 0755 -d /etc/apt/keyrings",
      "sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc",
      "sudo chmod a+r /etc/apt/keyrings/docker.asc",
      "source /etc/os-release && echo \"Types: deb\nURIs: https://download.docker.com/linux/ubuntu\nSuites: $${UBUNTU_CODENAME:-$VERSION_CODENAME}\nComponents: stable\nSigned-By: /etc/apt/keyrings/docker.asc\" | sudo tee /etc/apt/sources.list.d/docker.sources > /dev/null",
      "sudo apt-get update",
      "sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y",
      "cd /home/ubuntu/docker",
      "sudo docker compose up -d"
    ]
  }
}
