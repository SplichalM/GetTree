# GetTree_logic.ps1
$ErrorActionPreference = 'SilentlyContinue'

# Automatically ignore these tool files
$ToolFiles = "GetTree\.bat|GetTree_logic\.ps1|GetTree_ignore\.txt|GetTree_output\.txt"

# Load user filters from the ignore file
if (Test-Path "GetTree_ignore.txt") {
    $userIgnore = (Get-Content "GetTree_ignore.txt" -Raw).Trim()
    $ignore = "$ToolFiles|$userIgnore"
} else {
    $ignore = $ToolFiles
}

$currentPath = Get-Location | Select-Object -ExpandProperty Path

# --- Organized Header ---
$header =  "--- FOLDER STRUCTURE PREVIEW ---" + "`r`n"
$header += "LOCATION: $currentPath" + "`r`n"
$header += "IGNORED : $ignore" + "`r`n"
$header += ("-" * 40) + "`r`n"

function Build-Tree($path, $indent = "") {
    # Get items excluding ignored patterns
    $items = Get-ChildItem -LiteralPath $path | Where-Object { $_.Name -notmatch $ignore }
    $output = @()
    
    if ($null -eq $items) { return $output }

    for ($i=0; $i -lt $items.Count; $i++) {
        $item = $items[$i]
        $isLast = $i -eq ($items.Count - 1)
        
        $prefix = if ($isLast) { "+-- " } else { "|-- " }
        $output += ($indent + $prefix + $item.Name)
        
        if ($item.PSIsContainer) {
            $addIndent = if ($isLast) { "    " } else { "|   " }
            $newIndent = $indent + $addIndent
            $output += Build-Tree $item.FullName $newIndent
        }
    }
    return $output
}

try {
    $treeBody = Build-Tree $currentPath
    $finalOutput = $header + ($treeBody -join "`r`n")
    
    # Output to console
    Write-Output $finalOutput
    
    # Save to clipboard
    $finalOutput | Set-Clipboard
    Write-Host "`n[OK] Copied to clipboard (Ctrl+V)." -ForegroundColor Green
} catch {
    Write-Host "`n[ERROR] An error occurred while generating the tree." -ForegroundColor Red
}