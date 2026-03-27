# PowerShell script to replace withOpacity with withValues

$files = Get-ChildItem -Path "dog/lib" -Recurse -Include "*.dart" -File

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    $newContent = $content -replace '\.withOpacity\(([^)]+)\)', '.withValues(alpha: $1)'
    if ($content -ne $newContent) {
        Set-Content $file.FullName $newContent
        Write-Host "Updated: $($file.FullName)"
    }
}
