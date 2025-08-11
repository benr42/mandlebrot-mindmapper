# Mandlebrot Mindmapper

A full-stack mind mapping application with React frontend and AWS-hosted Node.js/Python backend.

## Project Structure

```
Mandlebrot/
├── frontend/                 # React frontend application
│   ├── src/
│   │   ├── components/      # Reusable React components
│   │   ├── pages/           # Page components/routes
│   │   ├── hooks/           # Custom React hooks
│   │   ├── utils/           # Utility functions
│   │   ├── assets/          # Static assets (images, styles)
│   │   ├── services/        # API service functions
│   │   └── types/           # TypeScript type definitions
│   ├── public/              # Public static files
│   └── tests/               # Frontend tests
│
├── backend/                  # Backend services
│   ├── nodejs/              # Node.js microservices
│   │   ├── src/
│   │   │   ├── routes/      # Express routes
│   │   │   ├── controllers/ # Route controllers
│   │   │   ├── middleware/  # Express middleware
│   │   │   ├── services/    # Business logic services
│   │   │   └── models/      # Data models
│   │   ├── tests/           # Node.js tests
│   │   └── config/          # Configuration files
│   │
│   ├── python/              # Python microservices
│   │   ├── src/
│   │   │   ├── api/         # FastAPI/Flask routes
│   │   │   ├── services/    # Business logic services
│   │   │   ├── models/      # Data models
│   │   │   └── utils/       # Utility functions
│   │   ├── tests/           # Python tests
│   │   └── config/          # Configuration files
│   │
│   └── shared/              # Shared backend code
│       ├── models/          # Common data models
│       ├── utils/           # Shared utilities
│       └── types/           # Shared type definitions
│
├── infrastructure/          # Infrastructure as Code
│   ├── aws/                 # AWS-specific configurations
│   │   ├── lambda/          # Lambda function configs
│   │   ├── api-gateway/     # API Gateway configurations
│   │   ├── cloudformation/  # CloudFormation templates
│   │   └── terraform/       # Terraform configurations
│   ├── docker/              # Docker configurations
│   │   ├── frontend/        # Frontend Docker files
│   │   └── backend/         # Backend Docker files
│   └── scripts/             # Deployment and utility scripts
│
├── shared/                  # Project-wide shared code
│   ├── types/               # Shared TypeScript types
│   └── constants/           # Shared constants
│
└── docs/                    # Documentation
```

## Getting Started

### Frontend
Navigate to the `frontend/` directory and follow the React setup instructions.

### Backend
Choose between Node.js (`backend/nodejs/`) or Python (`backend/python/`) services, or use both as microservices.

### Infrastructure
Use the configurations in `infrastructure/` to deploy to AWS.

## Development Workflow

1. Develop frontend in `frontend/`
2. Develop backend services in `backend/nodejs/` or `backend/python/`
3. Use shared types and constants from `shared/`
4. Deploy using configurations from `infrastructure/`