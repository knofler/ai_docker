# AI Chatbot with Next.js SPA

This project consists of three main components:

1. **ai_chatbot** - Python-based chatbot backend with RAG (Retrieval-Augmented Generation) capabilities
2. **ai_spa** - Next.js SPA (Single Page Application) frontend
3. **ai_docker** - Docker configuration for local development

## Project Structure

```
AI_ChatBot/
├── ai_chatbot/            # Python RAG and AI services
│   ├── app.py             # Main Flask application
│   ├── config/            # Configuration files
│   │   └── chatbot_config.py
│   ├── src/               # Source code
│   │   └── vector_store.py
│   ├── Dockerfile         # Docker configuration for the backend
│   └── requirements.txt   # Python dependencies
├── ai_spa/                # Next.js frontend application
│   ├── src/               
│   │   ├── app/           # Next.js app directory
│   │   ├── components/    # React components
│   │   └── api/           # API client
│   ├── Dockerfile         # Docker configuration for the frontend
│   └── package.json       # Node.js dependencies
├── ai_docker/             # Docker configuration for local development
│   └── docker-compose.yml # Docker Compose configuration
└── start.sh               # Startup script for local development
```

## Architecture

The system uses a modular architecture:

1. **MongoDB** serves as the vector database for storing embeddings and conversation history
2. **Python Backend** provides RAG and AI services through a Flask API
3. **Next.js Frontend** delivers a responsive SPA for user interaction

## Getting Started

### Prerequisites

- Docker and Docker Compose
- Node.js (for local development of the SPA)
- Python 3.9+ (for local development of the chatbot)

### Running the Project

To start the development environment with hot-reloading:

```bash
# Use the development script
./dev.sh
```

To check if all services are running correctly:

```bash
./check-services.sh
```

### Service URLs

When the development environment is running:

- **Flask Backend**: http://localhost:5000
  - API Endpoints: http://localhost:5000/api/v1/...
  - Health Check: http://localhost:5000/api/v1/health
  - Main Website: http://localhost:5000

- **Next.js Frontend**: http://localhost:4000

- **MongoDB**: localhost:27040

### Troubleshooting

#### Chat Widget Not Appearing

If the chat widget or its images aren't appearing:

1. Make sure the image files exist in `ai_chatbot/static/img/`:
   - `bot-avatar.png`
   - `user-avatar.png`

2. Check browser console for any JavaScript errors

#### API Connection Issues

If the Next.js frontend can't connect to the backend API:

1. Ensure the backend is running at http://localhost:5000
2. Verify that CORS is properly configured in the backend
3. Check that the frontend is using the correct URL to connect to the API

1. Run the entire stack with Docker:

```bash
./start.sh
```

This will start:
- MongoDB on port 27040
- Chatbot backend API on port 5000
- Next.js SPA on port 4000

2. Access the application at http://localhost:4000

## Development

### AI Chatbot Backend

The Python backend provides RAG and AI services through a Flask API:

- **Configuration**: Settings can be found in `ai_chatbot/config/chatbot_config.py`
- **API Endpoints**: 
  - `/api/v1/chat` - Chat with the AI
  - `/api/v1/documents` - Add documents to the vector store
  - `/api/v1/health` - Health check endpoint

### Next.js SPA

The frontend is a Next.js application:

- **API Client**: `src/api/chatbot.ts` provides functions to interact with the backend
- **Chat Component**: `src/components/ChatComponent.tsx` handles chat UI/UX
- **Environment**: API URL is configured through the `NEXT_PUBLIC_API_URL` environment variable

### MongoDB

MongoDB is used as the vector database:

- **Connection**: Accessed at `mongodb://mongodb:27017/ai_chatbot`
- **Collection**: Vector embeddings are stored in the `vector_embeddings` collection
- **Integration**: The `MongoVectorStore` class in `src/vector_store.py` handles interactions with MongoDB

## Additional Notes

### Adding Documents to the Vector Store

You can add documents to the vector store by sending a POST request to the `/api/v1/documents` endpoint:

```bash
curl -X POST http://localhost:5000/api/v1/documents \
  -H "Content-Type: application/json" \
  -d '{"texts": ["Example document text"]}'
```

### Environment Variables

- For the backend:
  - `MONGODB_URI` - MongoDB connection string
  - `FLASK_HOST` - Host to bind the Flask server
  - `FLASK_PORT` - Port to run the Flask server on

- For the frontend:
  - `NEXT_PUBLIC_API_URL` - URL of the backend API

### Further Enhancements

- **Authentication**: Add user authentication and authorization
- **Document Management**: Add UI for uploading and managing documents
- **Chat History**: Store and retrieve conversation history
- **Streaming Responses**: Implement streaming for real-time responses
