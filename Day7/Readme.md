# Vault Notes For Terraform (Day7)

## 1) Secret engines and mount paths
- Vault supports multiple secret engines, for example KV.
- Each enabled engine is mounted at a path, for example kv/ or secret/.
- A secret is written under a path inside that mount with key-value data.

## 2) KV v2 path behavior
- For KV v2, API paths include data and metadata segments.
- Read and write usually target: kv/data/<path>
- List usually targets: kv/metadata/<path>
- Policies must match these API paths.

## 3) Policies (ACL)
- Policies define capabilities on paths.
- They can be created from UI, CLI, or API.
- Prefer least privilege. Avoid broad wildcard access in real environments.

Example policy for KV v2 at mount kv/:

path "kv/data/*" {
    capabilities = ["create", "read", "update", "delete"]
}

path "kv/metadata/*" {
    capabilities = ["list", "read"]
}

## 4) AppRole authentication
- Vault supports many auth methods: AppRole, JWT, Userpass, OIDC, and more.
- AppRole uses two values for login:
    - role_id: identifier for the role (read from the role)
    - secret_id: generated credential for that role
- Login endpoint: auth/approle/login
- Successful login returns a client token used by the application.

## 5) AppRole lifecycle details
- role_id is tied to the role and usually stable.
- secret_id is generated and can rotate.
- secret_id can expire or be limited by number of uses, based on role config.
- If secret_id is expired or wrong, login fails with invalid role or secret ID.

## 6) Terraform usage
- Terraform Vault provider can authenticate with AppRole by passing role_id and secret_id.
- Terraform then uses the returned Vault token to read secrets.
- Keep role_id and especially secret_id out of source control.

