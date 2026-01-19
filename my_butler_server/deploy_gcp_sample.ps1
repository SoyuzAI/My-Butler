$ErrorActionPreference = "Stop"

Write-Host "=== My Butler GCP Deployment Helper (SAMPLE) ===" -ForegroundColor Cyan

# Configuration
$projectId = "your-project-id"  # CHANGE THIS
$region = "us-central1"
$dbHost = "your.db.ip.address"    # CHANGE THIS
$dbPassword = "YOUR_DB_PASSWORD"  # CHANGE THIS

$serviceName = "my-butler-server"
$imageName = "gcr.io/$projectId/$serviceName"

# Check GCloud login (simplified)
$gcloud = "gcloud.cmd"
if (-not (Get-Command $gcloud -ErrorAction SilentlyContinue)) {
  Write-Error "GCloud CLI not found."
  exit 1
}

# Build
Write-Host "`nBuilding Docker Image..."
docker build --no-cache --platform linux/amd64 -t $imageName .

# Push
Write-Host "`nPushing Image..."
docker push $imageName

# Deploy
Write-Host "`nDeploying to Cloud Run..."
$envVars = "SERVERPOD_DATABASE_HOST=$dbHost," +
           "SERVERPOD_DATABASE_PORT=5432," +
           "SERVERPOD_DATABASE_NAME=my_butler," +
           "SERVERPOD_DATABASE_USER=postgres," +
           "SERVERPOD_DATABASE_PASS=$dbPassword," +
           "SERVERPOD_PASSWORD_database=$dbPassword," +
           "SERVERPOD_PASSWORD_serviceSecret=YOUR_SERVICE_SECRET," +
           "SERVERPOD_PASSWORD_emailSecretHashPepper=YOUR_EMAIL_PEPPER," +
           "SERVERPOD_PASSWORD_jwtHmacSha512PrivateKey=YOUR_JWT_PRIVATE_KEY," +
           "SERVERPOD_PASSWORD_jwtRefreshTokenHashPepper=YOUR_REFRESH_PEPPER," +
           "SERVERPOD_REDIS_ENABLED=false," +
           "SERVERPOD_REDIS_HOST=localhost," +
           "SERVERPOD_REDIS_PASSWORD=," +
           "API_HOST=api.examplepod.com," +
           "INSIGHTS_HOST=insights.examplepod.com," +
           "WEB_HOST=app.examplepod.com," +
           "runmode=production"

& $gcloud run deploy $serviceName `
  --image $imageName `
  --platform managed `
  --region $region `
  --allow-unauthenticated `
  --set-env-vars $envVars

Write-Host "`n=== Deployment Complete ===" -ForegroundColor Green
