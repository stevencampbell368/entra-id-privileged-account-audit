# Microsoft Entra ID - Privileged Account Audit

Write-Host "Starting Privileged Account Audit..." -ForegroundColor Cyan

# Connect to Microsoft Graph
Connect-MgGraph -Scopes "RoleManagement.Read.Directory", "User.Read.All"

# Retrieve directory roles, assignments and users
Write-Host "Retrieving directory information..."

$Roles = Get-MgRoleManagementDirectoryRoleDefinition -All

$Assignments = Get-MgRoleManagementDirectoryRoleAssignment -All

$Users = Get-MgUser -All -Property "Id,DisplayName,UserPrincipalName,UserType,AccountEnabled"

# Create the audit report
$Report = foreach ($Assignment in $Assignments) {

    # Find the user associated with the assignment
    $User = $Users | Where-Object {
        $_.Id -eq $Assignment.PrincipalId
    } | Select-Object -First 1

    # Only include direct user assignments
    if ($User) {

        # Find the assigned directory role
        $Role = $Roles | Where-Object {
            $_.Id -eq $Assignment.RoleDefinitionId
        } | Select-Object -First 1

        # Set default risk level
        $Risk = "Review"
        $Finding = "Review access against business requirements"

        # Identify Global Administrators
        if ($Role.DisplayName -eq "Global Administrator") {
            $Risk = "High"
            $Finding = "Global Administrator access requires review"
        }

        # Identify guest accounts
        if ($User.UserType -eq "Guest") {
            $Risk = "High"
            $Finding = "Guest account has privileged access"
        }

        # Identify disabled accounts
        if ($User.AccountEnabled -eq $false) {
            $Risk = "High"
            $Finding = "Disabled account retains a directory role"
        }

        # Add user details to the report
        [PSCustomObject]@{
            Name              = $User.DisplayName
            Email             = $User.UserPrincipalName
            UserType          = $User.UserType
            AccountEnabled    = $User.AccountEnabled
            AssignedRole      = $Role.DisplayName
            Risk              = $Risk
            AuditFinding      = $Finding
            PrincipalId       = $Assignment.PrincipalId
            RoleDefinitionId  = $Assignment.RoleDefinitionId
            DirectoryScopeId  = $Assignment.DirectoryScopeId
            AssignmentId      = $Assignment.Id
        }
    }
}

# Display results
Write-Host "`nAudit Results:" -ForegroundColor Cyan

$Report | Format-Table Name, AssignedRole, AccountEnabled, Risk -AutoSize

# Export report to Desktop
$OutputFile = Join-Path $HOME "Desktop/PrivilegedAccountAudit.csv"

$Report | Export-Csv -Path $OutputFile -NoTypeInformation

# Display completion message
Write-Host "`nAudit completed successfully." -ForegroundColor Green
Write-Host "Assignments found: $($Report.Count)"
Write-Host "Report saved to: $OutputFile"
