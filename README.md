# Workload infrastructure template

Use this template for an application repository. Keep source code and deployment declarations together. Run `make check` with OpenTofu 1.13.13, Git and Python 3. Initial setup downloads a public module pinned by commit. All three roots produce metadata only. No AWS provider, remote state or credentials are required.

## Before introducing resources

1. Replace the example application, owner, cost center and classification. Pin the module to a reviewed version.
2. Assign independent remote backends with locking and independent OIDC roles per environment. Set provider allowed_account_ids from trusted configuration.
3. Replace the resource-free assertion with a separately trusted [plan policy check](https://github.com/OpenProjectX/platform-policies). Keep real plans on protected runners and out of public logs.
4. Promote reviewed changes through DEV, UAT and PROD. Apply only the reviewed saved plan in a dedicated trusted job. Separate approvals for production and destructive changes.
