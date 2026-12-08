terraform {
  required_providers {
    acxd = { source = "amazon-connect/acxd", 
             version = "1.2.0"
            }
  }
}
provider "acxd" {
    region = "us-east-1"
    workspace_id = var.workspace
}