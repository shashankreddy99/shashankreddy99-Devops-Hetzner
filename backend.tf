#new code
terraform {
  backend "s3" {
    bucket = "terraform-tfstate1"
    key    = "terraform-tutorial/terraform.tfstate"
    region = "hel1"

    endpoints = {
      s3 = "https://hel1.your-objectstorage.com"
    }

    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    use_path_style              = true
  } 
}