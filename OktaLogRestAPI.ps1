$OktaDomain="https://integrator-3875075.okta.com"
$APIToken=$env:OKTA_API_TOKEN
$Now=Get-Date
$Since=$Now.AddDays(-1).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ss.fffZ")
$Until=$Now.ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ss.fffZ")
$Uri="$OktaDomain/api/v1/logs?since=$Since&until=$Until&limit=100"

$Headers=@{
    Authorization="SSWS $APIToken"
    Accept="application/json"
}

$AllLogs=@()

try{
    while($Uri){

        $Logs=Invoke-RestMethod -Method Get -Uri $Uri -Headers $Headers -ErrorAction Stop -ResponseHeadersVariable ResponseHeaders

        $AllLogs+=$Logs

        $Link=$ResponseHeaders["Link"] -join ","

        if($Link -match '<([^>]+)>\s*;\s*rel="next"'){
            $Uri=$Matches[1]
        }
        else{
            $Uri=$null
        }
    }

    $Report=foreach($Log in $AllLogs){
        [PSCustomObject]@{
            Username =$Log.actor.alternateId
            Timestamp=$Log.published
            EventType=$Log.eventType
            ipAddress=$Log.client.ipAddress
            Outcome=$Log.outcome.result


        }
    }
    $Report|Export-Csv -Path "C:\Reports\OktaRestAPIAudit.csv" -NoTypeInformation -ErrorAction Stop
    Write-Host "Audit Completed saved to C:\Reports\OktaRestAPIAudit.csv" -ForegroundColor Green
}
catch{
    Write-Error "Audit failed" 
    Write-Error "$($_.Exception.Message)"
}
