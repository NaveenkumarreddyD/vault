# Vault deployment with OpenShift GitOps / ArgoCD

## 1. Replace placeholders

```bash
grep -Rni "CHANGE_ME" .
```

Update GitLab repo URLs and confirm route hosts, storage classes, chart version, and Vault image tag.

## 2. Commit to GitLab

```bash
git add .
git commit -m "Add Vault GitOps deployment"
git push origin master
```

## 3. Apply bootstrap application on drroc4

```bash
oc login https://api.drroc4.<domain>:6443
oc apply -f bootstrap/drroc4-vault-bootstrap.yaml
```

## 4. Watch ArgoCD and Vault pods

```bash
oc get application -n openshift-gitops | grep vault
oc get pods -n vault
oc get route -n vault
```

## 5. Initialize and unseal Vault

Do not commit unseal keys or root token to Git.

```bash
oc exec -n vault vault-0 -- vault operator init
oc exec -n vault vault-0 -- vault operator unseal
oc exec -n vault vault-1 -- vault operator unseal
oc exec -n vault vault-2 -- vault operator unseal
```

## 6. Enable KV v2

```bash
export VAULT_ADDR=https://vault-drroc4.apps.drroc4.lac1.biz
vault login
vault secrets enable -path=secret kv-v2
```

## 7. Next steps for MAS GitOps

Configure Vault Kubernetes auth, create policy/role for ArgoCD repo-server, configure AVP in OpenShift GitOps, and then load MAS secrets.
