provider "aws" {
  region = "us-east-1"
}

provider "vault" {
  address = "http://localhost:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id   = "8fda6298-4035-fe2f-4035-29ef615f6fa1"
      secret_id = "776349a1-01de-598d-c871-c5c1820e7827"
    }
  }
}

data "vault_kv_secret_v2" "example" {
  mount = "kv"
  name = "test-secret"
}

resource "aws_instance" "ec2instance" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
  
  tags = {
    Secret = data.vault_kv_secret_v2.example.data["username"]
  }
}