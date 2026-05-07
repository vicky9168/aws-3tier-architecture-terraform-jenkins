# 🚀 AWS 3-Tier Architecture with Terraform + Jenkins

This project demonstrates how to deploy a **3-tier architecture on AWS** using **Terraform**, with **CI/CD automation via Jenkins**, and hosting a **Hotstar front-end clone** on Apache behind an **Application Load Balancer (ALB)**.

---

## 📌 What This Project Includes

* 🌐 **Web Layer** – EC2 (Apache) hosting Hotstar Clone
* ⚙️ **App Layer** – Private EC2 instances
* 🗄️ **DB Layer** – Amazon RDS (MySQL)
* 🔁 **Load Balancer** – ALB for traffic distribution
* 🔐 **Security** – Security Groups for each layer
* 📦 **Storage** – S3 Bucket
* 🔧 **CI/CD** – Jenkins Pipeline for Terraform automation

---

## 📌 Prerequisites

Before running this project, first install:

* Jenkins
* Terraform
* Git
* Java 21

All installation commands are available in:

`jenkins_tf.sh`


## 🛠️ Tech Stack

* Terraform (IaC)
* AWS (EC2, VPC, ALB, RDS, S3)
* Jenkins
* Apache (HTTP Server)
* Linux (Amazon Linux 2023)

---

## 📂 Project Structure

```
terraform-3tier-project/
│
├── main.tf
├── variables.tf
├── terraform.tfvars
├── provider.tf
├── outputs.tf
├── apache.sh
├── Jenkinsfile

```

---

## 📌 terraform.tfvars

The `terraform.tfvars` file contains environment-specific values used by Terraform.

### Variables Used

- aws_region
- vpc_cidr
- ami_id
- instance_type
- key_name
- db_username
- db_password
- bucket_name

> ⚠️ Note:
>
> The `terraform.tfvars` file is excluded using `.gitignore` to avoid exposing sensitive information such as database passwords and environment configurations on GitHub.

---

## 🌐 Access the Application

After deployment, Terraform outputs:

```
lb_dns_name = <ALB-DNS>
```

Open in browser:

```
http://<ALB-DNS>
```

---

## 🎯 Key Highlights

* End-to-end AWS infrastructure using Terraform
* Automated deployment with Jenkins
* Real-world 3-tier architecture setup
* Static website hosted behind Load Balancer
* Infrastructure as Code (IaC) implementation
* CI/CD pipeline automation using Jenkins

---
