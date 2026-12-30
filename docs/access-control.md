\# Access Control and NTFS Permissions



\## 1. Objective



Implement departmental access control using Active Directory

security groups and NTFS permissions.



The objective is to ensure that users access only the

resources required by their department.



\## 2. AGDLP Implementation



The lab follows the AGDLP model:



Accounts → Global Groups → Domain Local Groups → Permissions



Group structure:



| Department | Global Group | Domain Local Group |

|---|---|---|

| Finance | GG\_Finance\_Users | DL\_Finance\_Modify |

| HR | GG\_HR\_Users | DL\_HR\_Modify |

| IT | GG\_IT\_Users | DL\_IT\_Modify |

| Sales | GG\_Sales\_Users | DL\_Sales\_Modify |



Users are members of Global Security Groups.

Global Groups are members of corresponding Domain Local

Security Groups.



Permissions are assigned to Domain Local Groups,

not directly to individual users.



\## 3. NTFS Permissions



Departmental folders:



\- C:\\CompanyData\\Finance

\- C:\\CompanyData\\HR

\- C:\\CompanyData\\IT

\- C:\\CompanyData\\Sales



Each departmental folder has the following access entries:



\- Corresponding Domain Local Group: Modify

\- Administrators: Full Control

\- SYSTEM: Full Control

\- CREATOR OWNER: Full Control



Unnecessary inherited user permissions were removed

from departmental folders.



Inheritance was disabled to maintain explicit,

department-specific access control.



\## 4. Share Permissions



Shared folders use the following share-level permissions:



\- Authenticated Users: Change and Read



NTFS permissions provide the departmental restrictions

and administrative controls.



Effective access over the network is determined by

the combined share and NTFS permissions.



\## 5. Security Principles



The implementation demonstrates:



\- Group-based access control.

\- Least privilege.

\- Separation of departmental resources.

\- Reduced direct user-level permission assignments.

\- Explicit NTFS access control.

\- Administrative separation of duties.

