$OktaDomain="https://integrator-3875075.okta.com"
$APIToken= $env:OKTA_API_TOKEN
$Uri="$OktaDomain/api/v1/users/mbrooks@cfgmockbank.local"

$Headers=@{
  Authorization= "SSWS $APIToken"
  Accept="application/json"
  }

  try{ 

  $Users = Invoke-RestMethod -Method Get -Uri $Uri -Headers $Headers -ErrorAction Stop

  $Users
  
 }
  catch{
  Write-Error "API Response could not be recived"
  Write-Error  $($_.Exception.Message)
  }

  $OktaDomain="https://integrator-3875075.okta.com"
$APIToken=$env:OKTA_API_TOKEN
$Uri="$OktaDomain/api/v1/users"

$Headers=@{
  Authorization= "SSWS $APIToken"
  Accept="application/json"
  }

  try{ 
  $Users=Invoke-RestMethod -Method Get -Uri $Uri -Headers $Headers -ErrorAction Stop
  
  foreach($Member in $Users){

  if($Member.status -eq "ACTIVE"){

  Write-Host " $($Member.profile.login) is active" -ForegroundColor Green
  }
  elseif($Member.status -eq "STAGED"){

  Write-Host "$($Member.profile.login) is STAGED" -ForegroundColor Yellow
  }
  }
  }
  catch{
  Write-Error "API Response could not be recived"
  Write-Error  $($_.Exception.Message)
  }

  $OktaDomain="https://integrator-3875075.okta.com"
$APIToken=$env:OKTA_API_TOKEN
$Uri="$OktaDomain/api/v1/users"

$Headers=@{
  Authorization= "SSWS $APIToken"
  Accept="application/json"
  }

  try{ 
  $Users=Invoke-RestMethod -Method Get -Uri $Uri -Headers $Headers -ErrorAction Stop
 $StagedUsers = $Users | Where-Object {
    $_.status -eq "STAGED"
}

foreach ($User in $StagedUsers) {
    Write-Host "$($User.profile.login) is staged" -ForegroundColor Red
}
}
 
  catch{
  Write-Error "API Response could not be recived"
  Write-Error  $($_.Exception.Message)
  }
