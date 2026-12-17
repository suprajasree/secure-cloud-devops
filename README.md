# Secure Cloud DevOps

A hands-on DevOps portfolio project demonstrating a Python Flask application, Docker containerization, GitHub Actions CI/CD, Trivy vulnerability scanning, and Terraform-managed AWS infrastructure.

## 1. Application

The Flask application provides:

- `/` – Application information.
- `/health` – Application health-check endpoint.

### Run locally

```bash
python -m venv .venv
```

Windows PowerShell:

```powershell
.\.venv\Scripts\Activate.ps1
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Start the application:

```bash
python -m flask --app app.main run --host 127.0.0.1 --port 5000
```

Run automated tests:

```bash
python -m pytest -v
```

## 2. Docker

Build the Docker image:

```bash
docker build -t secure-cloud-devops:v1 .
```

Run the container:

```bash
docker run -d --name secure-cloud-container -p 8080:5000 secure-cloud-devops:v1
```

Test the health endpoint:

```text
http://127.0.0.1:8080/health
```

The application runs inside a Docker container using Gunicorn.

## 3. CI/CD with GitHub Actions

The GitHub Actions workflow automates:

1. Repository checkout.
2. Python environment setup.
3. Dependency installation.
4. Automated pytest execution.
5. Docker image build.
6. Trivy container image vulnerability scanning.

The workflow has been executed successfully on GitHub Actions.

## 4. Container Security with Trivy

Trivy is integrated into the GitHub Actions pipeline to scan the Docker image for:

- Operating system vulnerabilities.
- Application library vulnerabilities.
- High and critical severity findings.

The current workflow reports vulnerabilities but does not fail the pipeline solely because findings exist (`exit-code: '0'`).

## 5. AWS Infrastructure with Terraform

Terraform configuration covers:

- Custom AWS VPC (`10.0.0.0/16`).
- Public subnet (`10.0.1.0/24`).
- Internet Gateway.
- Public route table and association.
- Application security group.
- Amazon Linux 2023 EC2 instance configuration.
- Encrypted 8 GB gp3 root volume.

The VPC, subnet, Internet Gateway, route table, route table association, and security group already exist in AWS and are managed through Terraform state.

## 6. Secure EC2 Administration with AWS Systems Manager

The Terraform configuration includes:

- IAM role for EC2.
- `AmazonSSMManagedInstanceCore` managed policy attachment.
- IAM instance profile.
- AWS Systems Manager Session Manager configuration.
- Removal of inbound SSH access in the desired security group configuration.
- HTTP access on port 80 for the Flask application.

The EC2 instance and its IAM resources are planned but have not been created. The security group change removing SSH is also planned but has not been applied. Therefore, Session Manager access has not yet been tested on a deployed instance.

## 7. Automated EC2 Deployment Configuration

The `user_data.sh` script is configured to:

1. Install Docker and Git.
2. Enable and start Docker.
3. Clone the GitHub repository.
4. Build the Docker image.
5. Run the Flask application on port 80.

This deployment script has been prepared as part of the Terraform configuration. It has not been executed on an EC2 instance.

## 8. Infrastructure Validation and Cost Safety

The Terraform configuration has passed:

```bash
terraform fmt -recursive
terraform validate
terraform plan
```

The latest execution plan shows:

- 4 resources to add.
- 1 resource to change.
- 0 resources to destroy.

The plan was reviewed but not applied. EC2 deployment has intentionally been deferred to avoid additional AWS charges.

## 9. Architecture Diagram

The following diagram illustrates the CI/CD pipeline and planned AWS infrastructure.

![Secure Cloud DevOps Architecture](architecture.png)

Editable Mermaid source: [architecture.mmd](architecture.mmd).

## 10. Future Enhancements

- Kubernetes deployment.
- Prometheus monitoring.
- Grafana dashboards.
- Further infrastructure and security automation.

## Technologies Used

- Python
- Flask
- Pytest
- Docker
- Git and GitHub
- GitHub Actions
- Trivy
- Terraform
- AWS VPC, EC2, IAM and Systems Manager
