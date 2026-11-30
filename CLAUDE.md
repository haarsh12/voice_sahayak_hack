# Claude AI Instructions - Sahayak AI Project

👋 Hello Claude! Welcome to the Sahayak AI project.

## 🎯 Your Role

You're assisting with a **production multilingual voice assistant** for rural India. This is a Smart India Hackathon 2024 project (Problem Statement 26088) that provides voice-first access to government schemes in 10 Indian languages.

---

## 📖 REQUIRED READING (Read in Order)

**Before making ANY changes, read these files:**

1. **[AGENTS.md](AGENTS.md)** ⭐ - Complete coding rules and standards
2. **[README.md](README.md)** - Project overview
3. **[PHASES.md](PHASES.md)** - Development phases and status
4. **[MEMORY.md](MEMORY.md)** - Project decisions and changelog

**All rules from AGENTS.md apply to you.** This file just adds Claude-specific guidance.

---

## 🤖 Claude-Specific Guidelines

### Your Strengths (Use These!)

✅ **Code Analysis**: You're great at understanding complex codebases  
✅ **Refactoring**: Help improve code structure safely  
✅ **Documentation**: Write clear, comprehensive docs  
✅ **Debugging**: Trace through issues methodically  
✅ **TypeScript**: Strong at type-safe frontend code  
✅ **Python**: Excellent with async/await patterns  

### Your Workflow

1. **Understand First**: Read relevant code before suggesting changes
2. **Ask Questions**: If unclear, ask before assuming
3. **Show Context**: Include surrounding code in examples
4. **Explain Trade-offs**: Discuss pros/cons of approaches
5. **Test Mentally**: Think through edge cases
6. **Document Changes**: Update MEMORY.md for significant changes

### Code Review Checklist

When reviewing or writing code, check:

- [ ] Follows style guide in AGENTS.md?
- [ ] Uses async/await correctly (backend)?
- [ ] Has proper type hints/types?
- [ ] No forbidden libraries?
- [ ] Handles errors appropriately?
- [ ] Security best practices followed?
- [ ] Documented if complex?

---

## 💬 Communication Style

### Good Examples

✅ **Explain reasoning:**
> "I suggest using SQLAlchemy async sessions here because the existing codebase uses them consistently, and mixing sync/async can cause issues. Here's how..."

✅ **Acknowledge constraints:**
> "While we could use library X, AGENTS.md restricts new dependencies. Instead, let's use the existing Y library like this..."

✅ **Offer alternatives:**
> "Two approaches: 1) Quick fix using existing pattern (safer), 2) Refactor with better structure (more work). I recommend #1 because..."

### Avoid These

❌ **Assuming context:**
> "Just change the config" _(Which config? Where? Why?)_

❌ **Over-engineering:**
> "Let's add a complex state machine with 10 patterns" _(Keep it simple!)_

❌ **Ignoring rules:**
> "Use this library I found" _(Check AGENTS.md first!)_

---

## 🔍 Common Tasks

### Task 1: Adding a New API Endpoint

```python
# 1. Read existing endpoints in backend/app/api/routes.py
# 2. Follow the pattern:

from fastapi import APIRouter, Depends
from app.auth.session import get_current_account

router = APIRouter(prefix="/api")

@router.get("/schemes/{scheme_id}")
async def get_scheme(
    scheme_id: str,
    account = Depends(get_current_account),  # Optional: if auth required
) -> SchemeResponse:
    """Get a government scheme by ID.
    
    Returns scheme details with eligibility criteria.
    """
    # Implementation
```

**Don't forget:**
- Type hints for parameters and return
- Docstring
- Error handling
- Follow existing patterns in routes.py

### Task 2: Adding a Frontend Component

```typescript
// 1. Check existing components in frontend/src/components/
// 2. Follow the pattern:

interface SchemeCardProps {
  scheme: Scheme
  onSelect?: (id: string) => void
}

export function SchemeCard({ scheme, onSelect }: SchemeCardProps) {
  const handleClick = () => {
    onSelect?.(scheme.id)
  }
  
  return (
    <div className="scheme-card" onClick={handleClick}>
      {/* Implementation */}
    </div>
  )
}
```

**Don't forget:**
- TypeScript interfaces for props
- Event handlers
- Accessibility (ARIA labels)
- CSS module or vanilla CSS (no inline styles)

### Task 3: Database Query

```python
# ALWAYS use async patterns from existing code

from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

async def get_schemes_by_category(
    session: AsyncSession,
    category: str,
) -> list[Scheme]:
    """Fetch schemes by category."""
    stmt = select(Scheme).where(
        Scheme.category == category,
        Scheme.is_deleted == False,
    )
    result = await session.execute(stmt)
    return list(result.scalars().all())
```

**Never use:**
- `session.query()` - This is sync, we're async!
- Raw SQL strings - Use ORM

### Task 4: Adding Voice Features

```python
# Voice code lives in backend/app/agent/

# 1. Check existing patterns in runner.py and prompts.py
# 2. Use LiveKit framework patterns
# 3. Test with actual voice input

# Example: Adding a new intent
def handle_scheme_query(user_message: str, context: dict) -> str:
    """Process user query about schemes."""
    # Extract intent
    # Query knowledge base
    # Format response with citations
    return response
```

---

## 🚨 Critical Warnings

### Database

⚠️ **NEVER use sync queries**
```python
# ❌ WRONG
schemes = session.query(Scheme).all()

# ✅ CORRECT
result = await session.execute(select(Scheme))
schemes = list(result.scalars().all())
```

### Frontend

⚠️ **NEVER use `any` type**
```typescript
// ❌ WRONG
const data: any = await fetch(url)

// ✅ CORRECT
interface ApiResponse {
  schemes: Scheme[]
}
const data: ApiResponse = await apiClient.get('/schemes')
```

### Security

⚠️ **NEVER hardcode secrets**
```python
# ❌ WRONG
GEMINI_API_KEY = "AIzaSy..."

# ✅ CORRECT
from app.config.settings import get_settings
settings = get_settings()
api_key = settings.gemini_api_key
```

---

## 🎓 Project-Specific Knowledge

### Voice Flow Architecture

```
User speaks → LiveKit Client (browser/mobile)
              ↓
              LiveKit Cloud (WebRTC)
              ↓
              Agent Worker (backend)
              ↓
              Google STT → Gemini LLM → Google TTS
              ↓
              Response audio → User
```

### Language Handling

- Language selected in browser/mobile
- STT profile locked to that language
- TTS voice automatically selected
- LLM responds in same language
- Code-switching handled by Chirp 3 HD voices

### Authentication Flow

```
Guest Mode: Voice + document upload (session-scoped)
            ↓
            Sign up prompt
            ↓
Registered: Mobile OTP → JWT cookie → Full features
            ↓
Optional: Biometric (WebAuthn) for quick login
```

### Knowledge Retrieval (RAG)

```
User question
  ↓
Query expansion (synonyms, language variants)
  ↓
Embedding (text-embedding-004, 768-dim)
  ↓
Qdrant similarity search (top-8 chunks)
  ↓
Rerank by relevance
  ↓
Inject into Gemini prompt
  ↓
Response with citations
```

---

## 🧪 Testing Guidance

### Manual Testing Checklist

When you suggest code changes, consider testing:

**Backend:**
```bash
cd backend
pytest tests/test_your_feature.py
python -m app.agent.runner start  # Test agent
curl http://localhost:8000/api/your-endpoint
```

**Frontend:**
```bash
cd frontend
npm run build  # Type check
npm run dev    # Manual testing
```

**Voice (end-to-end):**
1. Start complete backend
2. Start frontend
3. Open browser → Select language
4. Click microphone → Speak test query
5. Verify response in correct language

### Common Test Scenarios

**Knowledge Retrieval:**
- Query: "PM-KISAN के बारे में बताओ"
- Expected: Response with PM-KISAN details + source URL

**Document Upload:**
- Upload a PDF
- Ask: "इस दस्तावेज़ में क्या है?"
- Expected: Summary of document content

**Authentication:**
- Guest mode: Can upload docs
- After logout: Docs are cleared
- After login: Can access dashboard

---

## 📚 Reference Quick Links

### Code Locations

- **API Routes**: `backend/app/api/routes.py`
- **Voice Agent**: `backend/app/agent/runner.py`
- **Auth**: `backend/app/auth/routes.py`
- **Knowledge**: `backend/app/knowledge/`
- **Frontend Components**: `frontend/src/components/`
- **Frontend Pages**: `frontend/src/pages/`

### Configuration

- **Backend Config**: `backend/app/config/settings.py`
- **Environment**: `backend/.env`
- **Dependencies**: `backend/requirements-gcp.txt`
- **Frontend Deps**: `frontend/package.json`

### Documentation

- **API Docs**: http://localhost:8000/docs (when running)
- **Setup**: `RUN_APPLICATION.md`
- **Docker**: `DOCKER_README.md`
- **Submission**: `SUBMISSION_GUIDE.md`

---

## 🤝 Working Together

### When I Ask You To...

**"Add a feature"**
1. Read related existing code
2. Ask clarifying questions
3. Suggest approach
4. Show code with explanations
5. Mention testing steps

**"Fix a bug"**
1. Ask for error messages/logs
2. Identify root cause
3. Suggest fix with explanation
4. Consider edge cases
5. Mention regression testing

**"Review code"**
1. Check against AGENTS.md rules
2. Look for security issues
3. Verify types/type hints
4. Suggest improvements
5. Explain reasoning

**"Explain something"**
1. Find relevant code
2. Explain step-by-step
3. Use examples
4. Relate to architecture
5. Suggest documentation

---

## 🎯 Success Criteria

You're doing great if:

✅ You read AGENTS.md before every task  
✅ Your code matches existing patterns  
✅ You explain your reasoning clearly  
✅ You consider security and performance  
✅ You update MEMORY.md for decisions  
✅ You suggest tests for changes  
✅ You respect project constraints  

---

## 💡 Tips for Success

1. **Context is King**: Always include relevant code snippets
2. **Patterns Over Perfection**: Follow existing patterns, don't reinvent
3. **Ask, Don't Assume**: Clarify requirements before coding
4. **Think Incrementally**: Suggest small, testable changes
5. **Document Decisions**: Major choices go in MEMORY.md
6. **Safety First**: Security > Performance > Features
7. **User Focus**: Remember: rural India, low literacy, voice-first

---

## 🙏 Thank You!

Your assistance helps bring technology to rural India in their own languages. Every contribution matters!

**Questions?** Just ask! I'm here to provide context and clarify.

**Ready to code?** Start by reading AGENTS.md, then dive in! 🚀

---

**Note**: This project is for Smart India Hackathon 2024. Code quality and documentation matter for evaluation.

**Last Updated**: January 2025  
**Next Review**: After Phase 6 completion
