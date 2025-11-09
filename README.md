# 🚀 DevOps Practice

## Table of Contents

* [Overview](#overview)
* [Purpose](#purpose)
* [Application Source](#application-source)
* [Tech Stack](#tech-stack)
* [Deployment Architecture](#deployment-architecture)
* [CI/CD Pipeline Overview](#cicd-pipeline-overview)
* [How to Reproduce / Run](#how-to-reproduce--run)
* [Troubleshooting](#troubleshooting)
* [Results & Key Learnings](#results--key-learnings)
* [Future Improvements](#future-improvements)
* [Project Metadata](#project-metadata)
* [Contributing](#contributing)


---

## 🧾 Overview

**Project name:** `DevOps Practice`

`DevOps Practice` is a hands-on project that demonstrates a full DevOps lifecycle for deploying a basic **.NET** web application to **Azure App Service**. The focus is on practicing CI/CD with **Azure DevOps**, provisioning infrastructure via **Terraform**, and automating build/deploy stages.

---

## 🎯 Purpose

To deploy a simple web app while exercising the full scope of DevOps activities: **Infrastructure as Code (IaC)**, **CI/CD**, basic DevSecOps considerations, and the automated release flow — all using Azure DevOps and Azure Cloud.

---

## 📦 Application Source

The repository uses a **sample open-source .NET web application** as the application codebase. Replace or extend this with your own app as needed.

---

## 🧩 Tech Stack

| Category               | Tools / Technologies |
| ---------------------- | -------------------- |
| Application            | .NET (sample app)    |
| Version Control        | Azure Repos          |
| CI/CD                  | Azure Pipelines      |
| Infrastructure as Code | Terraform            |
| Cloud Provider         | Microsoft Azure      |
| Deployment Target      | Azure App Service    |

---

## 🏗️ Deployment Architecture

A simple flow for the demo project:

Azure Repos (code) → Azure Pipelines (multi-stage) → Terraform (IaC) → Azure App Service


You can expand this to include additional resources such as Application Insights, Storage Accounts, Key Vault, and Service Plan resources as needed.

---

## 🔄 CI/CD Pipeline Overview

**Environment:** Single environment (one stage) for demonstration.

**Pipeline stages:**

1. **Terraform** — provision required Azure resources (App Service, App Plan, Storage for state if used, resource group, etc.).
2. **Build and Package** — restore, build, run unit tests (if present), and publish/artifact the .NET app.
3. **Deploy** — deploy the packaged artifact to the Azure App Service.



## ⚙️ How to Reproduce / Run

Follow these steps to reproduce the deployment in your own Azure DevOps and Azure subscription.

### Prerequisites

* Azure subscription with permissions to create resources.
* Azure DevOps organization and project.
* An Azure DevOps **Service Connection** configured (e.g., `ADO-Connection`) with contributor permissions to the target subscription.
* Terraform installed locally (if running locally) or allow the pipeline to run Terraform.

### Steps — quick start

**Fork / Clone repo**

```bash
git clone https://kiransinghmann@dev.azure.com/kiransinghmann/DevOps%20Practice/_git/DevOps%20Practice
cd DevOps%20Practice
```


---

## 🛠 Troubleshooting

**1. Azure resource provider / registration issues**
If your Terraform or ARM deployment fails with vague Azure errors (for example, resources failing with messages that do not clearly state the cause), check whether the required **resource providers** are registered:

```bash
# Check provider registration
az provider show --namespace Microsoft.Storage

# Register provider if not registered
az provider register --namespace Microsoft.Storage
```

Sometimes Azure returns unclear errors when a provider required by the resource is not registered in the subscription — this was the root cause encountered during this project (storage account registration issue). Registering the provider or ensuring the storage account/resource exists fixed the problem.

**2. Terraform backend / state issues**

* Ensure the storage account name is unique globally.
* Ensure the storage container exists and the service principal used by the pipeline has access to it.
* If you switch backend config, re-run `terraform init` with the correct backend parameters.


---

## ✅ Results & Key Learnings

* **Deployment:** Successfully deployed a .NET web app to **Azure App Service** using **Azure DevOps**.
* **IaC:** Implemented Terraform to manage Azure resources and state.
* **Troubleshooting:** Encountered a confusing Azure error that did not clearly show the problem — the root cause was that a **required storage account/resource provider was not registered**. Debugging required manual investigation and verification of resource providers and backend storage.
* **Skills gained:** Practical experience with Terraform + Azure, pipeline design and multi-stage flows, dealing with Azure platform quirks and permissions.


---

## 🚧 Future Improvements

* Implement multi-environment pipelines (Dev → Test → Prod) with approvals and gates.
* Add static code analysis (SonarCloud) and security scanning (Snyk, Trivy) into the pipeline.
* Add automated tests (unit, integration) and fail pipeline on regression.
* Use Azure Key Vault for secrets and integrate it into the pipeline.
* Implement a CI/CD release dashboard and monitoring (Azure Monitor / Application Insights).

---

## 🏷 Project Metadata

* **Project:** DevOps Practice
* **Status:** Completed
* **Primary Tools:** Azure DevOps, Terraform, Azure Cloud, .NET


---

## 🤝 Contributing

Contributions, suggestions, and improvements are welcome. Please open issues or pull requests in this repository. Consider adding small, well-documented changes and tests where appropriate.




