# PowerShell Security Logs Analyzer

![Result](Results.png)

##  Overview  
This script processes a Windows Security Event Logs CSV file to quickly identify **successful** and **failed** audit events. It iterates through the CSV, counts audit outcomes, and highlights the most common Event IDs for deeper investigation.  

## ✨ Features  
- ✅ Counts successful and failed audits.  
- 🔎 Identifies the most common Event ID for each outcome type.  
- 📊 Provides a quick summary for security monitoring and reporting.  
- 🪟 Works seamlessly with Windows Security Logs exported to CSV.  

## Requirements  
- Windows PowerShell 5.1 or later (or PowerShell Core).  
- A Security Event Logs CSV exported from Event Viewer or SIEM tools.  

## Usage  
1. Export your **Windows Security Logs** to a CSV file.  
2. Save the script (e.g., `Analyze-SecurityLogs.ps1`) to your desired folder.  
3. Open PowerShell and navigate to the script’s directory.  
4. Run the script:  
   ```powershell
   .\Analyze-SecurityLogs.ps1 -Path "C:\Path\To\SecurityEventLogs.csv"
