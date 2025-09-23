#Get access to the file, imports CSV

$ImportCSV = Import-Csv -path "C:\Users\walke\Downloads\SecurityEventLogs.csv"

#Objective: count the number of success and failure aufits logged, provide count associated
#with each, and most common event ID
 $auditSuccess = 0
 $auditFailure = 0
 $entryCounter = 0
 $commonFailID = 0 
 $commonSuccessID = 0
#run the loop to iterate through each event
foreach($event in $ImportCSV) {
    
    #counts each entry it iterated for
    $entryCounter++
    #checking each success audit
    if ($event.EntryType -eq "SuccessAudit"){
        #account for it
         $auditSuccess++
    }

    if ($event.EntryType -eq "FailureAudit"){
        $auditFailure++
    }
    


}  

#Filters for desired Entry type, then groups by EventID, then by frequency, then selects top choice
$commonSuccessID = $ImportCSV |
    Where-Object {$_.EntryType -eq "SuccessAudit"} |
    Group-Object -Property EventID |
    Sort-Object Count -Descending |
    Select-Object -First 1


$commonFailID = $ImportCSV |
    Where-Object {$_.EntryType -eq "FailureAudit"} |
    Group-Object -Property EventID |
    Sort-Object Count -Descending |
    Select-Object -First 1

#Displays desired outcome
Write-Output "Number of Audit Failures : $auditFailure of $entryCounter entries | Most Common Event ID: $($commonFailID.Name) "
Write-Output "Number of Audit Successes: $auditSuccess of $entryCounter entries | Most Common Event ID: $($commonSuccessID.Name)"
