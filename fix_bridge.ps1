++ $content = Get-Content 'E:\codelocal\main-main\main-main\src\app\bridge.js' -Raw
++ $content = $content -replace "`r?\n\+\+   if\(pads.length!==npads\).*?`r?\n", ""
++ $content = $content -replace "`r?\n\+\+   if\(scheme===null.*?`r?\n\+\+   \}", ""
++ $content = $content -replace "`r?\n\+\+     var ns=.*?`r?\n", ""
++ $content = $content -replace "`r?\n\+\+     if\(ns!==scheme\).*?`r?\n", ""
++ [System.IO.File]::WriteAllText('E:\codelocal\main-main\main-main\src\app\bridge.js', $content)
++ Write-Host 'Done'
