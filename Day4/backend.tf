terraform {
    backend "s3" {
        bucket = "my-terraform-state-bucket"
        key    = "day4/terraform.tfstate"
        region = "us-east-1"
        use_lockfile = true
        use_path_style              = true
    }
}