\# Audit and Evidence



\## 1. Objective



Document the inventory, validation and evidence collection

activities performed in the Active Directory lab.



\## 2. PowerShell Inventory



A PowerShell script was developed to collect information

from the Active Directory environment.



Script:



`scripts/Export-ADInventory.ps1`



The script exports the following CSV files:



\- Users.csv: user account inventory.

\- Groups.csv: security groups and memberships.

\- OUs.csv: organizational unit structure.

\- NTFS\_Permissions.csv: folder access control entries.

\- Shares.csv: shared folder configuration.



\## 3. Access Control Validation



The inventory was used to review:



\- Global and Domain Local group memberships.

\- Departmental access assignments.

\- NTFS permission entries.

\- Permission inheritance settings.

\- Shared folder configuration.



\## 4. Identity Lifecycle Validation



The JML scenarios were validated through Active Directory

account attributes, organizational unit placement and

group membership.



\## 5. Evidence Repository



Public evidence is stored in:



`evidence/ad-inventory-public/`



The published CSV files use anonymized account identifiers

and domain references.



Original inventory exports are excluded from version control

through `.gitignore`.



\## 6. Tools and Technologies



\- Windows Server 2025

\- Active Directory Domain Services

\- PowerShell

\- Active Directory Users and Computers

\- NTFS Access Control Lists

\- Git and GitHub



\## 7. Limitations



This is a simulated lab environment.



The inventory and validation activities demonstrate

administrative and audit procedures but do not constitute

a production security audit.

