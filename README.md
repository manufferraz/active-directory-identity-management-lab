\# Active Directory \& Identity Management Lab



A hands-on cybersecurity project focused on \*\*Identity and Access Management (IAM)\*\*, Active Directory administration, group-based access control, and identity lifecycle management.



The lab demonstrates how organizational identities, security groups, and resource permissions can be structured and managed according to the principles of least privilege and centralized access control.



\## Project Overview



This project implements a simulated corporate Active Directory environment using Windows Server 2025 and Active Directory Domain Services (AD DS).



The environment was designed to represent a small organization with four departments: Finance, HR, IT, and Sales.



The main objectives are to:



\- Design an organizational structure using Organizational Units (OUs).

\- Manage users and security groups.

\- Implement the AGDLP access control model.

\- Configure departmental shared folders and NTFS permissions.

\- Simulate Joiner, Mover, and Leaver (JML) identity lifecycle processes.

\- Collect and validate directory and permission information using PowerShell.



\## Architecture



\*\*Lab environment\*\*



| Component | Configuration |

|---|---|

| Operating System | Windows Server 2025 |

| Directory Service | Active Directory Domain Services |

| Domain Controller | DC01 |

| Documented domain | example.test |

| NetBIOS name | LAB |

| Automation and inventory | PowerShell |



\*\*Organizational structure\*\*



```text

Company

â”œâ”€â”€ Users

â”‚   â”œâ”€â”€ Finance

â”‚   â”œâ”€â”€ HR

â”‚   â”œâ”€â”€ IT

â”‚   â””â”€â”€ Sales

â”œâ”€â”€ Groups

â”œâ”€â”€ Workstations

â””â”€â”€ Servers

```



\## Identity and Access Management



\### AGDLP Implementation



The project uses the AGDLP model to organize access assignments:



\*\*Accounts â†’ Global Groups â†’ Domain Local Groups â†’ Permissions\*\*



Global Security Groups represent departmental membership, while Domain Local Security Groups are assigned permissions to shared resources.



| Department | Global Group | Domain Local Group |

|---|---|---|

| Finance | GG\_Finance\_Users | DL\_Finance\_Modify |

| HR | GG\_HR\_Users | DL\_HR\_Modify |

| IT | GG\_IT\_Users | DL\_IT\_Modify |

| Sales | GG\_Sales\_Users | DL\_Sales\_Modify |



This structure centralizes permission management and avoids assigning departmental resource permissions directly to individual users.



\### NTFS and Shared Folder Permissions



Departmental resources were created under `C:\\CompanyData\\`.



Each departmental folder has its own access configuration:



\- Corresponding Domain Local Security Group: Modify.

\- Administrators: Full Control.

\- SYSTEM: Full Control.

\- CREATOR OWNER: Full Control.



Inheritance was disabled on departmental folders to maintain explicit access configurations.



At the share level, Authenticated Users were granted Change and Read permissions. Departmental restrictions are enforced through NTFS permissions.



\## Identity Lifecycle Management: Joiner, Mover, Leaver



Three identity lifecycle scenarios were implemented and validated.



| Process | Scenario | Actions |

|---|---|---|

| Joiner | User01 joins Finance | Account creation, OU placement, group assignment |

| Mover | User02 transfers from HR to Finance | OU relocation, removal from former group, assignment to new group |

| Leaver | User04 leaves Sales | Account disabling and removal from departmental group |



The scenarios demonstrate identity provisioning, access modification, and access revocation.



These operations were performed manually in the lab.



\## PowerShell Inventory and Audit Evidence



A PowerShell script was developed to collect information from the Active Directory environment.



\*\*Script:\*\* `scripts/Export-ADInventory.ps1`



The inventory includes:



| Evidence | Description |

|---|---|

| Users.csv | User account inventory |

| Groups.csv | Security groups and memberships |

| OUs.csv | Organizational Unit structure |

| NTFS\_Permissions.csv | NTFS access control entries |

| Shares.csv | Shared folder configuration |



Public evidence is available in `evidence/ad-inventory-public/`.



The published inventory uses anonymized account identifiers and domain references. Original exports are excluded from version control.



\## Repository Structure



```text

active-directory-identity-management-lab/

â”‚

â”œâ”€â”€ docs/

â”‚   â”œâ”€â”€ architecture.md

â”‚   â”œâ”€â”€ access-control.md

â”‚   â”œâ”€â”€ identity-lifecycle.md

â”‚   â””â”€â”€ audit-and-evidence.md

â”‚

â”œâ”€â”€ evidence/

â”‚   â””â”€â”€ ad-inventory-public/

â”‚       â”œâ”€â”€ Users.csv

â”‚       â”œâ”€â”€ Groups.csv

â”‚       â”œâ”€â”€ OUs.csv

â”‚       â”œâ”€â”€ NTFS\_Permissions.csv

â”‚       â””â”€â”€ Shares.csv

â”‚

â”œâ”€â”€ scripts/

â”‚   â””â”€â”€ Export-ADInventory.ps1

â”‚

â””â”€â”€ README.md

```



\## Technologies and Concepts



\*\*Technologies\*\*



\- Windows Server 2025

\- Active Directory Domain Services (AD DS)

\- PowerShell

\- NTFS Access Control Lists

\- Git and GitHub



\*\*IAM and security concepts\*\*



\- Identity and Access Management (IAM)

\- Active Directory administration

\- Security Groups and Group Scopes

\- AGDLP

\- Role-Based Access Control (RBAC)

\- Least Privilege

\- Access Provisioning and Deprovisioning

\- Identity Lifecycle Management (JML)

\- Access Control and Audit Evidence



\## Project Scope and Limitations



This is a simulated lab environment designed for practical learning and portfolio demonstration.



The project covers manual identity lifecycle operations, group-based access control, directory inventory, and permission validation.



It does not represent a production deployment or a fully automated identity governance solution.



\## Documentation



Additional technical details are available in the \[`docs/`](docs/) directory:



\- \[Architecture](docs/architecture.md)

\- \[Access Control and NTFS Permissions](docs/access-control.md)

\- \[Identity Lifecycle Management](docs/identity-lifecycle.md)

\- \[Audit and Evidence](docs/audit-and-evidence.md)



\---



\*\*Project focus:\*\* Identity and Access Management Â· Active Directory Â· Access Control Â· PowerShell Â· Security Operations
