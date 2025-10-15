# Terraform Azure Blob Storage Project

This repository contains Terraform configuration files to create and manage Azure Blob Storage resources.

---

## **Project Structure**

| File | Description |
|------|-------------|
| `main.tf` | Main Terraform configuration defining resources. |
| `variables.tf` | Declares variables used in the Terraform configuration. |
| `outputs.tf` | Defines outputs to display after deployment. |
| `terraform.tfvars` | Provides values for the variables (should not contain secrets). |

**Ignored files** (not pushed to GitHub):

- `.terraform/` – provider binaries  
- `terraform.tfstate` & `terraform.tfstate.backup` – Terraform state files  
- Override files or crash logs  

---

## **Prerequisites**

- [Terraform](https://www.terraform.io/downloads.html) installed (v1.x or higher recommended)  
- Azure account with permissions to create storage resources  
- Azure CLI configured (`az login`)  

---

## **Setup & Usage**

1. **Initialize Terraform**

```bash
terraform init
````

2. **Preview the changes**

```bash
terraform plan
```

3. **Apply the configuration**

```bash
terraform apply
```

4. **Destroy resources (optional)**

```bash
terraform destroy
```

---

## **Notes**

* Do **not commit sensitive information** (like secrets or credentials) to the repo.
* The `.terraform/` folder is excluded; Terraform will download providers automatically using `terraform init`.
* State files (`.tfstate`) are local and contain sensitive info. Manage them carefully or use remote state storage (e.g., Azure Storage Account).

---

## **License**

This project is open-source and free to use under the MIT License.

```
https://github.com/Karthikn-VR/terraform-blob-storage
