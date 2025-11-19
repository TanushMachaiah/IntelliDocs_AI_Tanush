# Deployment Guide

This guide covers deploying IntelliDocs AI to Google Cloud Platform.

## Prerequisites

1. Google Cloud Project with billing enabled
2. Google Cloud SDK installed and configured
3. Docker installed (for local testing)
4. Service account with required permissions

## Initial Setup

Run the setup script to configure your GCP environment:

```bash
chmod +x setup.sh
./setup.sh
```

This will:
- Enable required APIs
- Create GCS bucket
- Create BigQuery dataset
- Create Pub/Sub topics
- Set up service account with permissions

## Local Development

### Backend

1. Navigate to backend directory:
   ```bash
   cd backend
   ```

2. Create virtual environment:
   ```bash
   python -m venv venv
   source venv/bin/activate  # Windows: venv\Scripts\activate
   ```

3. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

4. Set up environment variables:
   ```bash
   cp .env.example .env
   # Edit .env with your GCP project details
   ```

5. Set Google Application Credentials:
   ```bash
   export GOOGLE_APPLICATION_CREDENTIALS=/path/to/credentials.json
   ```

6. Run the server:
   ```bash
   uvicorn main:app --reload
   ```

### Frontend

1. Navigate to frontend directory:
   ```bash
   cd frontend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Create environment file:
   ```bash
   cp .env.example .env.local
   # Edit .env.local with your API URL
   ```

4. Run development server:
   ```bash
   npm run dev
   ```

### Using Docker Compose

```bash
docker-compose up
```

This will start both backend and frontend services.

## Cloud Deployment

### Deploy Backend to Cloud Run

1. Build and push Docker image:
   ```bash
   cd backend
   gcloud builds submit --tag gcr.io/$PROJECT_ID/intellidocs-backend
   ```

2. Deploy to Cloud Run:
   ```bash
   gcloud run deploy intellidocs-backend \
     --image gcr.io/$PROJECT_ID/intellidocs-backend \
     --region us-central1 \
     --platform managed \
     --allow-unauthenticated \
     --set-env-vars GCP_PROJECT_ID=$PROJECT_ID
   ```

### Deploy Frontend to Cloud Run

1. Build and push Docker image:
   ```bash
   cd frontend
   gcloud builds submit --tag gcr.io/$PROJECT_ID/intellidocs-frontend
   ```

2. Deploy to Cloud Run:
   ```bash
   gcloud run deploy intellidocs-frontend \
     --image gcr.io/$PROJECT_ID/intellidocs-frontend \
     --region us-central1 \
     --platform managed \
     --allow-unauthenticated \
     --set-env-vars VITE_API_URL=https://intellidocs-backend-XXXXX-uc.a.run.app/api/v1
   ```

### Deploy Cloud Functions

1. Deploy preprocessing function:
   ```bash
   cd cloud-functions/preprocess
   gcloud functions deploy preprocess_document \
     --gen2 \
     --runtime python311 \
     --region us-central1 \
     --source . \
     --entry-point preprocess_document \
     --trigger-bucket gs://$BUCKET_NAME \
     --set-env-vars GCP_PROJECT_ID=$PROJECT_ID,PREPROCESS_TOPIC=document-preprocess
   ```

## CI/CD with Cloud Build

1. Connect your repository to Cloud Build
2. Create a trigger that uses `cloudbuild.yaml`
3. Push to your main branch to trigger automatic deployment

Or manually trigger a build:

```bash
gcloud builds submit --config cloudbuild.yaml
```

## Environment Variables

### Backend (.env)

```env
GCP_PROJECT_ID=your-project-id
GCP_REGION=us-central1
GCP_BUCKET_NAME=intellidocs-documents
GCP_BIGQUERY_DATASET=intellidocs_metadata
VERTEX_AI_LOCATION=us-central1
GEMINI_MODEL=gemini-1.5-pro
DLP_ENABLED=true
CORS_ORIGINS=http://localhost:5173
```

### Frontend (.env.local)

```env
VITE_API_URL=http://localhost:8080/api/v1
```

For production, use your Cloud Run backend URL.

## Monitoring

- **Cloud Logging**: View logs in GCP Console
- **Cloud Monitoring**: Set up alerts for errors
- **Vertex AI Monitoring**: Monitor model performance

## Troubleshooting

### Common Issues

1. **Authentication Errors**: Ensure `GOOGLE_APPLICATION_CREDENTIALS` is set correctly
2. **Permission Errors**: Verify service account has required roles
3. **API Not Enabled**: Run `setup.sh` to enable all required APIs
4. **CORS Errors**: Update `CORS_ORIGINS` in backend environment variables

### Debugging

- Check Cloud Run logs: `gcloud run logs read intellidocs-backend`
- Check Cloud Functions logs: `gcloud functions logs read preprocess_document`
- Test API locally: `curl http://localhost:8080/health`

## Scaling

Cloud Run automatically scales based on traffic. To configure:

```bash
gcloud run services update intellidocs-backend \
  --min-instances 1 \
  --max-instances 10 \
  --cpu 2 \
  --memory 2Gi
```

## Security

- Use IAM to restrict access
- Enable Cloud Armor for DDoS protection
- Use Secret Manager for sensitive credentials
- Enable VPC connector for private networking if needed

