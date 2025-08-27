# PowerShell script to update all HTML files for Linwood, NJ localization
param(
    [string]$Directory = "."
)

# Define the replacement mappings
$replacements = @(
    @{ Find = "San Jose"; Replace = "Linwood" }
    @{ Find = "Santa Clara County"; Replace = "Atlantic County" }
    @{ Find = "California"; Replace = "New Jersey" }
    @{ Find = "CA"; Replace = "NJ" }
    @{ Find = "South Bay"; Replace = "Atlantic County" }
    @{ Find = "Silicon Valley"; Replace = "South Jersey" }
    @{ Find = "Bay Area"; Replace = "Jersey Shore" }
    @{ Find = "95110|95111|95112|95113|95116|95117|95118|95119|95120|95121|95122|95123|95124|95125|95126|95127|95128|95129|95130|95131|95132|95133|95134|95135|95136|95138|95139|95140|95141|95148|95150|95151|95152|95153|95154|95155|95156|95157|95158|95159|95160|95161|95164|95170|95172|95173|95190|95191|95192|95193|95194|95196"; Replace = "08221" }
    @{ Find = "Mediterranean climate"; Replace = "humid subtropical climate" }
    @{ Find = "hot summers"; Replace = "hot, humid summers" }
    @{ Find = "mild winters"; Replace = "cold winters" }
    @{ Find = "1500 Technology Dr"; Replace = "100 New Road" }
    @{ Find = "37\.3382"; Replace = "39.3407" }
    @{ Find = "-121\.8863"; Replace = "-74.5746" }
    @{ Find = "info@sanjoseminisplits\.com"; Replace = "info@linwoodminisplits.com" }
    @{ Find = "Serving San Jose Since 2010"; Replace = "Serving Linwood Since 2010" }
)

# Function to process a single file
function Update-HTMLFile {
    param([string]$FilePath)
    
    Write-Host "Processing: $FilePath"
    
    try {
        $content = Get-Content -Path $FilePath -Raw -Encoding UTF8
        $originalContent = $content
        
        # Apply each replacement
        foreach ($replacement in $replacements) {
            if ($replacement.Find -match '\|') {
                # Handle regex patterns with alternation
                $content = $content -replace $replacement.Find, $replacement.Replace
            } else {
                # Handle simple string replacements
                $content = $content -replace [regex]::Escape($replacement.Find), $replacement.Replace
            }
        }
        
        # Only write if content changed
        if ($content -ne $originalContent) {
            Set-Content -Path $FilePath -Value $content -Encoding UTF8
            Write-Host "Updated: $FilePath" -ForegroundColor Green
        } else {
            Write-Host "No changes needed: $FilePath" -ForegroundColor Yellow
        }
    }
    catch {
        Write-Host "Error processing $FilePath`: $($_.Exception.Message)" -ForegroundColor Red
    }
}

# Get all HTML files
$htmlFiles = Get-ChildItem -Path $Directory -Filter "*.html" -Recurse

Write-Host "Found $($htmlFiles.Count) HTML files to process..."

# Process each file
foreach ($file in $htmlFiles) {
    Update-HTMLFile -FilePath $file.FullName
}

Write-Host "Processing complete!" -ForegroundColor Cyan
