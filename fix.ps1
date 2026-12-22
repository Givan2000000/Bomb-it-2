++ $content = Get-Content 'E:\codelocal\main-main\main-main\src\app\bridge.js' -Raw
++ $lines = $content -split "`r`n"
++ $cleaned = @()
++ foreach ($line in $lines) {
++   if (-not $line.StartsWith('++   ')) { $cleaned += $line }
++ }
++ [System.IO.File]::WriteAllText('E:\codelocal\main-main\main-main\src\app\bridge.js', ($cleaned -join "`r`n"))
++ Write-Host 'Fixed'
