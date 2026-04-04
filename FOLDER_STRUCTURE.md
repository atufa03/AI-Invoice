# Invoice Extraction System — Folder Structure

```
invoice-extractor/
├── backend/
│   ├── app/
│   │   ├── __init__.py
│   │   ├── main.py                  # FastAPI entry point
│   │   ├── config.py                # Environment variables & settings
│   │   ├── database.py              # Supabase client setup
│   │   │
│   │   ├── models/
│   │   │   ├── __init__.py
│   │   │   ├── invoice.py           # Pydantic models (request/response)
│   │   │   └── schemas.py           # Database schema models
│   │   │
│   │   ├── routers/
│   │   │   ├── __init__.py
│   │   │   ├── upload.py            # POST /upload  — file upload & storage
│   │   │   ├── process.py           # POST /process — OCR + LLM extraction
│   │   │   ├── invoices.py          # GET /invoices, GET /invoices/{id}
│   │   │   └── analytics.py         # GET /analytics/...
│   │   │
│   │   ├── services/
│   │   │   ├── __init__.py
│   │   │   ├── ocr_service.py       # Tesseract OCR logic
│   │   │   ├── llm_service.py       # OpenAI/Claude API parsing
│   │   │   ├── validation_service.py # Data validation & fallbacks
│   │   │   ├── storage_service.py   # Supabase Storage file ops
│   │   │   └── duplicate_service.py # Duplicate detection logic
│   │   │
│   │   └── utils/
│   │       ├── __init__.py
│   │       ├── logger.py            # Logging configuration
│   │       └── helpers.py           # Utility functions
│   │
│   ├── tests/
│   │   ├── __init__.py
│   │   ├── test_ocr.py
│   │   ├── test_llm.py
│   │   └── sample_invoices/         # Test PDF/image files
│   │
│   ├── Dockerfile
│   ├── requirements.txt
│   ├── .env.example
│   └── README.md
│
├── frontend/
│   ├── public/
│   │   └── index.html
│   │
│   ├── src/
│   │   ├── main.jsx                 # React entry point
│   │   ├── App.jsx                  # Root component + routing
│   │   │
│   │   ├── pages/
│   │   │   ├── Dashboard.jsx        # Analytics overview
│   │   │   ├── Upload.jsx           # Upload + processing UI
│   │   │   └── InvoiceDetail.jsx    # Single invoice viewer
│   │   │
│   │   ├── components/
│   │   │   ├── Dropzone.jsx         # Drag-and-drop file uploader
│   │   │   ├── InvoiceCard.jsx      # Invoice summary card
│   │   │   ├── ExtractedFields.jsx  # Highlighted extracted data
│   │   │   ├── LineItemsTable.jsx   # Line items display
│   │   │   ├── ConfidenceBadge.jsx  # Confidence score indicator
│   │   │   ├── charts/
│   │   │   │   ├── SpendByVendor.jsx
│   │   │   │   ├── MonthlyTrend.jsx
│   │   │   │   └── CurrencyBreakdown.jsx
│   │   │   └── layout/
│   │   │       ├── Sidebar.jsx
│   │   │       └── TopBar.jsx
│   │   │
│   │   ├── hooks/
│   │   │   ├── useInvoices.js       # Invoice data fetching
│   │   │   └── useUpload.js         # Upload state management
│   │   │
│   │   ├── services/
│   │   │   └── api.js               # Axios API client
│   │   │
│   │   └── styles/
│   │       └── globals.css
│   │
│   ├── package.json
│   ├── vite.config.js
│   └── .env.example
│
├── supabase/
│   ├── schema.sql                   # Full DB schema
│   └── seed.sql                     # Sample test data
│
├── docker-compose.yml               # Local dev orchestration
└── README.md                        # Full project documentation
```
