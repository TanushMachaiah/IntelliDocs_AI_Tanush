# IntelliDocs AI — A Cloud-Native Generative AI Platform

> A comprehensive cloud-native platform for smart document understanding and synthesis using Google Cloud's Generative AI stack.

## 🎯 Problem Statement

Enterprises struggle with large volumes of unstructured documents (reports, invoices, contracts, logs). IntelliDocs AI provides a system that can read, summarize, query, and generate new reports intelligently — safely and responsibly.

## ✨ Core Features

### 📄 Document Upload and Storage
- Google Cloud Storage (GCS) for PDFs, DOCX, and text files
- Cloud Functions for automatic preprocessing (OCR + text extraction)
- Secure document management with IAM controls

### 🔍 Semantic Indexing (Embeddings)
- Vertex AI Matching Engine for document embeddings
- Semantic search across document collections
- Natural language querying of document content

### 🤖 Gemini Integration
- **Summarization**: Generate concise summaries of entire documents
- **Custom Reports**: Create monthly summaries, KPIs, and analytics
- **Translation & Rewriting**: Transform content tone and language
- **Auto-drafting**: Generate new documents from templates

### 🛡️ Responsible AI Layer
- Moderation filters for PII and sensitive data detection
- Transparency reports showing source documents
- AI output logging and human feedback integration
- Data Loss Prevention (DLP) API integration

### 💬 Web Interface
- Modern React frontend with Tailwind CSS
- Chat-like interface for natural interactions
- Real-time document processing status
- Interactive result visualization

## 🧰 Tech Stack

| Layer | Technology |
|-------|-----------|
| **Frontend** | React + Tailwind CSS + Vite |
| **Backend** | FastAPI on Cloud Run |
| **Generative AI** | Gemini 1.5 Pro (Vertex AI) |
| **Search/Embeddings** | Vertex AI Matching Engine |
| **Storage** | GCS (documents) + BigQuery (metadata) |
| **Pipeline** | Cloud Functions + Pub/Sub |
| **Security** | IAM, DLP API |
| **Monitoring** | Cloud Logging + Vertex AI Monitoring |

## 🚀 Quick Start

### Prerequisites

- Python 3.11+
- Node.js 18+
- Google Cloud Project with billing enabled
- Service account with required permissions
- Google Cloud SDK installed

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd IntelliDocs_AI
   ```

2. **Set up Google Cloud** (or use the automated setup script)
   ```bash
   # Option 1: Automated setup
   chmod +x setup.sh
   ./setup.sh
   
   # Option 2: Manual setup
   gcloud init
   gcloud auth application-default login
   
   # Enable required APIs
   gcloud services enable \
     storage.googleapis.com \
     aiplatform.googleapis.com \
     cloudfunctions.googleapis.com \
     pubsub.googleapis.com \
     run.googleapis.com \
     bigquery.googleapis.com \
     dlp.googleapis.com
   ```

3. **Backend Setup**
   ```bash
   cd backend
   python -m venv venv
   source venv/bin/activate  # Windows: venv\Scripts\activate
   pip install -r requirements.txt
   
   # Create .env file with your configuration
   # See DEPLOYMENT.md for required environment variables
   export GOOGLE_APPLICATION_CREDENTIALS=/path/to/credentials.json
   export GCP_PROJECT_ID=your-project-id
   export GCP_BUCKET_NAME=intellidocs-documents
   export GCP_BIGQUERY_DATASET=intellidocs_metadata
   ```

4. **Frontend Setup**
   ```bash
   cd frontend
   npm install
   
   # Create .env.local file
   echo "VITE_API_URL=http://localhost:8080/api/v1" > .env.local
   ```

5. **Run Locally**
   ```bash
   # Option 1: Using Docker Compose
   docker-compose up
   
   # Option 2: Manual (Terminal 1: Backend)
   cd backend
   uvicorn main:app --reload
   
   # Option 2: Manual (Terminal 2: Frontend)
   cd frontend
   npm run dev
   ```

   Access the application at `http://localhost:5173`

> 📘 **For detailed deployment instructions, see [DEPLOYMENT.md](DEPLOYMENT.md)**

## 📖 Usage Examples

### For Finance Teams
```
Upload 100 invoices → Ask "What was the total expense for travel?"
```

### For Legal Teams
```
Upload contracts → Ask "Summarize the key obligations in clause 7."
```

### For HR Teams
```
Generate offer letters → "Draft a new letter for role X using template Y."
```

### For Business Analysts
```
Upload weekly reports → "Generate KPIs from all uploaded reports."
```

## 🏗️ Architecture

```
┌─────────────┐
│   React     │
│  Frontend   │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│   FastAPI   │
│   Backend   │
└──────┬──────┘
       │
       ├──► Google Cloud Storage (Documents)
       ├──► Vertex AI (Gemini + Embeddings)
       ├──► BigQuery (Metadata)
       ├──► Cloud Functions (Preprocessing)
       └──► DLP API (Security)
```

## 🔒 Security & Compliance

- IAM-based access control
- Data Loss Prevention (DLP) scanning
- PII detection and redaction
- Audit logging for all operations
- Encryption at rest and in transit

## 📈 Roadmap

- [ ] LangChain/PromptFlow integration for multi-step reasoning
- [ ] Feedback learning system (thumbs up/down)
- [ ] Vector-based conversation memory
- [ ] Multi-modal input (images + text)
- [ ] Voice input/output (Speech-to-Text + Text-to-Speech)
- [ ] Fine-tuning capabilities for domain-specific models

## 📚 Documentation

- [Deployment Guide](DEPLOYMENT.md) - Detailed deployment instructions
- [Contributing Guidelines](CONTRIBUTING.md) - How to contribute to the project

## 🧪 API Endpoints

### Document Management
- `POST /api/v1/documents/upload` - Upload a document
- `GET /api/v1/documents` - List all documents
- `GET /api/v1/documents/{id}` - Get document details
- `DELETE /api/v1/documents/{id}` - Delete a document

### Document Operations
- `POST /api/v1/documents/query` - Query documents semantically
- `POST /api/v1/documents/summarize` - Summarize document(s)
- `POST /api/v1/documents/generate` - Generate new document

### Health
- `GET /` - Health check
- `GET /health` - Detailed health status

## 🔧 Configuration

### Required Environment Variables (Backend)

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

### Required Environment Variables (Frontend)

```env
VITE_API_URL=http://localhost:8080/api/v1
```

## 📝 License

MIT License - See [LICENSE](LICENSE) file for details.

## 🤝 Contributing

Contributions welcome! Please read our [Contributing Guidelines](CONTRIBUTING.md) first.

## 📧 Support

For questions or support, please open an issue on GitHub.

## 🙏 Acknowledgments

Built with:
- [Google Cloud Vertex AI](https://cloud.google.com/vertex-ai)
- [Gemini 1.5 Pro](https://deepmind.google/technologies/gemini/)
- [FastAPI](https://fastapi.tiangolo.com/)
- [React](https://react.dev/)
- [Tailwind CSS](https://tailwindcss.com/)
