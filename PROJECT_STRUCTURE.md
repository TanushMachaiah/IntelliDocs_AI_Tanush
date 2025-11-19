# Project Structure

```
IntelliDocs_AI/
│
├── backend/                    # FastAPI Backend
│   ├── main.py                # Main FastAPI application
│   ├── requirements.txt       # Python dependencies
│   ├── Dockerfile            # Docker image for Cloud Run
│   ├── env.example.txt       # Environment variables template
│   │
│   ├── models/               # Pydantic schemas
│   │   ├── __init__.py
│   │   └── schemas.py        # Request/response models
│   │
│   └── services/             # Business logic services
│       ├── __init__.py
│       ├── storage_service.py      # GCS + BigQuery operations
│       ├── gemini_service.py       # Gemini API integration
│       ├── embedding_service.py    # Embedding generation & search
│       ├── dlp_service.py          # Data Loss Prevention
│       └── document_service.py     # Document text extraction
│
├── frontend/                  # React Frontend
│   ├── src/
│   │   ├── App.jsx           # Main application component
│   │   ├── main.jsx          # React entry point
│   │   ├── index.css         # Global styles
│   │   │
│   │   ├── components/       # React components
│   │   │   ├── DocumentUpload.jsx    # File upload UI
│   │   │   ├── ChatInterface.jsx     # Chat/Q&A interface
│   │   │   └── DocumentList.jsx      # Document listing
│   │   │
│   │   └── services/         # API client
│   │       └── api.js        # Axios-based API service
│   │
│   ├── package.json          # Node.js dependencies
│   ├── vite.config.js        # Vite configuration
│   ├── tailwind.config.js    # Tailwind CSS config
│   ├── Dockerfile           # Docker image for Cloud Run
│   ├── nginx.conf           # Nginx config for production
│   └── env.example.txt      # Environment variables template
│
├── cloud-functions/          # Google Cloud Functions
│   └── preprocess/
│       ├── main.py          # GCS trigger function
│       ├── requirements.txt
│       └── Dockerfile
│
├── docker-compose.yml        # Local development setup
├── cloudbuild.yaml          # Cloud Build CI/CD config
├── setup.sh                 # GCP environment setup script
│
├── README.md                # Main documentation
├── DEPLOYMENT.md            # Deployment guide
├── CONTRIBUTING.md          # Contribution guidelines
├── PROJECT_STRUCTURE.md     # This file
├── LICENSE                  # MIT License
└── .gitignore              # Git ignore rules
```

## Key Components

### Backend Services

1. **StorageService** (`backend/services/storage_service.py`)
   - Manages document storage in Google Cloud Storage
   - Stores metadata in BigQuery
   - Handles document CRUD operations

2. **GeminiService** (`backend/services/gemini_service.py`)
   - Integrates with Vertex AI Gemini 1.5 Pro
   - Handles summarization, Q&A, document generation
   - Supports translation and rewriting

3. **EmbeddingService** (`backend/services/embedding_service.py`)
   - Generates embeddings using Vertex AI
   - Performs semantic search
   - Stores embeddings (in-memory for now, can be upgraded to Matching Engine)

4. **DLPService** (`backend/services/dlp_service.py`)
   - Scans content for PII and sensitive data
   - Provides redaction capabilities
   - Ensures responsible AI practices

5. **DocumentService** (`backend/services/document_service.py`)
   - Extracts text from PDF, DOCX, and TXT files
   - Handles document preprocessing

### Frontend Components

1. **DocumentUpload** - File upload interface with drag-and-drop
2. **ChatInterface** - Interactive chat for querying and generating documents
3. **DocumentList** - Table view of all uploaded documents

### Cloud Infrastructure

- **Cloud Storage**: Document storage
- **BigQuery**: Metadata and analytics
- **Vertex AI**: Gemini models and embeddings
- **Cloud Run**: Containerized backend and frontend
- **Cloud Functions**: Event-driven preprocessing
- **Pub/Sub**: Async message processing
- **DLP API**: Security and compliance

## Data Flow

1. **Document Upload**:
   - User uploads file → Frontend → Backend API
   - Backend uploads to GCS → Triggers Cloud Function
   - Text extraction → Embedding generation → Storage

2. **Query Flow**:
   - User query → Generate query embedding
   - Semantic search → Retrieve relevant chunks
   - Gemini generates answer with context
   - Return answer + source documents

3. **Generation Flow**:
   - User prompt + optional template/context
   - Gemini generates document
   - Optionally save to GCS

## Environment Variables

See `backend/env.example.txt` and `frontend/env.example.txt` for required configuration.

## Deployment

See [DEPLOYMENT.md](DEPLOYMENT.md) for detailed deployment instructions.

