try{
   Add-ADGroupMember -Identity $TargetGroup -Members $User -ErrorAction Stop
    Write-Host " Suscsfully Added $User from $TargetGroup" -ForegroundColor Yellow
   }
   
   catch{
       Write-Error "Could not Add $User to ${TargetSG}: $($_.Exception.Message)"
       }


       Import-Module ActiveDirectory
$TargetGroup= " SG Human Resources"
$TargetGroupB= "SG-Branch-Managers"
$User="canochie"

try{
   Remove-ADGroupMember -Identity $TargetGroup -Members $User -ErrorAction Stop
    Write-Host " Suscsfully Removed $User from $TargetGroup" -ForegroundColor Yellow
   }
   
   catch{
       Write-Error "Could not Remove $User to ${TargetSG}: $($_.Exception.Message)"
       }


    try{
    Add-ADGroupMember -Identity $TargetGroupB -Members $User -ErrorAction Stop
    Write-Host " Suscfully Added $User to $TargetGroupB" -ForegroundColor Green
    }

    catch{ 
       Write-Error " Could not add $User to $TargetGroupB $($_.Exception.Message)"
       }
