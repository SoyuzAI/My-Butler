# My Butler 🎩

**Your Private, Intelligent Life Admin Assistant.**

My Butler is a modern, full-stack application designed to organize your life. It combines a powerful **Serverpod (Dart)** backend with a beautiful **Flutter** frontend, deployed as a scalable cloud-native application on Google Cloud Platform.

## 🏗️ Architecture

The application uses a **Dual-Service Architecture** on Google Cloud Run to ensure scalability and proper separation of concerns:

```mermaid
graph TD
    User([User])
    
    subgraph "Google Cloud Platform"
        LB[Cloud Load Balancer (Optional)]
        
        subgraph "Cloud Run Services"
            Frontend[Frontend Service<br/>(Nginx + Flutter Web WASM)]
            Backend[Backend Service<br/>(Serverpod API + Auth)]
        end
        
        DB[(Cloud SQL<br/>PostgreSQL)]
        Redis[(Redis<br/>Cache)]
    end
    
    User -->|HTTPS| Frontend
    Frontend -->|WASM Client| User
    User -->|API Calls (HTTPS)| Backend
    Backend --> DB
    Backend --> Redis
```

## 🛠️ Tech Stack

-   **Backend:** [Serverpod](https://serverpod.dev/) (Dart)
-   **Frontend:** [Flutter](https://flutter.dev/) (Web & Mobile support)
-   **Database:** PostgreSQL
-   **Deployment:** Docker, Google Cloud Run
-   **Web Server:** Nginx (serving Flutter Web)

## 🚀 Setup & Deployment

### Prerequisites
-   Flutter SDK 3.x
-   Dart SDK 3.x
-   Docker Desktop
-   Google Cloud SDK (`gcloud`)

### Local Development
1.  **Start Database:** `cd my_butler_server && docker-compose up --build -d`
2.  **Run Server:** `dart bin/main.dart`
3.  **Run Client:** `cd my_butler_flutter && flutter run -d chrome`

### Cloud Deployment
We provide helper scripts for deployment. **DO NOT commit the actual scripts with secrets.**

1.  **Copy Samples:**
    ```bash
    cp my_butler_server/deploy_gcp_sample.ps1 my_butler_server/deploy_gcp.ps1
    cp my_butler_server/deploy_frontend_sample.ps1 my_butler_server/deploy_frontend.ps1
    ```
2.  **Configure Secrets:** Edit the `.ps1` files and fill in your:
    -   `YOUR_DB_PASSWORD`
    -   `YOUR_SERVICE_SECRET`
    -   `YOUR_PROJECT_ID`
3.  **Deploy Backend:** `.\deploy_gcp.ps1`
4.  **Deploy Frontend:** `.\deploy_frontend.ps1`

## 🗺️ Roadmap & Future Plans

-   **Mobile App:** Native iOS/Android builds using the existing Flutter codebase.
-   **AI Integration:** Deep integration with Gemini for "Chat with Data" features.
-   **Email Ingestion:** Automatic processing of forwarded receipts and bills.
-   **Smart Alerts:** Predictive notifications for renewals and life events.
-   **Multi-Tenancy:** (Future) Support for multiple households/butlers.

## 🛡️ Security Note
This project enforces strict authentication. All API endpoints (except Login) require a valid Session. Secrets should typically be managed via Google Secret Manager in production.
