
terraform {
  backend "s3" {
    bucket         = "terraform-state-bucket-dmytro-39722741"
    key            = "lesson-7/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
