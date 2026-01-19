$ErrorActionPreference = "Stop"

Write-Host "=== My Butler Frontend Deployment ===" -ForegroundColor Cyan

# 0. Setup Path and Command
$gcloudUserPath = "C:\Users\Test\AppData\Local\Google\Cloud SDK\google-cloud-sdk\bin"
if (Test-Path $gcloudUserPath) {
  if ($env:PATH -notlike "*$gcloudUserPath*") {
    $env:PATH = "$gcloudUserPath;$env:PATH"
  }
}

$gcloud = "gcloud.cmd"
if (-not (Get-Command $gcloud -ErrorAction SilentlyContinue)) {
  Write-Error "GCloud CLI not found."
  exit 1
}

# 1. Config
$projectId = "my-butler-484623"
$region = "us-central1"
$serviceName = "my-butler-web"
$imageName = "gcr.io/$projectId/$serviceName"

# 2. Build Flutter Web
Write-Host "`nBuilding Flutter Web (WASM)..."
Push-Location ../my_butler_flutter
flutter build web --wasm
if ($LASTEXITCODE -ne 0) { Write-Error "Flutter build failed"; exit 1 }

# 3. Build Docker
Write-Host "`nBuilding Docker Image..."
docker build --platform linux/amd64 -t $imageName -f Dockerfile.frontend .
if ($LASTEXITCODE -ne 0) { Write-Error "Docker build failed"; exit 1 }

# 4. Push
Write-Host "`nPushing Image..."
docker push $imageName

# 5. Deploy
Write-Host "`nDeploying to Cloud Run..."
& $gcloud run deploy $serviceName `
  --image $imageName `
  --platform managed `
  --region $region `
  --allow-unauthenticated `
  --port 8080

Pop-Location

Write-Host "`n=== Frontend Deployment Complete ===" -ForegroundColor Green
write-host "Your Web App URL will be displayed above."
