module "network" {
  source = "../../modules/network"

  project_id   = var.project_id
  region       = var.region
  network_name = "paypal-prod-vpc"

  subnets = {
    payments-subnet = {
      cidr          = "10.10.0.0/20"
      pods_cidr     = "10.20.0.0/16"
      services_cidr = "10.30.0.0/20"
    }
    general-subnet = {
      cidr          = "10.11.0.0/20"
      pods_cidr     = "10.21.0.0/16"
      services_cidr = "10.31.0.0/20"
    }
    analytics-subnet = {
      cidr          = "10.12.0.0/20"
      pods_cidr     = "10.22.0.0/16"
      services_cidr = "10.32.0.0/20"
    }
  }
}
