# Скрипт для підрахунку розміру папок на диску C

try {
    Get-ChildItem -LiteralPath 'C:\' -Directory | ForEach-Object {
        $size = (Get-ChildItem -LiteralPath $_.FullName -Recurse -Force -File -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum
        [PSCustomObject]@{
            Folder = $_.FullName
            SizeGB = [math]::Round($size / 1GB, 2)
        }
    } | Sort-Object -Property SizeGB -Descending | Select-Object -First 10 | Format-Table -AutoSize
}
catch {
    Write-Host 'Помилка при підрахунку'
}
