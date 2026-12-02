# Automated End-to-End CI/CD Pipeline on AWS with Terraform, Jenkins & Maven

An automated Continuous Integration and Deployment (CI/CD) pipeline on AWS that provisions cloud infrastructure using Terraform and automatically builds, tests, and packages a Java Maven application via Jenkins upon every GitHub push.

## 🏗 Architecture Diagram

<img width="1408" height="768" alt="image" src="https://github.com/user-attachments/assets/4269d577-2c4d-4d85-b9a8-ee9803f788f1" />


## 🛠 Tech Stack
* **Cloud Provider:** AWS (EC2, VPC, Security Groups)
* **Infrastructure as Code (IaC):** Terraform
* **CI/CD Automation:** Jenkins (Pipeline as Code via `Jenkinsfile`)
* **Build & Testing:** Apache Maven
* **Version Control & Triggers:** Git & GitHub Webhooks

## 📋 Pipeline Stages (`Jenkinsfile`)
1. **Git Checkout:** Automatically triggered via GitHub Webhook to pull the latest source code from the `main` branch.
2. **Maven Unit Test (`mvn test`):** Runs automated unit tests to validate code integrity.
3. **Maven Build & Package (`mvn package`):** Compiles Java source code and packages the application into a deployable `.jar` artifact.
4. **Maven Integration Test (`mvn verify`):** Executes verification checks to ensure build quality before deployment.

## 🚀 How to Run Locally
```bash
git clone https://github.com
cd devops-project
mvn clean verify
```
