# AI Agent Rules - Sahayak AI Project

**Version**: 1.0  
**Last Updated**: January 2025  
**Project**: Sahayak AI - Multilingual Voice Assistant for Rural India

---

## 📋 Before You Start

**CRITICAL: Read these documents FIRST before making any changes:**

1. **[README.md](README.md)** - Project overview and architecture
2. **[PHASES.md](PHASES.md)** - Development phases and current status
3. **[MEMORY.md](MEMORY.md)** - Project decisions and changelog
4. **[RUN_APPLICATION.md](RUN_APPLICATION.md)** - Setup and running instructions
5. **[DOCKER_README.md](DOCKER_README.md)** - Docker deployment guide

**Rule #1**: Never make changes without understanding the existing architecture first.

---

## 🏗️ Project Architecture

### Technology Stack

**Backend (Python)**
- Framework: FastAPI 0.104+
- Python Version: 3.12
- Database: PostgreSQL (via Supabase)
- ORM: SQLAlchemy 2.0 (async)
- Vector DB: Qdrant Cloud
- Voice: LiveKit Agents Framework
- AI: Google Vertex AI (Gemini, STT, TTS, Embeddings)

**Frontend (TypeScript)**
- Framework: React 19
- Build Tool: Vite 8
- Language: TypeScript 6
- Voice UI: LiveKit Components React
- Styling: Vanilla CSS (no Tailwind/Bootstrap)
- Icons: Lucide React

**Mobile (Flutter)**
- Framework: Flutter 3.x
- Language: Dart
- WebRTC: flutter_webrtc

### Directory Structure

```
voice_stream/
├── backend/              # Python FastAPI backend
│   ├── app/
│   │   ├── agent/       # LiveKit voice agent
│   │   ├── api/         # REST API routes
│   │   ├── auth/        # Authentication & sessions
│   │   ├── knowledge/   # RAG knowledge engine
│   │   ├── schemes/     # Government schemes
│   │   ├── grievances/  # Grievance management
│   │   └── config/      # Settings & configuration
│   └── requirements-gcp.txt
├── frontend/            # React TypeScript web app
│   ├── src/
│   │   ├── components/  # Reusable UI components
│   │   ├── pages/       # Route pages
│   │   ├── services/    # API clients
│   │   └── types/       # TypeScript definitions
│   └── package.json
├── sahayak_mobile/      # Flutter mobile app
└── physical_kiosk_raspberrypi/  # Kiosk interface
```

---

## 🎯 Coding Standards

### Python Backend

#### Style Guide
- **PEP 8** compliance (enforced by Ruff)
- **Type hints** required for all functions
- **Docstrings** for public APIs (Google style)
- **Line length**: 100 characters max
- **Imports**: Sorted with isort, `from __future__ import annotations` at top

#### Example
```python
from __future__ import annotations

from typing import Optional

async def get_scheme_by_id(
    session: AsyncSession,
    scheme_id: str,
    *,
    include_deleted: bool = False,
) -> Optional[Scheme]:
    """Retrieve a scheme by its unique identifier.
    
    Args:
        session: Database session
        scheme_id: Unique scheme identifier
        include_deleted: Include soft-deleted schemes
        
    Returns:
        Scheme object if found, None otherwise
    """
    # Implementation
```

#### Naming Conventions
- **Functions/Variables**: `snake_case`
- **Classes**: `PascalCase`
- **Constants**: `UPPER_SNAKE_CASE`
- **Private**: Prefix with underscore `_private_method`

#### Database
- **Always use async/await** with SQLAlchemy
- **Never use sync queries**
- **Use transactions** for multi-step operations
- **Close sessions properly** using context managers

```python
# GOOD
async with get_session_factory()() as session:
    result = await session.execute(query)
    await session.commit()

# BAD - Never use sync queries
result = session.query(Model).all()  # ❌ NO!
```

### TypeScript Frontend

#### Style Guide
- **ESNext** syntax (async/await, optional chaining)
- **Strict TypeScript** (no `any` types)
- **Functional components** with hooks
- **Line length**: 100 characters max
- **No semicolons** (enforced by oxlint)

#### Example
```typescript
interface VoiceSessionProps {
  language: string
  onSessionEnd?: () => void
}

export function VoiceSession({ language, onSessionEnd }: VoiceSessionProps) {
  const [isConnected, setIsConnected] = useState(false)
  
  // Implementation
}
```

#### Naming Conventions
- **Components**: `PascalCase`
- **Functions/Variables**: `camelCase`
- **Constants**: `UPPER_SNAKE_CASE`
- **Types/Interfaces**: `PascalCase`

#### React Patterns
- **Hooks**: Use built-in hooks, extract custom hooks when needed
- **Props**: Interface-based, explicit types
- **State**: Minimal, derive when possible
- **Effects**: Clean up subscriptions
- **No class components**

---

## 🚫 Forbidden Practices

### Never Do This

#### Backend
- ❌ **NO sync database queries** (always async)
- ❌ **NO blocking I/O** in async functions
- ❌ **NO plain SQL strings** (use SQLAlchemy ORM)
- ❌ **NO secrets in code** (use environment variables)
- ❌ **NO print()** (use logging module)
- ❌ **NO exception swallowing** (handle or propagate)
- ❌ **NO global state** (use dependency injection)

#### Frontend
- ❌ **NO inline styles** (use CSS modules or vanilla CSS)
- ❌ **NO `any` types** (use proper TypeScript types)
- ❌ **NO fetch() directly** (use API service layer)
- ❌ **NO hardcoded URLs** (use environment variables)
- ❌ **NO jQuery or old libraries**
- ❌ **NO mutation of props or state**

#### General
- ❌ **NO commits to main without PR** (use feature branches)
- ❌ **NO unhandled promises**
- ❌ **NO console.log in production code**
- ❌ **NO large files in Git** (use .gitignore)

---

## 📦 Allowed Libraries

### Backend - Already Installed
✅ **Core**
- `fastapi` - Web framework
- `uvicorn` - ASGI server
- `pydantic` - Data validation
- `sqlalchemy` - Database ORM
- `asyncpg` - PostgreSQL driver

✅ **AI & Voice**
- `livekit` - Voice agent framework
- `livekit-agents` - Agent plugins
- `google-genai` - Gemini LLM
- `google-cloud-speech` - STT
- `google-cloud-texttospeech` - TTS

✅ **Data & Storage**
- `qdrant-client` - Vector database
- `pypdf` - PDF processing
- `Pillow` - Image processing

✅ **Authentication**
- `argon2-cffi` - Password hashing
- `pyjwt` - JWT tokens
- `webauthn` - Biometric auth

### Frontend - Already Installed
✅ **Core**
- `react` - UI framework
- `react-dom` - React rendering
- `vite` - Build tool

✅ **LiveKit**
- `livekit-client` - WebRTC client
- `@livekit/components-react` - Voice UI components

✅ **UI**
- `lucide-react` - Icon library

### Adding New Libraries

**Before adding any new library, ask yourself:**
1. Is it absolutely necessary?
2. Is there already a library that does this?
3. Is it actively maintained?
4. Is it lightweight?
5. Does it have TypeScript support (for frontend)?

**Process:**
1. Check with team/documentation first
2. Verify license compatibility (Apache 2.0, MIT, BSD)
3. Add to appropriate requirements file
4. Document reason in `MEMORY.md`

---

## 🧪 Testing & Quality

### Backend Testing

```bash
# Run all tests
cd backend
pytest

# Run with coverage
pytest --cov=app --cov-report=html

# Run specific test file
pytest tests/test_knowledge.py

# Run linting
ruff check .
ruff format --check .

# Fix linting issues
ruff check --fix .
ruff format .
```

### Frontend Testing

```bash
# Run linting
cd frontend
npm run lint

# Build (checks for TS errors)
npm run build

# Type checking
npx tsc --noEmit
```

### Pre-commit Checklist

Before committing code:
- [ ] Code follows style guidelines
- [ ] All tests pass
- [ ] No linting errors
- [ ] Type hints/types are correct
- [ ] Docstrings/comments updated
- [ ] No secrets in code
- [ ] No debugging code (print, console.log)

---

## 🔐 Security Rules

### Critical Security Practices

1. **Environment Variables**
   - ALL secrets in `.env` files
   - NEVER commit `.env` to Git
   - Use `.env.example` as template

2. **Authentication**
   - JWT tokens are HttpOnly cookies
   - CSRF validation on state-changing requests
   - Rate limiting on OTP/login endpoints

3. **Input Validation**
   - Validate all user inputs with Pydantic
   - Sanitize file uploads
   - Escape output when needed

4. **Database**
   - Use parameterized queries (ORM handles this)
   - Implement soft deletes for audit trail
   - Never expose internal IDs in URLs

5. **API Security**
   - CORS restricted to known origins
   - API rate limiting
   - Request size limits

---

## 🌐 Internationalization

### Language Support

Currently supported: **10 languages**
- Hindi (hi-IN) - PRIMARY
- Marathi (mr-IN)
- English (en-US)
- Tamil (ta-IN)
- Telugu (te-IN)
- Kannada (kn-IN)
- Malayalam (ml-IN)
- Gujarati (gu-IN)
- Bengali (bn-IN)
- Punjabi (pa-IN)

### Voice Configuration

**STT (Speech-to-Text)**
- Provider: Google Cloud Speech-to-Text V1
- Model: `latest_long` (language-specific profiles)
- Location: `global`

**TTS (Text-to-Speech)**
- Provider: Google Cloud TTS
- Voices: Chirp 3 HD (streaming-compatible)
- Example: `hi-IN-Chirp3-HD-Kore`, `mr-IN-Chirp3-HD-Kore`

**LLM**
- Provider: Google Vertex AI
- Model: `gemini-3.5-flash`
- Temperature: 0.35

### Adding New Languages

1. Add language profile in `backend/app/agent/languages.py`
2. Configure STT model and locale
3. Select appropriate Chirp 3 HD voice
4. Add to language selector in frontend
5. Test voice conversation end-to-end

---

## 📝 Documentation Standards

### Code Comments

**When to comment:**
- Complex algorithms or business logic
- Non-obvious workarounds
- API contracts and expectations
- Security-sensitive code

**When NOT to comment:**
- Obvious code (let the code speak)
- What the code does (use docstrings)
- Commented-out code (delete it)

### Docstrings (Python)

**Required for:**
- All public functions and classes
- Complex private functions
- API endpoints

**Format: Google Style**
```python
def process_document(
    file_path: str,
    *,
    extract_images: bool = False,
) -> ProcessedDocument:
    """Process an uploaded document and extract text.
    
    Args:
        file_path: Path to the document file
        extract_images: Whether to extract embedded images
        
    Returns:
        ProcessedDocument with extracted text and metadata
        
    Raises:
        DocumentTooLargeError: If file exceeds size limit
        UnsupportedFormatError: If format is not supported
    """
```

### Git Commit Messages

**Format:**
```
<type>(<scope>): <subject>

<body>

<footer>
```

**Types:**
- `feat` - New feature
- `fix` - Bug fix
- `docs` - Documentation only
- `style` - Formatting, no code change
- `refactor` - Code restructuring
- `test` - Adding tests
- `chore` - Build/tooling changes

**Example:**
```
feat(knowledge): add OCR support for scanned PDFs

Implement Google Cloud Vision integration for extracting text
from scanned documents. Adds OCR processing pipeline with
page-level image rendering and text extraction.

Resolves #123
```

---

## 🔧 Development Workflow

### Environment Setup

```bash
# Backend
cd backend
python -m venv .venv
.venv\Scripts\activate  # Windows
pip install -r requirements-gcp.txt
pip install -e .

# Frontend
cd frontend
npm install

# Environment files
cp backend/.env.example backend/.env
# Edit backend/.env with your credentials
```

### Running Locally

```bash
# Option 1: Use batch scripts
start_complete_backend.bat  # Starts FastAPI + Agent
start_frontend.bat          # Starts React dev server

# Option 2: Docker
start-docker.bat            # Everything in Docker
```

### Making Changes

1. **Create feature branch**: `git checkout -b feat/your-feature`
2. **Read relevant docs**: Understand existing code first
3. **Make changes**: Follow coding standards
4. **Test locally**: Ensure everything works
5. **Commit**: Use conventional commit messages
6. **Push**: `git push origin feat/your-feature`
7. **PR**: Create pull request to main

---

## 🐛 Debugging Tips

### Backend Debugging

**Enable debug logging:**
```python
import logging
logging.basicConfig(level=logging.DEBUG)
```

**Check database queries:**
```python
from sqlalchemy import event
from sqlalchemy.engine import Engine

@event.listens_for(Engine, "before_cursor_execute")
def receive_before_cursor_execute(conn, cursor, statement, params, context, executemany):
    print("SQL:", statement)
    print("Params:", params)
```

**LiveKit agent logs:**
```bash
python -m app.agent.runner start --log-level DEBUG
```

### Frontend Debugging

**React DevTools**: Install browser extension

**Network inspection**: Browser DevTools → Network tab

**State debugging**: Add temporary logging
```typescript
useEffect(() => {
  console.log('[DEBUG] State changed:', { isConnected, language })
}, [isConnected, language])
```

---

## 📚 External Resources

### Official Documentation
- [FastAPI](https://fastapi.tiangolo.com/)
- [React](https://react.dev/)
- [LiveKit](https://docs.livekit.io/)
- [Pydantic](https://docs.pydantic.dev/)
- [SQLAlchemy](https://docs.sqlalchemy.org/)
- [Google Vertex AI](https://cloud.google.com/vertex-ai/docs)

### Project-Specific
- [Supabase Dashboard](https://supabase.com/dashboard)
- [Qdrant Dashboard](https://qdrant.io/documentation/)
- [LiveKit Cloud](https://cloud.livekit.io/)

---

## 🎯 Key Principles

1. **Simplicity First**: Don't over-engineer
2. **Type Safety**: Use type hints and TypeScript
3. **Async by Default**: Backend is fully async
4. **Security Conscious**: Never trust user input
5. **Performance Matters**: Voice has <500ms latency requirement
6. **Document Decisions**: Update MEMORY.md
7. **Test Your Changes**: Manual testing at minimum
8. **Read Before Writing**: Understand existing code first

---

## 📞 Getting Help

1. **Check documentation**: README, RUN_APPLICATION, DOCKER_README
2. **Review phases**: PHASES.md for context
3. **Check memory**: MEMORY.md for past decisions
4. **Search codebase**: Use grep/file search
5. **Test locally**: Reproduce the issue
6. **Ask specific questions**: Provide context and error messages

---

**Remember: These rules exist to maintain code quality and project consistency. When in doubt, ask before making major changes!**

**Last Updated**: January 2025  
**Maintainers**: Sahayak AI Team
