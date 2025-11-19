module "ec2_public" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.1.4"

  depends_on    = [module.vpc, aws_key_pair.ec2_key_pair]
  name          = "${var.project}-ec2-dataforest"
  ami           = data.aws_ami.awsubuntu.id
  instance_type = var.instance_type
  key_name      = aws_key_pair.ec2_key_pair.key_name

  subnet_id                   = module.vpc.public_subnets[0]
  associate_public_ip_address = true

  root_block_device = {
    encrypted = true
    type      = "gp3"
    size      = 50

  }

  vpc_security_group_ids = [
    module.allowssh.security_group_id,
    module.allowhttp.security_group_id,
  ]

  user_data                   = file("${path.module}/install.sh")
  user_data_replace_on_change = true

  tags = local.common_tags
}
data "aws_ami" "awsubuntu" {
  most_recent = true
  owners      = ["099720109477"]
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}
