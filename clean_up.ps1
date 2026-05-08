$ErrorActionPreference = "Stop"

# Define paths
$baseDir = "c:\Users\Acer\Desktop\stitch_luxe_salon_ui_design"
$assetsDir = Join-Path $baseDir "assets"

# 1. Create assets directory if it doesn't exist
if (-not (Test-Path $assetsDir)) {
    New-Item -ItemType Directory -Path $assetsDir | Out-Null
    Write-Host "Created assets directory."
}

# 2. Move all images from subdirectories to assets folder
$imageExtensions = @("*.png", "*.jpg", "*.jpeg", "*.svg", "*.webp", "*.gif")
$subDirsToSearch = @(
    "aura_d_or",
    "book_appointment_lumi_re_salon",
    "book_appointment_lumi_re_salon_subtle_gold",
    "exclusive_offers_lumi_re_salon",
    "exclusive_offers_lumi_re_salon_subtle_gold",
    "find_a_salon_lumi_re_salon",
    "find_a_salon_lumi_re_salon_subtle_gold",
    "lumi_re_salon_homepage",
    "lumi_re_salon_homepage_subtle_gold",
    "mobile_navigation_lumi_re_salon",
    "mobile_navigation_lumi_re_salon_subtle_gold",
    "services_lumi_re_salon",
    "services_lumi_re_salon_subtle_gold"
)

foreach ($subDir in $subDirsToSearch) {
    $dirPath = Join-Path $baseDir $subDir
    if (Test-Path $dirPath) {
        Write-Host "Searching for images in $dirPath"
        $images = Get-ChildItem -Path $dirPath -Recurse -Include $imageExtensions
        foreach ($img in $images) {
            $destPath = Join-Path $assetsDir $img.Name
            # If the image already exists in assets, skip or overwrite
            if (-not (Test-Path $destPath)) {
                Move-Item -Path $img.FullName -Destination $destPath
                Write-Host "Moved $($img.Name) to assets folder."
            } else {
                Write-Host "File $($img.Name) already exists in assets folder. Skipping."
            }
        }
    }
}

# 3. Delete the old sub-folders completely
foreach ($subDir in $subDirsToSearch) {
    $dirPath = Join-Path $baseDir $subDir
    if (Test-Path $dirPath) {
        Remove-Item -Path $dirPath -Recurse -Force
        Write-Host "Deleted $dirPath folder completely."
    }
}

Write-Host "Cleanup and consolidation completed successfully."
