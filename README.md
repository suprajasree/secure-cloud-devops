# Secure Cloud-Native CI/CD Demo

A hands-on DevOps portfolio project. The application will be extended with CI/CD,
container security scanning, Terraform-managed AWS infrastructure, Kubernetes
deployment, and monitoring.

## Phase 1: Run locally

Create and activate a virtual environment, then install dependencies:

```bash
python -m venv .venv
# Windows PowerShell:
.\\.venv\\Scripts\\Activate.ps1
# macOS/Linux:
source .venv/bin/activate

pip install -r requirements.txt
```

Start the application:

```bash
python -m app.main
```

Open:

* http://127.0.0.1:5000/
* http://127.0.0.1:5000/health

Run tests in another terminal:

```bash
pytest -v
```

## Phase 2 preview: Docker

```bash
docker build -t secure-cloud-devops:1.0 .
docker run --rm -p 5000:5000 secure-cloud-devops:1.0
```

Then visit http://127.0.0.1:5000/health.

## Project status

* \[x] Flask application and health endpoint
* \[x] Automated endpoint tests
* \[x] Initial Dockerfile
* \[ ] GitHub repository and CI workflow
* \[ ] Trivy image scanning
* \[ ] Terraform AWS infrastructure
* \[ ] Kubernetes deployment
* \[ ] Prometheus and Grafana monitoring

Only mark phases complete after running and verifying them.





\## AWS Infrastructure with Terraform



The project includes Terraform configuration to provision:



\- Custom AWS VPC (10.0.0.0/16)

\- Public subnet (10.0.1.0/24)

\- Internet Gateway

\- Public route table

\- Security group with restricted SSH access

\- EC2 instance configuration (Amazon Linux 2023)

\- Encrypted 8 GB gp3 root volume



\## Automated Application Deployment



An EC2 user-data script is configured to:



1\. Install Docker and Git.

2\. Enable and start Docker.

3\. Clone the application repository.

4\. Build the Docker image.

5\. Run the Flask application on port 80.



\## Infrastructure Safety



Terraform configuration has been validated and reviewed using

`terraform plan`. EC2 deployment has intentionally not been

executed.


### Secure EC2 Access with AWS Systems Manager

The infrastructure configuration includes:

- IAM role for EC2 with the `AmazonSSMManagedInstanceCore` managed policy.
- IAM instance profile to associate the role with the EC2 instance.
- AWS Systems Manager Session Manager for remote instance administration.
- No inbound SSH access (port 22 removed).
- HTTP access on port 80 for the Flask application.

**Security benefit:** Remote administration is designed to use AWS Systems Manager instead of exposing SSH access through the security group.


\## Architecture Diagram



The following diagram illustrates the CI/CD pipeline and planned AWS infrastructure.



```mermaid

flowchart TD

&#x20;   A\[GitHub Repository] --> B\[GitHub Actions CI]

&#x20;   B --> C\[Python Tests]

&#x20;   B --> D\[Docker Build]

&#x20;   D --> E\[Trivy Security Scan]



&#x20;   F\[Terraform] --> G\[AWS VPC]

&#x20;   G --> H\[Public Subnet]

&#x20;   H --> I\[Security Group]

&#x20;   I --> J\[EC2 Instance - Planned]

&#x20;   J --> K\[Docker Container]

&#x20;   K --> L\[Flask Application]

