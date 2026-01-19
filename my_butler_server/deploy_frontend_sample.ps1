$ErrorActionPreference = "Stop"

Write-Host "=== My Butler Frontend Deployment (SAMPLE) ===" -ForegroundColor Cyan

# Config
$projectId = "your-project-id" # CHANGE THIS
$region = "us-central1"
$serviceName = "my-butler-web"
$imageName = "gcr.io/$projectId/$serviceName"

# Build Flutter Web
Write-Host "`nBuilding Flutter Web (WASM)..."
Push-Location ../my_butler_flutter
flutter build web --wasm
if ($LASTEXITCODE -ne 0) { Write-Error "Flutter build failed"; exit 1 }

# Build Docker
Write-Host "`nBuilding Docker Image..."
docker build --platform linux/amd64 -t $imageName -f Dockerfile.frontend .
if ($LASTEXITCODE -ne 0) { Write-Error "Docker build failed"; exit 1 }

# Push
Write-Host "`nPushing Image..."
docker push $imageName

# Deploy
Write-Host "`nDeploying to Cloud Run..."
gcloud.cmd run deploy $serviceName `
  --image $imageName `
  --platform managed `
  --region $region `
  --allow-unauthenticated `
  --port 8080

Pop-Location

Write-Host "`n=== Frontend Deployment Complete ===" -ForegroundColor Green
