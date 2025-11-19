#!/bin/bash

# IntelliDocs AI Setup Script
# This script sets up the Google Cloud environment for IntelliDocs AI

set -e

echo "🚀 Setting up IntelliDocs AI on Google Cloud..."

# Check if gcloud is installed
if ! command -v gcloud &> /dev/null; then
    echo "❌ Google Cloud SDK not found. Please install it first."
    exit 1
fi

# Get project ID
read -p "Enter your GCP Project ID: " PROJECT_ID
gcloud config set project $PROJECT_ID

echo "📦 Enabling required APIs..."
gcloud services enable \
    storage.googleapis.com \
    aiplatform.googleapis.com \
    cloudfunctions.googleapis.com \
    pubsub.googleapis.com \
    run.googleapis.com \
    bigquery.googleapis.com \
    dlp.googleapis.com \
    cloudbuild.googleapis.com

echo "🪣 Creating GCS bucket..."
BUCKET_NAME="intellidocs-documents-${PROJECT_ID}"
gsutil mb -p $PROJECT_ID -c STANDARD -l us-central1 gs://$BUCKET_NAME || echo "Bucket may already exist"

echo "📊 Creating BigQuery dataset..."
bq mk --dataset --location=us-central1 ${PROJECT_ID}:intellidocs_metadata || echo "Dataset may already exist"

echo "📨 Creating Pub/Sub topic..."
gcloud pubsub topics create document-preprocess --project=$PROJECT_ID || echo "Topic may already exist"

echo "🔐 Setting up service account..."
SERVICE_ACCOUNT="intellidocs-service@${PROJECT_ID}.iam.gserviceaccount.com"
gcloud iam service-accounts create intellidocs-service \
    --display-name="IntelliDocs AI Service Account" \
    --project=$PROJECT_ID || echo "Service account may already exist"

# Grant necessary permissions
echo "🔑 Granting permissions..."
gcloud projects add-iam-policy-binding $PROJECT_ID \
    --member="serviceAccount:${SERVICE_ACCOUNT}" \
    --role="roles/storage.admin"

gcloud projects add-iam-policy-binding $PROJECT_ID \
    --member="serviceAccount:${SERVICE_ACCOUNT}" \
    --role="roles/aiplatform.user"

gcloud projects add-iam-policy-binding $PROJECT_ID \
    --member="serviceAccount:${SERVICE_ACCOUNT}" \
    --role="roles/bigquery.dataEditor"

gcloud projects add-iam-policy-binding $PROJECT_ID \
    --member="serviceAccount:${SERVICE_ACCOUNT}" \
    --role="roles/dlp.user"

echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Create a service account key:"
echo "   gcloud iam service-accounts keys create credentials.json --iam-account=${SERVICE_ACCOUNT}"
echo ""
echo "2. Set environment variables:"
echo "   export GOOGLE_APPLICATION_CREDENTIALS=./credentials.json"
echo "   export GCP_PROJECT_ID=${PROJECT_ID}"
echo "   export GCP_BUCKET_NAME=${BUCKET_NAME}"
echo ""
echo "3. Update backend/.env with your configuration"
echo "4. Run the application locally or deploy to Cloud Run"

