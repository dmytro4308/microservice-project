terraform {
  backend "s3" {
    bucket         = "terraform-state-bucket-dmytro-39722741"
    key            = "lesson-5/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}