# Скрипт для рекурсивного аналізу всіх вкладених папок
$TargetFolder = "C:\Users\yuhur" # Вкажіть шлях до папки для аналізу
$TopCount = 20

try {
    Get-ChildItem -LiteralPath $TargetFolder -Directory -Recurse -Force | ForEach-Object {
        $size = (Get-ChildItem -LiteralPath $_.FullName -Recurse -Force -File -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum
        [PSCustomObject]@{
            Folder = $_.FullName
            SizeGB = [math]::Round($size / 1GB, 2)
        }
    } | Sort-Object -Property SizeGB -Descending | Select-Object -First $TopCount | Format-Table -AutoSize
}
catch {
    Write-Host "Помилка при підрахунку"
}
