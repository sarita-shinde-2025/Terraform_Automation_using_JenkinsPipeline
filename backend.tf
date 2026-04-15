terraform {
  backend "s3" {
    bucket = "sarita-app-project-tfstate"
    key = "main"
    region = "ap-south-1"
    dynamodb_table = "sarita-dynamodb-table"
  }
}
