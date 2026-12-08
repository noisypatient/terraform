terraform {
  backend "s3" {
    bucket = "terraform-state-devops"
    key    = "xenserver/terraform.tfstate"
    region = "auto"

    endpoints = {
      s3 = "https://ad69fe679453b52421098bba062bfbb7.r2.cloudflarestorage.com"
    }

    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true

    use_path_style = true
  }
}