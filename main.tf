provider "aws" {
  region = "ap-south-1"
}

module "my_bucket" {
  source      = "./modules/s3-bucket"
  bucket_name = "my-unique-bucket-name-2026"
  environment = "prod"
}

output "created_bucket" {
  value = module.my_bucket.bucket_id
}
