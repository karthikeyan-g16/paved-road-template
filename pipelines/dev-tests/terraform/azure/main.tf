module "log_workspace" {
  source = "https://pkgs.dev.azure.com/INGCDaaS/IngOne/_apis/packaging/feeds/P17031-paved-roads-releases/PyPI/packages/log-workspace/versions/0.6.7/log-workspace.tar.gz/content?archive=tgz"

  name     = "pavedroad-template-test"
  location = "westeurope"
}

# uncomment the following lines to import existing resources when all the terraform state removed manually
# import {
#   to = module.log_workspace.azurerm_resource_group.this[0]
#   id = "/subscriptions/af1ec423-9480-466d-a342-795af3540eb3/resourceGroups/rg-np-ae-p17031-pavedroad"
# }

# import {
#   to = module.log_workspace.azurerm_log_analytics_workspace.this
#   id = "/subscriptions/af1ec423-9480-466d-a342-795af3540eb3/resourceGroups/rg-np-ae-p17031-pavedroad/providers/Microsoft.OperationalInsights/workspaces/log-np-ae-p17031-pavedroad"
# }
