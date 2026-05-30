# platform-vault-gitops

Deploys HashiCorp Vault to OpenShift using ArgoCD and the official HashiCorp Vault Helm chart.

Model:
- One branch: master
- Shared template: charts/vault-app
- Environment values: envs/drroc4 and envs/roc4
- Bootstrap apps: bootstrap/*.yaml

Recommended path for MAS GitOps secret backend integration:
1. Deploy Vault.
2. Initialize/unseal Vault.
3. Enable KV v2.
4. Configure Vault Kubernetes auth for ArgoCD repo-server.
5. Configure ArgoCD Vault Plugin.
6. Load MAS secrets into Vault.
