variable "ami_version" {
  type    = string
  default = "1.0.0"
}

packer {
  required_plugins {
    amazon = {
      version = ">= 1.0.0"
      source  = "github.com/hashicorp/amazon"
    }

    ansible = {
      version = ">= 1.1.0"
      source  = "github.com/hashicorp/ansible"
    }
  }
}

source "amazon-ebs" "golden_ami" {
  region        = "us-east-1"
  instance_type = "t2.micro"

  ami_name = "dinesh-ansible-golden-ami-${var.ami_version}-{{timestamp}}"

  source_ami_filter {
    filters = {
      name                = "al2023-ami-2023.*-x86_64"
      root-device-type    = "ebs"
      virtualization-type = "hvm"
    }

    owners      = ["137112412989"]
    most_recent = true
  }

  ssh_username = "ec2-user"
}

build {
  sources = ["source.amazon-ebs.golden_ami"]

  provisioner "ansible" {
    playbook_file = "./ansible/install-nginx.yml"
    user          = "ec2-user"

    ansible_env_vars = [
      "ANSIBLE_SSH_TRANSFER_METHOD=piped"
    ]
  }
}
