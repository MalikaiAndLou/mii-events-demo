# Proves the sharing model, from three identities.
# Read-only except two deliberate failed updates (the lock and boundary tests).
$ErrorActionPreference = 'Continue'
$fail = 0

function Get-Rows([string]$org, [string]$soql) {
  (sf data query --query $soql --target-org $org --json | ConvertFrom-Json).result.records
}

function Check([string]$label, [bool]$ok, [string]$detail) {
  if ($ok) { Write-Host "PASS  $label" -ForegroundColor Green }
  else { Write-Host "FAIL  $label  -- $detail" -ForegroundColor Red; $script:fail++ }
}

$caraEvents = @(Get-Rows 'cara' "SELECT Name FROM Event__c").Name
$samEvents  = @(Get-Rows 'sam'  "SELECT Name FROM Event__c").Name
$caraExp    = @(Get-Rows 'cara' "SELECT Id FROM Event_Expense__c").Count
$samExp     = @(Get-Rows 'sam'  "SELECT Id FROM Event_Expense__c").Count
$adminEvents = @(Get-Rows 'demo' "SELECT Id FROM Event__c").Count
$adminExp    = @(Get-Rows 'demo' "SELECT Id FROM Event_Expense__c").Count

Check 'Cara sees only her own events'          ($caraEvents.Count -eq 2 -and $caraEvents -notcontains 'Harbor Charity Gala') ($caraEvents -join ',')
Check 'Cara cannot see an event she does not own' ($caraEvents -notcontains 'Harbor Charity Gala') 'Harbor leaked'
Check 'Sam sees confirmed events only'         ($samEvents.Count -eq 2 -and $samEvents -notcontains 'Riverside Tech Summit') ($samEvents -join ',')
Check 'Sam cannot see the draft'               ($samEvents -notcontains 'Riverside Tech Summit') 'Riverside leaked'
Check 'Cara expenses follow her events'        ($caraExp -eq 4) "got $caraExp"
Check 'Sam expenses follow her events'         ($samExp -eq 4) "got $samExp"
Check 'Admin sees everything'                  ($adminEvents -eq 3 -and $adminExp -eq 6) "events $adminEvents, expenses $adminExp"

$null = sf data update record --sobject Event_Expense__c --record-id a03jV00000HX0fRQAT --values "Amount__c=999" --target-org sam 2>&1
Check 'Approved amount is locked against Sam' ($LASTEXITCODE -ne 0) 'amount change succeeded but should be locked'

$null = sf data update record --sobject Event__c --record-id a04jV000000sRHmQAM --values "Location__c=HarborAnnex" --target-org sam 2>&1
Check 'Sam cannot edit the parent event'      ($LASTEXITCODE -ne 0) 'event update succeeded but should be denied'

Write-Host ""
if ($fail -eq 0) { Write-Host "All checks passed." -ForegroundColor Green; exit 0 }
Write-Host "$fail check(s) failed." -ForegroundColor Red; exit 1

