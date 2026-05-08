$srcDir = "C:\Users\Acer\.gemini\antigravity\brain\58f1b83b-05af-4a88-a745-b58af572cee8"
$destDir = "C:\Users\Acer\Desktop\stitch_luxe_salon_ui_design"

# Define the exact generated filenames based on the logs
$images = @{
    "luxury_hair.png" = "luxury_hair_1778226536859.png"
    "men_grooming.png" = "men_grooming_1778226554453.png"
    "bridal_hair.png" = "bridal_hair_1778226569070.png"
    "package_model.png" = "package_model_1778226586041.png"
    "sculpted_visage.png" = "sculpted_visage_1778226602011.png"
    "radiance_spa.png" = "radiance_spa_1778226616390.png"
    "sophisticated_landscape.png" = "sophisticated_landscape_1778226643872.png"
}

foreach ($key in $images.Keys) {
    $sourceFile = Join-Path $srcDir $images[$key]
    $destFile = Join-Path $destDir $key
    if (Test-Path $sourceFile) {
        Copy-Item -Path $sourceFile -Destination $destFile -Force
        Write-Host "Copied $key"
    } else {
        Write-Host "Could not find $sourceFile" -ForegroundColor Red
    }
}

Write-Host "All images copied to your project folder! Check your webpage now." -ForegroundColor Green
