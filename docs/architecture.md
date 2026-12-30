\# Active Directory Architecture



\## 1. Project Overview



This project implements a simulated Active Directory environment

using Windows Server 2025 and Active Directory Domain Services (AD DS).



The lab demonstrates organizational structure, identity management,

group-based access control and centralized administration.



\## 2. Domain Structure



\- Public documentation domain: example.test

\- NetBIOS name: LAB

\- Domain Controller: DC01

\- Directory service: Active Directory Domain Services



\## 3. Organizational Units



The directory structure follows a departmental organization:



Company

├── Users

│   ├── Finance

│   ├── HR

│   ├── IT

│   └── Sales

├── Groups

├── Workstations

└── Servers



\## 4. Identity and Group Management



The lab uses two group scopes:



\- Global Security Groups (GG): represent departmental users.

\- Domain Local Security Groups (DL): grant access to shared resources.



Examples:



\- GG\_Finance\_Users

\- GG\_HR\_Users

\- GG\_IT\_Users

\- GG\_Sales\_Users



Corresponding resource groups:



\- DL\_Finance\_Modify

\- DL\_HR\_Modify

\- DL\_IT\_Modify

\- DL\_Sales\_Modify



\## 5. Access Control Model



The project applies the AGDLP model:



Accounts → Global Groups → Domain Local Groups → Permissions



Users receive access through group membership rather than

individual permissions assigned directly to user accounts.



\## 6. Shared Resources



Departmental folders are organized under:



C:\\CompanyData\\



Each department has an individual shared folder.

NTFS permissions are assigned to its corresponding

Domain Local Security Group.



The Modify permission is used for departmental access,

while administrative and system accounts retain the

permissions required for system operation.



\## 7. Security Principles



The implementation demonstrates:



\- Role-based access through security groups.

\- Least privilege.

\- Separation of departmental resources.

\- Centralized identity administration.

\- Group-based permission management.

