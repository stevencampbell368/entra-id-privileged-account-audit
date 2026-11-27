<h1>Microsoft Entra ID – Privileged Account Audit</h1>

 </h2>

<h2>IAM Portfolio Project | Microsoft Entra ID | PowerShell | Microsoft Graph | Identity Governance</h2>

<h2>Description</h2>
A hands-on Identity and Access Management (IAM) project focused on privileged account auditing and identity governance within Microsoft Entra ID.
The project uses PowerShell and the Microsoft Graph SDK to retrieve directory role assignments, identify privileged accounts, flag accounts requiring further review and generate an exportable CSV audit report.</p>


<h2>Project Overview</h2>

<p>
This project simulates an Identity and Access Management environment within a Microsoft Entra ID tenant. </p>

<p>
The objective was to build a PowerShell solution to help identify users with administrative directory roles and provide visibility into privileged access across the tenant.</p>

<p>
Using Microsoft Graph PowerShell, the script retrieves directory role assignments, matches them against user information and applies basic checks to identify accounts requiring further investigation.</p>

<p>
The resulting audit report provides a central view of assigned roles, account status and potential access risks.</p>

**Project Objectives:**

- Retrieve Microsoft Entra ID directory role assignments.<br>
- Identify users holding privileged administrative roles.<br>
- Flag Global Administrator assignments for review.<br>
- Identify guest accounts with privileged access.<br>
- Identify disabled accounts retaining directory role assignments.<br>
- Export audit findings into a structured CSV report.<br>

<h2>Architecture</h2>

<p>
The following diagram illustrates the relationship between Microsoft Entra ID, Microsoft Graph, PowerShell automation and the resulting audit report.</p>

<br />

**Insert Architecture Draw.io Diagram Here**
<br />


**Architecture overview:**

1. Microsoft Entra ID stores the test identities, security groups and directory role assignments.<br>
2. Microsoft Graph provides access to directory information through API requests.<br>
3. PowerShell and the Microsoft Graph SDK retrieve and process the identity information.<br>
4. The audit script identifies privileged user assignments and applies basic review flags.<br>
5. Findings are exported into a CSV report for further analysis.<br>


## Technologies Used

| Technology | Purpose |
|---|---|
| Microsoft Entra ID | Identity and access management |
| PowerShell 7 | Scripting and automation |
| Microsoft Graph API | Directory data retrieval |
| Microsoft Graph PowerShell SDK | PowerShell integration with Graph |
| Visual Studio Code | Script development |
| Microsoft Excel | Audit report review |
| GitHub | Source control and documentation |


<h2>Lab Environment</h2>

<p>
The lab uses a Microsoft Entra ID tenant containing fictional test identities and departmental security groups.</p>

**Test identities:**

- IT and Systems Administration<br>
- Finance<br>
- Human Resources<br>
- Security<br>
- Administrative accounts<br>


## Security groups

<p>
Existing departmental security groups were used to organise identities:</p>


| Security Group | Purpose |
|---|---|
| SG-IT-Users | IT department|
| SG-Finance-Users | Finance department |
| SG-HR-Users | HR department |
| SG-IAM-Administrators | IAM administration |
| SG-Contractors | Contractor accounts |
| SG-Access-Review-Test | Access review testing |

<p>
These groups provide context for the test environment and its identity structure.</p>


<h2>Project Implementation</h2>

**1. Privileged Account Auditing**

<p>Script: EntraIDPrivilegedAccountAudit.ps1</p>

<p>The main part of the project focuses on identifying users with assigned administrative directory roles.</p>

<p>Using Microsoft Graph PowerShell, the script retrieves directory role definitions, role assignments and user information before matching the records together.</p>

<p>The script performs the following checks:</p>
- Retrieves directory role definitions.<br>
- Retrieves direct directory role assignments.<br>
- Matches assigned principals against Entra ID user accounts.<br>
- Identifies users holding administrative roles.<br>
- Flags Global Administrator assignments.<br>
- Identifies guest accounts with privileged access.<br>
- Identifies disabled accounts retaining directory role assignments.<br>
- Exports the results into a CSV report.<br>
<br />
<p>Key Microsoft Graph commands used:</p>

| Command | Purpose |
|---|---|
| Connect-MgGraph | Connect to Microsoft Graph|
| Get-MgRoleManagementDirectoryRoleDefinition | Retrieve directory role definitions |
| Get-MgRoleManagementDirectoryRoleAssignment | Retrieve directory role assignments |
| Get-MgUser | Retrieve Entra ID user information |
| Export-Csv | Export audit findings|


**2. Audit Risk Flags**

<p>The script applies basic checks to highlight assignments that may require further investigation.</p>

| **Scenario** | **Risk classification** | **Audit finding** |
|---|---|---|
| Global Administrator | High | Review privileged access |
| Guest account with a directory role | High | Review external privileged access |
| Disabled account retaining a role | High | Review account lifecycle |
| Other directory role assignments | Review | Validate business requirements |

<p>These classifications are intended to support manual access reviews. They do not establish that an account is compromised or that an assignment is inappropriate.</p>


<h2>Audit Results</h2>

<p>The completed PowerShell script successfully retrieved directory role assignments from the test tenant and exported the findings into PrivilegedAccountAudit.csv.</p>

<p>The exported report contained four direct user role assignments.</p>

| **Assigned role** | **Risk flag** |
|---|---|
| Global Administrator | High |
| Privileged Role Administrator | Review |
| Exchange Administrator | Review |
| Helpdesk Administrator | Review |

<p>The Global Administrator assignment was automatically flagged as High, while the remaining assignments were marked for further review.</p>

<p>The report also captured account status, user type, principal identifiers, role definition identifiers and directory scope.</p>


**Audit Report** 
<p>The generated CSV provides an exportable record of the identified privileged accounts.</p>
<p>PrivilegedAccountAudit.csv</p>



<h2>Screenshots and Implementation Evidence</h2>

<p>The following screenshots document the configuration and testing carried out during the project.</p>

**1. Microsoft Entra ID Environment**
<p>Test user accounts within the Entra ID tenant.</p>

**2. Security Groupst**
<p>Existing departmental and IAM security groups.</p>

**3. Group Membership**
<p>User membership within departmental security groups.</p>

**4. Directory Role Assignments**
<p>Administrative roles assigned to test identities.</p>

**5. PowerShell Audit Execution**
<p>Execution of the privileged account audit using Microsoft Graph PowerShell.</p>

**6. CSV Audit Report**
<p>Exported privileged account audit results.</p>


<h2>Microsoft Graph Permissions</h2>
<p>The audit script uses delegated Microsoft Graph permissions: </p>
- RoleManagement.Read.Directory<br>
- User.Read.All<br>
<p>Administrator consent may be required depending on tenant configuration.</p>


<h2>Security Considerations</h2>

<p>The project follows a read-only approach for the privileged account audit.</p>
<p>The audit script retrieves directory information and generates findings without automatically modifying or removing user accounts or administrative roles.</p>
<p>All testing should be conducted within a dedicated lab tenant using fictional identities.</p>


<h2>Limitations and Future Improvements</h2>

<p>The current implementation focuses on direct user directory role assignments.</p>
<p>The audit does not currently cover:</p>
- Group-based privileged role assignments and nested group membership.<br>
- Service principal administrative role assignments.<br>
- PIM eligible and active assignment reporting.<br>
- MFA registration or Conditional Access compliance.<br>
- Automated remediation or privileged role removal.<br>
- Validation of business approvals for administrative access.<br>

<br>

**Potential future improvements**
- Extend reporting to include PIM eligible assignments.<br>
- Add inactive privileged account detection.<br>
- Review MFA registration for privileged users.<br>
- Expand group-based privileged access reporting.<br>
- Introduce Joiner, Mover and Leaver automation.<br>
- Improve reporting with additional risk indicators and remediation recommendations.<br>


<h2>Key Learning Outcomes</h2>

<p>This project provided practical experience with:</p>
- Microsoft Entra ID administration.<br>
- Microsoft Graph PowerShell SDK.<br>
- Retrieving directory role assignments.<br>
- Understanding privileged access and administrative roles.<br>
- Applying basic IAM audit checks.<br>
- PowerShell variables, loops, filtering and conditional statements.<br>
- Exporting structured identity information into CSV.<br>
- Documenting audit findings and identifying areas requiring further investigation.<br>
<br>
<p>It also reinforced the importance of regularly reviewing privileged access and validating whether administrative permissions remain appropriate for an individual's responsibilities.</p>
<br>

**Author:** Steven Campbell
<br />
**Focus:** Identity and Access Management | Microsoft Entra ID | PowerShell | Identity Governance
