# tflint-ignore-file: terraform_required_version

module "gcp_network" {
  source = "https://pkgs.dev.azure.com/INGCDaaS/IngOne/_apis/packaging/feeds/P17031-paved-roads-releases/PyPI/packages/gcp-network-dev/versions/0.6.6-202512151/gcp-network-dev.tar.gz/content?archive=tgz"

  name                 = "pavedroad"
  location             = "europe-west3"
  oidc_service_account = "P17031-Federated-NonProd"
  subnetworks = [
    {
      name                  = "subnetwork"
      primary_ip_cidr_range = "172.16.0.0/17"
    }
  ]
}

output "vpc_network_name" {
  description = "The name of the VPC network."
  value       = module.gcp_network.vpc_network.name
}
