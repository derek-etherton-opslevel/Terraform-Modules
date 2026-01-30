# comment-service (demo)

Demonstrative Terraform for a fictional **comment-service**, using the [OpsLevel Terraform provider](https://github.com/OpsLevel/terraform-provider-opslevel).

## Contents

- **Team** – `comment-service-team` with members and responsibilities
- **Component** – OpsLevel component `comment-service` (tier, lifecycle, owner, tags)
- **Filter** – Filter used for checks (e.g. by tier)
- **Check** – Example `opslevel_check_repository_integrated` for repo linkage

## Requirements

- Terraform >= 1.7.0
- [OpsLevel provider](https://registry.terraform.io/providers/OpsLevel/opslevel/latest) ~> 1.0

## Usage

1. Set your OpsLevel API token:
   - `export OPSLEVEL_API_TOKEN=your_token`, or
   - Pass `-var="opslevel_api_token=your_token"`, or
   - Use a `terraform.tfvars` (do not commit real tokens).

2. Adjust `data "opslevel_rubric_category"` and `data "opslevel_rubric_level"` filter values to match your OpsLevel account (e.g. category name "Reliability", level "Silver").

3. Run:

   ```bash
   terraform init
   terraform plan
   ```

This is for demonstration only; adapt names, tiers, and filters to your environment.
