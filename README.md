# Scalable Internship Management System — Cloud Database

## Objective
Implement a scalable database to manage intern applications and records, using AWS RDS with a read replica for improved read performance.

## Architecture

```
                     ┌─────────────────────────┐
                     │   Application / Client    │
                     └────────────┬──────────────┘
                                  │
                    ┌─────────────┴─────────────┐
                    │                             │
            (writes)▼                             ▼(reads)
        ┌──────────────────────┐      ┌──────────────────────────┐
        │  Primary RDS MySQL    │─────▶│   Read Replica            │
        │  internship-db        │ sync │   internship-db-replica   │
        │  db.t3.micro           │      │   db.t3.micro              │
        └──────────────────────┘      └──────────────────────────┘
```

- **Engine:** MySQL 8.4 (AWS RDS)
- **Primary instance:** handles all writes (INSERT/UPDATE/DELETE) and reads
- **Read replica:** asynchronously replicates from the primary; used to offload read-heavy queries and improve scalability
- **Security:** access restricted via security group to a specific IP on port 3306

## What was built

1. **Primary MySQL RDS instance** (`internship-db`)
   - Free-tier eligible (`db.t3.micro`, 20 GiB storage)
   - Publicly accessible (for development/testing access)
   - Protected by a dedicated security group allowing MySQL (3306) only from an authorized IP

2. **Database schema and data migration**
   - Database: `internship_management`
   - Table: `interns` (id, name, email, status, applied_date)
   - Mock dataset of 5 intern application records loaded via `migration.sql`

3. **Read replica** (`internship-db-replica`)
   - Created from the primary instance to demonstrate horizontal read scaling
   - Same instance class as primary, publicly accessible for verification

4. **Infrastructure as Code (Terraform)**
   - `main.tf` — defines the security group, primary RDS instance, and read replica
   - `variables.tf` — configurable inputs (instance class, engine version, credentials, etc.)
   - `outputs.tf` — exposes connection endpoints after apply
   - `terraform.tfvars.example` — template for local variable values (secrets excluded)

## How to use the Terraform code

> Note: The infrastructure described here was originally created manually via the AWS Console for learning purposes, then codified into Terraform below so it can be reproducibly deployed or torn down.

1. Install [Terraform](https://developer.hashicorp.com/terraform/downloads)
2. Copy the example variables file:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```
3. Fill in `terraform.tfvars` with your actual DB password and IP address
4. Initialize and apply:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```
5. Terraform will output the primary and replica endpoints

## Migrating data manually (if not using Terraform)

Connect using the MySQL client or MySQL Shell:

```bash
mysqlsh admin@<your-endpoint>:3306
```

Then run the migration script:

```sql
source migration.sql;
```

Or from the shell after connecting:

```sql
\sql
\source migration.sql
```

## Tech stack

- AWS RDS (MySQL 8.4)
- Terraform (Infrastructure as Code)
- MySQL Shell (client)

## Author

Kalsoom — Cloud Engineering Internship Project
