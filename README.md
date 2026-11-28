# Microsoft Entra ID – Privileged Account Audit

**IAM Portfolio Project | Microsoft Entra ID | PowerShell | Microsoft Graph**

## Project Overview

A practical Identity and Access Management (IAM) project focused on auditing privileged directory role assignments within Microsoft Entra ID.

The project uses PowerShell and the Microsoft Graph PowerShell SDK to retrieve directory role assignments, identify privileged user accounts, apply basic risk indicators and generate a CSV audit report.

### Objectives

- Retrieve Microsoft Entra ID directory role assignments.
- Identify users holding administrative directory roles.
- Flag Global Administrator assignments for review.
- Identify guest accounts with privileged access.
- Identify disabled accounts retaining directory role assignments.
- Export audit findings into a structured CSV report.

## Architecture

The following diagram illustrates the audit workflow, from Microsoft Entra ID data retrieval through to CSV reporting.

![Privileged Account Audit Architecture](diagrams/architecture.png)

### Architecture workflow

1. Microsoft Entra ID stores user identities and directory role assignments.
2. Microsoft Graph provides read access to directory information.
3. PowerShell retrieves and processes the identity data.
4. The audit script matches direct role assignments against user accounts.
5. The results are assessed and exported into a CSV report.

## Technologies Used

| Technology | Purpose |
|---|---|
| Microsoft Entra ID | Identity and access management |
| PowerShell 7 | Scripting and automation |
| Microsoft Graph API | Directory data retrieval |
| Microsoft Graph PowerShell SDK | Graph integration |
| Visual Studio Code | Script development |
| Microsoft Excel | Audit report review |
| GitHub | Source control and documentation |

## Lab Environment

The project was developed in a Microsoft Entra ID test tenant using test identities and departmental security groups.

### Security Groups

| Security Group | Purpose |
|---|---|
| SG-IT-Users | IT department |
| SG-Finance-Users | Finance department |
| SG-HR-Users | Human Resources |
| SG-IAM-Administrators | IAM administration |
| SG-Contractors | Contractor accounts |
| SG-Access-Review-Test | Access review testing |

These groups provide context for the lab environment. Group membership is not currently evaluated by the audit script.

## Project Implementation

### 1. Privileged Account Auditing

**Script:** `Scripts/EntraIDPrivilegedAccountAudit_v2.1.ps1`

The script uses Microsoft Graph PowerShell to retrieve directory role definitions, direct role assignments and user information.

It then matches assigned principals against user accounts and applies basic review indicators.

**The script performs the following tasks:**

- Retrieves directory role definitions.
- Retrieves direct directory role assignments.
- Matches role assignments against Entra ID user accounts.
- Identifies Global Administrator assignments.
- Flags guest accounts with privileged access.
- Flags disabled accounts retaining directory role assignments.
- Exports the findings into a CSV report.

### 2. Audit Risk Indicators

| Scenario | Risk classification | Audit finding |
|---|---|---|
| Global Administrator | High | Privileged access requires review |
| Guest account with a directory role | High | External privileged access requires review |
| Disabled account retaining a role | High | Account lifecycle requires review |
| Other directory role assignments | Review | Validate business requirements |

These are basic audit indicators, not confirmed security incidents or proof that an assignment is inappropriate. Findings require manual validation.

### 3. Microsoft Graph Permissions

The script uses the following delegated Microsoft Graph permissions:

- `RoleManagement.Read.Directory`
- `User.Read.All`

Administrator consent may be required depending on tenant configuration.

## Audit Results

The completed audit retrieved four direct user directory role assignments from the Microsoft Entra ID test tenant.

| Assigned role | Risk classification |
|---|---|
| Global Administrator | High |
| Privileged Role Administrator | Review |
| Exchange Administrator | Review |
| Helpdesk Administrator | Review |

The findings were exported into a CSV report for further review.

The report captures the following information:

- **AuditDate:** Date and time the audit was executed.
- **AuditorName:** Display name of the authenticated Microsoft Graph user running the audit.
- **AuditorUPN:** User principal name of the authenticated auditor.
- **Account details:** User name, email address, account type and enabled status.
- **Role information:** Assigned directory role and associated assignment identifiers.
- **Risk classification:** Audit indicators and findings requiring further investigation.

**[View the sanitised sample audit report](Reports/PrivilegedAccountAudit_Sanitised.csv)**

## Screenshots and Implementation Evidence

The following screenshots document the lab configuration and audit execution.

### 1. Microsoft Entra ID Users

Test user accounts configured within the Entra ID environment.

![Entra ID Users](Screenshots/01-entra-users.png)

### 2. Security Groups

Departmental and IAM security groups configured in the test tenant.

![Security Groups](Screenshots/02-security-groups.png)

### 3. Group Membership

Example user memberships within the departmental security groups.

![Group Membership](Screenshots/03-group-membership.png)

### 4. Directory Role Assignments

Administrative directory roles assigned to test identities.

![Directory Role Assignments](Screenshots/04-directory-role-assignments.png)

### 5. PowerShell Audit Execution

Execution of the privileged account audit using Microsoft Graph PowerShell.

![PowerShell Audit Execution](Screenshots/05-powershell-audit.png)

### 6. CSV Audit Report

The exported audit findings, showing role assignments and risk indicators.

![CSV Audit Report](Screenshots/06-audit-csv.png)

## Security Considerations

- Auditor attribution records the authenticated Microsoft Graph account used during execution; it is not a tamper-proof audit log.
- The script does not contain hardcoded credentials or access tokens.
- Public sample data should use fictional identities and sanitised identifiers.
- Testing should be conducted in a dedicated lab tenant.

## Limitations and Future Improvements

The current implementation focuses on **direct user directory role assignments**.

It does not currently cover:

- Group-based privileged role assignments or nested group membership.
- Service principal administrative role assignments.
- Privileged Identity Management (PIM) eligible or active assignment reporting.
- MFA registration or Conditional Access compliance.
- Automated remediation or privileged role removal.
- Validation of business approvals for administrative access.

### Potential Future Improvements

- Extend reporting to include PIM eligible and active assignments.
- Add inactive privileged account detection.
- Review MFA registration for privileged users.
- Expand group-based privileged access reporting.
- Introduce Joiner, Mover and Leaver automation.
- Improve risk indicators and remediation recommendations.

## Key Learning Outcomes

This project provided practical experience with:

- Microsoft Entra ID administration.
- Microsoft Graph PowerShell SDK.
- Retrieving and analysing directory role assignments.
- Understanding privileged access and administrative roles.
- Applying basic IAM audit checks.
- PowerShell variables, loops, filtering and conditional statements.
- Exporting structured identity information into CSV.
- Documenting audit findings and identifying areas requiring further investigation.

**Author:** Steven Campbell

**Focus:** Identity and Access Management | Microsoft Entra ID | PowerShell | Identity Governance
