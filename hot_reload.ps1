# hot_reload.ps1
$projectPath = "C:\flutterPro"  # Chemin de ton projet
cd $projectPath

# Lancer flutter run si pas déjà lancé
Start-Process powershell -ArgumentList "flutter run"

# Observer tous les fichiers Dart du projet
while ($true) {
    Get-ChildItem -Recurse -Filter *.dart | ForEach-Object {
        $lastWrite = $_.LastWriteTime
        $_ | Add-Member -MemberType NoteProperty -Name LastWriteTimeCheck -Value $lastWrite -Force
    }

    Start-Sleep -Seconds 1

    $modified = Get-ChildItem -Recurse -Filter *.dart | Where-Object {
        $_.LastWriteTime -gt $_.LastWriteTimeCheck
    }

    if ($modified) {
        Write-Host "Fichiers modifiés : hot reload..."
        # Simuler la commande 'r' dans le terminal flutter run
        # On peut utiliser SendKeys sur la fenêtre du terminal ou utiliser flutter attach
        flutter attach
        flutter hot reload
    }
}
