terraform {
    backend "s3" {
        bucket = "terraform-backend-fusion"
        key = "terraform.tfstate"
        region = "us-east-1"
        use_lockfile = true
    }
}
