# Overview

This Repo contains sample pipeline templates for common Paved Roads operations.

## Main Templates for Deployment

1. **terraform-deploy.yaml** - A pipeline template which you can use to deploy or destroy your terraform environment. While this template can also be used for generic Terraform deployment, this pipeline is primarily used for Paved Road specific consumption.

1. **terraform-break-lease.yaml** - Use this Pipeline Template to remove state locks in your terraform deployment where states are stored as TerraformIaC Workspaces implemented by CDaaS.

## How to use

You can consume the templates using `repositories` on your pipeline.

Be sure to check the [latest releases](./release-notes.md) to properly fill the value of `ref`.

After that you can use `template` to reference a file from this repo.

```yaml
resources:
  repositories:
    - repository: paved-road-templates
      type: git
      name: IngOne/P17031-paved-road-templates
      ref: refs/tags/<update-me>

stages:
  - template: templates/<path-to-template>.yaml@paved-road-templates
    parameters:
      [...]
```
