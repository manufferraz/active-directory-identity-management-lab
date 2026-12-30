# Active Directory & Identity Management Lab

**A practical IAM project using Windows Server 2025, Active Directory Domain Services, PowerShell, and GitHub.**

This project demonstrates the implementation of a simulated corporate identity environment, focusing on identity administration, group-based access control, permission management, and identity lifecycle processes.

## 1. Project Overview

The lab simulates an organization with four departments: Finance, HR, IT, and Sales.

**Key objectives:**
- Design an Active Directory organizational structure.
- Create and manage users and security groups.
- Implement the AGDLP access control model.
- Configure shared folders and NTFS permissions.
- Perform Joiner, Mover, and Leaver (JML) operations.
- Generate directory inventory and audit evidence using PowerShell.

## 2. Lab Architecture

| Component | Configuration |
|---|---|
| Operating System | Windows Server 2025 |
| Directory Service | Active Directory Domain Services |
| Domain Controller | DC01 |
| Anonymized domain | example.test |
| NetBIOS name | LAB |
| Inventory tool | PowerShell |

**Organizational structure**

```text
Company
+-- Users
|   +-- Finance
|   +-- HR
|   +-- IT
|   +-- Sales
+-- Groups
+-- Workstations
+-- Servers
```

## 3. Identity and Access Management

### AGDLP Model

The lab implements the following access assignment structure:

**Accounts → Global Groups → Domain Local Groups → Permissions**

| Department | Global Group | Domain Local Group |
|---|---|---|
| Finance | GG_Finance_Users | DL_Finance_Modify |
| HR | GG_HR_Users | DL_HR_Modify |
| IT | GG_IT_Users | DL_IT_Modify |
| Sales | GG_Sales_Users | DL_Sales_Modify |

Users are assigned to Global Security Groups, which are members of corresponding Domain Local Security Groups. Resource permissions are assigned to Domain Local Groups rather than individual users.

### NTFS and Shared Folder Permissions

Departmental folders are organized under `C:\CompanyData\`.

| Principal | NTFS Permission |
|---|---|
| Departmental Domain Local Group | Modify |
| Administrators | Full Control |
| SYSTEM | Full Control |
| CREATOR OWNER | Full Control |

Inheritance was disabled on departmental folders to maintain explicit access configurations.

At the share level, Authenticated Users received Change and Read permissions. Departmental restrictions are enforced through NTFS permissions.

## 4. Identity Lifecycle Management

Three JML scenarios were implemented:

| Process | Scenario | Actions |
|---|---|---|
| Joiner | User01 joins Finance | Account creation, OU placement, group assignment |
| Mover | User02 transfers from HR to Finance | OU relocation and group membership update |
| Leaver | User04 leaves Sales | Account disabling and group removal |

These scenarios demonstrate identity provisioning, access modification, and access revocation.

All lifecycle operations were performed manually.

## 5. PowerShell Inventory and Audit

A PowerShell script was developed to collect Active Directory information.

**Script:** `scripts/Export-ADInventory.ps1`

| Evidence File | Information Collected |
|---|---|
| Users.csv | User account inventory |
| Groups.csv | Security groups and memberships |
| OUs.csv | Organizational Unit structure |
| NTFS_Permissions.csv | NTFS access control entries |
| Shares.csv | Shared folder configuration |

Public evidence is available in [`evidence/ad-inventory-public/`](evidence/ad-inventory-public/).

The published CSV files use anonymized account identifiers and domain references. Original inventory exports are excluded from version control.

## 6. Repository Structure

```text
active-directory-identity-management-lab/
|
+-- docs/
|   +-- architecture.md
|   +-- access-control.md
|   +-- identity-lifecycle.md
|   +-- audit-and-evidence.md
|
+-- evidence/
|   +-- ad-inventory-public/
|       +-- Users.csv
|       +-- Groups.csv
|       +-- OUs.csv
|       +-- NTFS_Permissions.csv
|       +-- Shares.csv
|
+-- scripts/
|   +-- Export-ADInventory.ps1
|
+-- README.md
```

## 7. Technologies and Security Concepts

**Technologies**
- Windows Server 2025
- Active Directory Domain Services (AD DS)
- PowerShell
- NTFS Access Control Lists
- Git and GitHub

**IAM and security concepts**
- Identity and Access Management (IAM)
- Active Directory administration
- Security Groups and Group Scopes
- AGDLP
- Role-Based Access Control (RBAC)
- Least Privilege
- Identity Provisioning and Deprovisioning
- Identity Lifecycle Management (JML)
- Access Control and Audit Evidence

## 8. Technical Documentation

Detailed implementation notes:

- [Architecture](docs/architecture.md)
- [Access Control and NTFS Permissions](docs/access-control.md)
- [Identity Lifecycle Management](docs/identity-lifecycle.md)
- [Audit and Evidence](docs/audit-and-evidence.md)

## 9. Scope and Limitations

This is a simulated lab environment developed for practical learning and portfolio demonstration.

The project covers manual identity lifecycle operations, group-based access control, directory inventory, and permission configuration.

It does not represent a production deployment or a fully automated identity governance solution.

---

**Project focus:** Identity and Access Management | Active Directory | Access Control | PowerShell
