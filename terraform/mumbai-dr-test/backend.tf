terraform {
  backend "s3" {
    bucket         = "megaticket-terraform-state-626614672806"
    key            = "mumbai/terraform.tfstate"
    region         = "ap-northeast-3"
    dynamodb_table = "megaticket-terraform-lock"
    encrypt        = true
  }
}
