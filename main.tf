 terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
  backend "s3" {
    bucket="ruqiyabucketone"
    key="terraform.tfstate"
    region="eu-north-1"
  }
  
}
resource "aws_s3_bucket" "example" {
  bucket = "ruqiyabucket0"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_secretsmanager_secret" "ruqiya00" {
  name = "example"
}


provider "aws" {
  # Configuration options
  access_key = local.access_key
  secret_key = local.secret_key
  region=local.region
}
provider "azurerm" {
  # Configuration options
}

# Create an AMI that will start a machine whose root device is backed by
# an EBS volume populated from a snapshot. We assume that such a snapshot
# already exists with the id "snap-xxxxxxxx".
/*resource "aws_ami" "image" {
  name                = "terraform-example"
  virtualization_type = "hvm"
  root_device_name    = "/dev/xvda"
  imds_support        = "v2.0" # Enforce usage of IMDSv2. You can safely remove this line if your application explicitly doesn't support it.
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = "snap-xxxxxxxx"
    volume_size = 8
  }
}
*/

/*terraform {
  required_providers {
    local={
        source = "hashicorp/local"
        version = "1.4.0"
    }
  }
}

resource "local_file" "file1" {
    content = var.content
    filename = "$(path.module)/hello.txt"
    file_permission = "0644"

}

resource "local_file" "file2" {
    content = local_file.file1.content
    filename = "$(path.module)/test.txt"
    file_permission = "0644"

}
*/
locals {
  content="devop"
  access_key=var.access_key
  secret_key=var.secret_key
  region="eu-north-1"
}


resource "aws_instance" "ruqiyaawsinstance" {
  instance_type="t3.micro"
}