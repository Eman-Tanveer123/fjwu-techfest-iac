terraform {
  backend "s3" {
    bucket = "fjwu-techfest-tfstate-eman-mum"
    key    = "lab15/techfest/terraform.tfstate"
    region = "ap-south-1"
  }
}