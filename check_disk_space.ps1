# Скрипт для підрахунку розміру всіх папок і підпапок на диску C

try {
    # Рекурсивна функція для обчислення розміру папки
    function Get-FolderSize {
        param([string]$Path)

        $size = (Get-ChildItem -LiteralPath $Path -Recurse -Force -File -ErrorAction SilentlyContinue | 
                 Measure-Object Length -Sum).Sum

        [PSCustomObject]@{
            Folder = $Path
            SizeGB = [math]::Round($size / 1GB, 2)
        }
    }

    # Отримуємо всі папки рекурсивно
    $allFolders = Get-ChildItem -LiteralPath 'C:\' -Directory -Recurse -Force -ErrorAction SilentlyContinue

    $allFolders | ForEach-Object {
        Get-FolderSize -Path $_.FullName
    } | Sort-Object -Property SizeGB -Descending | Select-Object -First 20 | Format-Table -AutoSize
}
catch {
    Write-Host 'Помилка при підрахунку'
}