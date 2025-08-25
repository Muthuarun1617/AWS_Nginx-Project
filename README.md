<h1 align="center">🌐 Terraform AWS Infrastructure 🚀 | Nginx Reverse Proxy</h1>

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-v1.x-623CE4?logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/AWS-Cloud-orange?logo=amazonaws&logoColor=white" />
  <img src="https://img.shields.io/badge/Nginx-Reverse%20Proxy-green?logo=nginx&logoColor=white" />
  <img src="https://img.shields.io/badge/IaC-Terraform-blue" />
  <img src="https://img.shields.io/badge/License-MIT-yellow" />
</p>

<p align="center">
  Provision scalable AWS infrastructure with Terraform and deploy Nginx as a reverse proxy 🌍
</p>

---

## 📖 Overview
This project provisions a **scalable AWS infrastructure** using **Terraform** and sets up **Nginx as a reverse proxy** on an EC2 instance.  

✨ Highlights:
- 🏗️ **VPC, Subnets, Route Tables, Security Groups**  
- ⚡ **Elastic Load Balancer (LB)**  
- 💻 **EC2 instance(s) with Nginx**  
- 🔒 **Customizable firewall rules**  
- ⚙️ **Infrastructure variables for flexibility**  

By default, Nginx proxies traffic to **Google.com** 🌍, but you can easily change it.

---

## 🏛️ Architecture
```mermaid
graph TD
    A[🌍 Internet] --> B[⚖️ Load Balancer]
    B --> C[💻 EC2 Instance]
    C --> D[🟢 Nginx Reverse Proxy]
    D --> E[🌐 Target Website]
```

---

## 📂 Project Structure
```
.
├── 📦 vpc.tf              → 🌐 VPC, subnets & routing  
├── 💻 ec2.tf              → EC2 instance definition  
├── ⚖️ lb.tf               → Load Balancer setup  
├── 🛡️ security.tf         → Security groups & firewall rules  
├── 🔧 provider.tf         → AWS provider configuration  
├── ⚙️ variables.tf        → Input variables  
├── 📝 terraform.tfvars    → Custom variable values  
├── 📌 terraform.tfstate   → ⚠️ State file (DO NOT COMMIT)  
├── 🟢 nginx_setup.sh      → Bash script to install & configure Nginx  
```

---

## ⚡ Quick Start

### 1️⃣ Clone the repo
```bash
git clone https://github.com/your-username/terraform-aws-nginx.git
cd terraform-aws-nginx
```

### 2️⃣ Initialize Terraform
```bash
terraform init
```

### 3️⃣ Preview infrastructure
```bash
terraform plan
```

### 4️⃣ Deploy 🚀
```bash
terraform apply -auto-approve
```

### 5️⃣ Destroy when done 💣
```bash
terraform destroy -auto-approve
```

---

## ⚙️ Customization
- 🔄 Change **proxy target** in `nginx_setup.sh`:
  ```bash
  proxy_pass http://www.google.com;
  ```
  👉 Replace `www.google.com` with your own API or backend service.

- 🖥 Modify **instance type, VPC CIDR, LB settings** in `terraform.tfvars`.

---

## 🔒 Security Best Practices
✔️ Use **AWS IAM roles** instead of hardcoding credentials.  
✔️ Store secrets in **AWS Secrets Manager / SSM Parameter Store**.  
✔️ Limit inbound traffic with **strict Security Group rules**.  

---

## 📸 Demo / Screenshots
_Add your AWS console screenshots or Nginx response screenshots here for more flair 🎨_

---

## 🤝 Contributing
Contributions are welcome!  

1. 🍴 Fork the repo  
2. 🌿 Create a new branch (`feature/my-feature`)  
3. 💾 Commit your changes  
4. 🚀 Push the branch  
5. 🔀 Open a Pull Request  

---

## 📜 License
MIT License © 2025 – Feel free to use, modify, and distribute!  

---

<p align="center">⭐ If you like this project, give it a star on GitHub! ⭐</p>
