terraform {
  backend "http" {
  }
}

terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.12"
    }
    restapi = {
      source  = "mastercard/restapi"
      version = "~> 1.20"
    }
    time = {
      source  = "hashicorp/time"
      version = "~> 0.13"
    }
  }
}

provider "google" {
  project = var.project_id
}

variable "project_id" {
  description = "Google Project ID"
  type        = string
  sensitive   = true
  default     = "dummy"
}

## Restapi Provider Configuration - used for calling Nebula APIM ##
provider "restapi" {
  uri                  = local.apim_endpoint
  debug                = true
  write_returns_object = true

  headers = {
    Ocp-Apim-Subscription-Key = "dummy"
  }

  oauth_client_credentials {
    oauth_client_id      = var.client_id
    oauth_client_secret  = var.client_secret
    oauth_token_endpoint = local.oauth_token_endpoint
    oauth_scopes         = [local.oauth_scope]
  }
}

### Values were obtained from Public Cloud Foundation APIM Forge Docu
locals {
  oauth_token_endpoint = "https://login.microsoftonline.com/587b6ea1-3db9-4fe1-a9d7-85d4c64ce5cc/oauth2/v2.0/token"
  oauth_scope          = "api://756cf3fc-d33a-4698-92b9-6c7903ac53fd/.default"
  apim_endpoint        = "https://api.nebulafoundation.net"
}

variable "client_id" {
  description = "Azure Second Day Operations Client Id for Public Cloud Foundation API. This is obtained after onboarding to Public Cloud Foundation."
  type        = string
  default     = "dummy"
}

variable "client_secret" {
  description = "Azure Second Day Operations Client Secret for Public Cloud Foundation API. This is obtained after onboarding to Public Cloud Foundation."
  type        = string
  sensitive   = true
  default     = "dummy"
}
## end of Rest Api Provider Configuration ##
