\# Identity Lifecycle Management



\## 1. Overview



This document describes the Joiner, Mover and Leaver (JML)

operations implemented in the Active Directory lab.



The objective is to demonstrate identity lifecycle management,

departmental access changes and account deprovisioning.



\## 2. Joiner - New Employee



Scenario: User01 joins the Finance department.



Actions performed:



\- Created a new Active Directory user account.

\- Placed the account in the Finance organizational unit.

\- Added the account to GG\_Finance\_Users.



Expected result:



The user receives departmental access through the

corresponding Global and Domain Local Security Groups.



\## 3. Mover - Department Transfer



Scenario: User02 transfers from HR to Finance.



Actions performed:



\- Moved the user account from the HR OU to the Finance OU.

\- Removed the account from GG\_HR\_Users.

\- Added the account to GG\_Finance\_Users.

\- Validated the updated group membership.



Expected result:



The user no longer receives HR access and becomes eligible

for Finance access through the group-based permission model.



\## 4. Leaver - Employee Departure



Scenario: User04 leaves the organization.



Actions performed:



\- Disabled the Active Directory account.

\- Removed the account from GG\_Sales\_Users.

\- Preserved the account for administrative and audit purposes.



Validation:



\- Account status: Disabled.

\- Enabled attribute: False.

\- Departmental group membership: Removed.



Expected result:



The account can no longer be used for authentication,

and its previous departmental access is revoked.



\## 5. Security Considerations



The scenarios demonstrate:



\- Account provisioning.

\- Departmental access assignment.

\- Access removal during department transfers.

\- Account disabling during offboarding.

\- Preservation of identity records for audit purposes.



\## 6. Scope and Limitations



These operations were performed manually in the lab.



The project demonstrates the administrative procedures

and access-control logic but does not implement an

automated HR-driven identity lifecycle workflow.


