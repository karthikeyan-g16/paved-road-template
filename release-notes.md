# Release Notes

Refer to this documentation for information on our Pipeline Template Releases.

## Latest

You can use `refs/tags/latest` to automatically reference the latest release tag.

However it is highly recommended that you use a fixed version in your important (Non-)Production pipelines.

## Release Tags

### v0.30.16
- Update the default terraform version to '1.14.0'.
- Update the default providers versions for azure: azurerm to 4.54, azapi to 2.7, tls to 4.1, time to 0.13, random to 3.7 in providers-azure.tf.
- Update the default providers versions for gcp: google to 7.12, time to 0.13 in providers-gcp.tf.

### v0.30.15
- Added changes to post-deployments scripts for azure postgresql. Modifications include exporting db variables and replacing single quotes by double quotes in sql commands.

### v0.30.14
- Introduced the AKS Touchmesh Integration Pipeline Template, enabling seamless deployment and management of Touchmesh components on AKS clusters.
- Supported for the following Touchmesh component versions:
  - **SNI Router**: v1.21.6.251
  - **External DNS**: v0.18.0

### v0.30.13
- Added sql query pipeline template

### v0.30.12
- Updated Exchange GCP Creds task

### v0.30.11
- Add Microsoft.Monitor provider to terraform-init stage.

### v0.30.10
- Update the default terraform version to '1.13.0'.
- Add parameter `stageIdentifier` into terraform-deploy.yaml

### v0.30.9
- Enable Custom Environment Variables for Terraform Plan and Apply

### v0.30.8
- Add Storage account blob file upload template

### v0.30.7
- Add Storage account failover template

### v0.30.6
- Added the time provider with version '~> 0.12' in providers-gcp.tf

### v0.30.5
- Added new stage template `pipeline-queue-tag`, which allows you to tag the pipeline with a specific tag. This is useful for scenarios where you want to start a pipeline with multiple runs in parallel, but only allow one run to proceed at a time. The tag is used to identify the pipeline run and ensure that only one run with that tag is active at a time.

### v0.30.4
- Removed support for `LinuxVNext`
- Added `LinuxVNextCloudNP` agents as supported agents for the pipeline templates.

### v0.30.3
- Added parameter `removeEverything` to adhoc-terraform-staterm template to remove all resources in the state file.

### v0.30.2
- added `LinuxVNextCloudNP` and `LinuxVNext` agents as supported agents for terraform-deploy, check-for-existing-resources, terraform-init, terraform-plan and terraform-apply templates.

### v0.30.1
- added adhoc-terraform-statelist pipeline template
- added adhoc-terraform-staterm pipeline template

### v0.30.0
- Updated the default terraform version to '1.11.1'.
- Updated minimum azurerm version to '~> 4.21' in providers-azure.tf.
- Added `additionalInitArguments` optional parameter to terraform-deploy and terraform-init templates.

### 0.29.3
- updated terraform-deploy to enable second day api operations on gcp

### v0.29.2
- added missing cloudProvider input on check-for-existing-resources.yaml

### v0.29.1
- fixed insertProviders functionality under check-for-existing-resources.yaml

### v0.29.0
- The images for Grafana, Mimir, Loki, and Tempo have been upgraded to the latest versions.
- Otel Collector and Gateway also have latest images.
- Cloud monitoring cluster now has sidecar container to load default dashboards in observability.

### v0.28.3
- Removed trigger from adhoc-kubectl.

### v0.28.2
- Added adhoc-kubectl template.

### v0.28.1
- Added `timeoutInMinutes` optional parameter to terraform-apply template.

### v0.28.0
- Add support to GCP Terraform Deployment.
- Add GCP Deployment parameters.
- Set Azure as Default Cloud.

### v0.27.0
- New pipeline template for triggering PostgreSQL Flexible Server Replica Promotion (failover or failback)

### v0.26.0
- Integrate InfraCost to terraform-deploy

### v0.25.0
- Disabling az login output logs
- Update PostgreSQL PostDR Template
- Update Terraform Provider versions and APIM url

### v0.24.1
- New pipeline template option under terraform-init to check for existing azure resources and import them automatically into the state.

### v0.24.0
- New Storage Account Post Deployment Template for setting ACL.

### v0.23.0
- Update observability templates to download App registration secrets in IRG keyvault.

### v0.22.1
- Update the default terraform version to '1.9.8'.

### v0.22.0
- Added Otel Deploy Template.

### v0.21.4
- Update SQL Post Deployment for OIDC Service Connections

### v0.21.3
- Removed trigger line from psql-entra-user-create.

### v0.21.2
- Updated terraform-deploy and fetch-po-creds-from-kv templates to support 'dependsOn' parameter.

### v0.21.1
- Updated DR pipeline to allow adding dependencies as a parameter.

### v0.21.0
- Updated INGTerraformIaC@2 and AzureCLI@2 tasks on existing templates to use the new Azure DevOps Federated Service Connections.
- Affected templates are:
  - dr-deployment-pipeline.yaml
  - k8s-aks-network-policy-deploy.yaml
  - add-secret-to-akv.yaml
  - copy-secret-between-akvs.yaml
  - psql-entra-user-create.yaml
  - failover-group-pipeline.yaml
  - query-sqldb-template.yaml
  - sql-create-user-template.yaml
  - deploy-chaos-mesh.yaml
  - monitoring-cluster.yaml
  - monitoring-gateway.yaml
  - prerequisites.yaml
  - remove-config.yaml
  - terraform-init.yaml
  - terraform-break-lease.yaml
  - terraform-apply.yaml
- For more info on this new type of Service Connection check the [Forge Docs](https://theforge.ing.net/product/42426/documentation/7.240715.10/manual/docfeatures/AzdoFederatedSVC).

### v0.20.1
- Update the default terraform version to '1.5.7'.

### v0.20.0
- Stage names for pipeline template fetch-po-creds-from-kv.yaml now requires an environmentName to make the stage names unique.

### v0.19.2
- Remove trigger in failover group pipeline.

### v0.19.1
- Enabled host encryption.

### v0.19.0
- Added AKS DR Deployment Pipeline Template.

### v0.18.0
- Added additional new parameters **additionalApplyArguments** and **additionalPlanArguments**.
  - **additionalApplyArguments** is an optional parameter that can be use to specify Apply options.
  - **additionalPlanArguments** is an optional parameter that can be use to specify Plan options.

### v0.17.2
- Updated the minimum required version for Azurerm provider to 3.75 to match AKS Overlay required version.

### v0.17.1
- New templates for observability paved roads migration to AKS overlay.

### v0.17.0
- Added Azure SQL Server Failover Group Template.
- Updated Azure SQL Server Create User Template.

### v0.16.0
- Added observability paved road deployment templates.
- Created **psql-entra-user-create.yaml** to facilitate the streamlined creation of Entra Users for PostgreSQL, allowing consumers to specify access privileges (read-only or read-write) during pipeline initiation.

### v0.15.1
- Added two post-deployment templates for akv, allowing users to add and move secrets between vaults.

### v0.14.1
- Updated **sql-create-user-template.yaml** to hide sensitive credentials from appearing on pipeline logs.

### v0.14.0
- Added a new feature for supplying a **providers.tf** for deployments when it doesn't exist.

### v0.13.0
- Removed the upload of the plan artifact (this might expose secrets) and the validate stage which was obsolete.

### v0.12.3
- Fixed a bug when destroying resources without a variable file and/or when switching modules.

### v0.12.2
- No functionality or code change from last version v0.12.1.
- Repo has just been mirrored to other CDaaS Organizations.
- This tag is created so v0.12.2 will be available on mirrored repos.

### v0.12.1
- Added condition to apply and validation templates

### v0.12.0
- Updated the *Terraform Deploy* Pipeline template to support both *Apply and Destroy* operations. Dedicated Pipeline Template for Terraform Destroy is now removed.
- Refer to [how-to-upgrade-to-v0.12.0](docs/how-to-upgrade-to-v0.12.0) for information on how to upgrade.

### v0.11.1
- Added SubscriptionID as a required input variable to address changes in "default subscription" behavior.

### v0.11.0
- Added temporary fix for "az login" behavior change to automatically set the target subscription for deployment/decommission.

### v0.10.2
- Added post deployment templates.

### v0.10.0
- Modified sa input parameter names.
- Upgraded INGTerraformIaC Task from v1 to v2. Requires usage of environment as workspace.

### v0.9.0
- Cleaned up variables and unnecessary parameters.

### v0.8.0
- Added support for automated RBAC operation for AKS Paved Road.
- Supports v0.8.0 of Paved Roads.

### v0.1.0
- Initial version supporting v0.1.0 of paved roads.
