# How to Upgrade to v0.30.16
This documentation shall be used as a guide for upgrading your Terraform Deployment Pipelines to v0.30.16

This guide is applicable to you if you are using a lower version of one of the following Pipeline templates:
- terraform-deploy.yaml
- terraform-destroy.yaml
Do take note that if you are coming from a much lower version, some other changes may be required from the intermediate versions (e.g. Addition of subscriptionId as input variable from v0.30.15, etc)
This guide is not applicable for all other Pipeline templates aside from the one mentioned above.

```
## Sample Pipeline referencing our Pipeline Templates
resources:
  repositories:
    - repository: paved-road-templates
      type: git
      name: IngOne/P17031-paved-road-templates
      ref: refs/tags/v0.30.15 ##or below

stages:
- template: templates/terraform-deploy.yaml@paved-road-templates
...
- template: templates/terraform-deploy.yaml@paved-road-templates

```

## Upgrading terraform-deploy.yaml to v0.30.16
1. On your pipeline configuration which uses the terraform-deploy.yaml pipeline template, update the reference version to v0.30.16
2. Optionally add the following input parameter to your terraform-deploy.yaml stage. Leaving this unspecified sets the value to its default value "Apply".
   - **action:** The terraform operation to be applied. Supported values are:
      1. Apply - Apply the resources specified in the Terraform Configuration
      2. Destroy - Decomission the resources stored in the state file

Here is a sample terraform-deploy.yaml usage for v0.30.16
```
resources:
  repositories:
    - repository: paved-road-templates
      type: git
      name: IngOne/P17031-paved-road-templates
      ref: refs/tags/v0.30.16

stages:
- template: templates/terraform-deploy.yaml@paved-road-templates
  parameters:
    action: 'Apply'
    serviceConnection: ${{ parameters.serviceConnection }}
    environmentName: ${{ parameters.environmentName }}
    subscriptionId: ${{ parameters.subscriptionId }}
    sourceDir: ${{ parameters.sourceDir }}
    variableFile: ${{ parameters.variableFile }}
    agentPool: ${{ parameters.agentPool }}
    IRGKeyVaultServiceConnection: ${{ parameters.IRGKeyVaultServiceConnection }}
    IRGKeyVault: ${{ parameters.IRGKeyVault }}
```

## Upgrading terraform-destroy.yaml to v0.30.16
- The terraform-destroy.yaml has been removed from our Pipeline templates offering. For destroy operations, kindly reuse the terraform-deploy.yaml pipeline template as this now supports both "Apply" and "Destroy" option.
- Here is a sample terraform destroy pipeline using our terraform-deploy.yaml template:

```
resources:
  repositories:
    - repository: paved-road-templates
      type: git
      name: IngOne/P17031-paved-road-templates
      ref: refs/tags/v0.30.16
stages:
- template: templates/terraform-deploy.yaml@paved-road-templates
  parameters:
    action: 'Destroy'
    serviceConnection: ${{ parameters.serviceConnection }}
    environmentName: ${{ parameters.environmentName }}
    subscriptionId: ${{ parameters.subscriptionId }}
    sourceDir: ${{ parameters.sourceDir }}
    variableFile: ${{ parameters.variableFile }}
    agentPool: ${{ parameters.agentPool }}
    IRGKeyVaultServiceConnection: ${{ parameters.IRGKeyVaultServiceConnection }}
    IRGKeyVault: ${{ parameters.IRGKeyVault }}
```

## Others
- There are no changes with the other pipeline templates. There is no need to update their reference version.
