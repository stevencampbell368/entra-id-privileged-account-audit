# Microsoft Entra ID - Privileged Account Audit Script 

Write-Host "Starting Privileged Account Audit..." -ForegroundColor Cyan

# Connect to Microsoft Graph
try {
    Connect-MgGraph -Scopes "RoleManagement.Read.Directory", "User.Read.All" -ErrorAction Stop

    $GraphContext = Get-MgContext

    if (-not $GraphContext) {
        throw "Microsoft Graph connection was not established."
    }

    # Capture the signed-in Graph account running the audit
    $AuditorUPN = $GraphContext.Account

    if ([string]::IsNullOrWhiteSpace($AuditorUPN)) {
        throw "Unable to identify the signed-in Microsoft Graph account."
    }
}
catch {
    Write-Error "Microsoft Graph connection failed: $($_.Exception.Message)"
    return
}

# Retrieve directory roles, assignments and users
try {
    Write-Host "Retrieving directory information..." -ForegroundColor Cyan

    $Roles = Get-MgRoleManagementDirectoryRoleDefinition -All -ErrorAction Stop
    $Assignments = Get-MgRoleManagementDirectoryRoleAssignment -All -ErrorAction Stop
    $Users = Get-MgUser -All -Property "Id,DisplayName,UserPrincipalName,UserType,AccountEnabled" -ErrorAction Stop

    # Resolve the auditor's display name from the retrieved user list
    $Auditor = $Users | Where-Object {
        $_.UserPrincipalName -eq $AuditorUPN
    } | Select-Object -First 1

    $AuditorName = if ($Auditor) {
        $Auditor.DisplayName
    }
    else {
        $AuditorUPN
    }
}

catch {
    Write-Error "Failed to retrieve directory information: $($_.Exception.Message)"
    return
}

# Create lookup tables to match role and user IDs
$RolesById = @{}
foreach ($Role in $Roles) {
    $RolesById[$Role.Id] = $Role
}

$UsersById = @{}
foreach ($User in $Users) {
    $UsersById[$User.Id] = $User
}

# Record the audit execution time and auditor identity
$AuditDate = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

Write-Host "Auditor: $AuditorName ($AuditorUPN)" -ForegroundColor Cyan
Write-Host "Audit date: $AuditDate" -ForegroundColor Cyan

# Build the audit report (direct user assignments only)
$Report = foreach ($Assignment in $Assignments) {

    # Match the assigned principal to a user account
    $User = $UsersById[$Assignment.PrincipalId]

    if ($User) {

        # Match the assignment to its directory role
        $Role = $RolesById[$Assignment.RoleDefinitionId]
        $RoleName = if ($Role) { $Role.DisplayName } else { "Unknown role" }

        # Collect all applicable audit indicators
        $RiskIndicators = @()

        if ($RoleName -eq "Global Administrator") {
            $RiskIndicators += "Global Administrator access requires review"
        }

        if ($User.UserType -eq "Guest") {
            $RiskIndicators += "Guest account has privileged access"
        }

        if ($User.AccountEnabled -eq $false) {
            $RiskIndicators += "Disabled account retains a directory role"
        }

        # Assign risk classification
        if ($RiskIndicators.Count -gt 0) {
            $Risk = "High"
            $Finding = $RiskIndicators -join "; "
        }
        else {
            $Risk = "Review"
            $Finding = "Review access against business requirements"
        }

        # Add account and assignment details to the report
        [PSCustomObject]@{
            AuditDate         = $AuditDate
            AuditorName       = $AuditorName
            AuditorUPN        = $AuditorUPN
            Name              = $User.DisplayName
            Email             = $User.UserPrincipalName
            UserType          = $User.UserType
            AccountEnabled    = $User.AccountEnabled
            AssignedRole      = $RoleName
            Risk              = $Risk
            AuditFinding      = $Finding
            PrincipalId       = $Assignment.PrincipalId
            RoleDefinitionId  = $Assignment.RoleDefinitionId
            DirectoryScopeId  = $Assignment.DirectoryScopeId
            AssignmentId      = $Assignment.Id
        }
    }
}

# Display and export the audit report
Write-Host "`nAudit Results:" -ForegroundColor Cyan

if ($Report) {
    $Report | Format-Table Name, AssignedRole, AccountEnabled, Risk -AutoSize

    # Create output folder if it does not exist
    $OutputDirectory = Join-Path $HOME "PrivilegedAccountAudit"

    if (-not (Test-Path $OutputDirectory)) {
        New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
    }

    # Create a timestamped report filename
    $Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $OutputFile = Join-Path $OutputDirectory "PrivilegedAccountAudit_$Timestamp.csv"

    try {
        $Report | Export-Csv -Path $OutputFile -NoTypeInformation -ErrorAction Stop

        Write-Host "`nAudit completed successfully." -ForegroundColor Green
        Write-Host "Assignments found: $($Report.Count)"
        Write-Host "Report saved to: $OutputFile"
    }
    catch {
        Write-Error "Failed to export the audit report: $($_.Exception.Message)"
    }
}
else {
    Write-Warning "No direct user directory role assignments were found. No CSV report was created."
}
