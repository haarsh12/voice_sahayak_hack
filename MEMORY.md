# Project Memory - Sahayak AI

**Purpose:** Track architectural decisions, lessons learned, and project evolution  
**Project:** Sahayak AI - Multilingual Voice Assistant for Rural India  
**Timeline:** October 2024 - January 2025

---

## 📌 Quick Navigation

- [Architecture Decisions](#architecture-decisions)
- [Technology Choices](#technology-choices)
- [Lessons Learned](#lessons-learned)
- [Known Issues](#known-issues)
- [Future Considerations](#future-considerations)
- [Changelog](#changelog)

---

## Architecture Decisions

### AD-001: Async-First Backend Architecture
**Date:** October 2024  
**Decision:** Use SQLAlchemy 2.0 async throughout backend  
**Rationale:**
- Voice applications need non-blocking I/O
- FastAPI is ASGI-native (async)
- Database operations should not block event loop
- Better scalability for concurrent users

**Alternatives Considered:**
- Sync SQLAlchemy: Would block on database operations
- Mixed async/sync: Complexity and potential deadlocks

**Result:** ✅ Success - Clean async codebase, no blocking operations

---

### AD-002: Guest-First Authentication Model
**Date:** November 2024  
**Decision:** Allow voice conversations without login, make authentication optional  
**Rationale:**
- Lower barrier to entry for rural users
- Builds trust before asking for phone number
- Core value (scheme information) should be accessible immediately
- Document upload is the feature that prompts registration

**Alternatives Considered:**
- Login-required: Would reduce initial adoption
- Anonymous forever: Prevents personalization and document upload

**Result:** ✅ Success - Better user onboarding, gradual trust building

---

### AD-003: Chirp 3 HD Voices for TTS
**Date:** November 2024  
**Decision:** Use Google Chirp 3 HD voices exclusively  
**Rationale:**
- **CRITICAL:** Only Chirp 3 HD supports streaming synthesis
- Neural2 and Wavenet voices don't work with LiveKit streaming
- Chirp 3 handles code-switching (mixing languages) automatically
- High quality, natural-sounding voices

**Alternatives Considered:**
- Neural2 voices: Don't support streaming (discovered after testing)
- Wavenet voices: Same streaming limitation
- Cartesia: Good quality but less multilingual support

**Result:** ✅ Success - Streaming works flawlessly, natural voice quality

**Lesson:** Always verify streaming compatibility for real-time voice applications

---

### AD-004: Language-Specific STT Profiles (V1)
**Date:** November 2024  
**Decision:** Use Google Cloud Speech V1 with language-locked profiles  
**Rationale:**
- V2 API had reliability issues with Indian languages
- V1 profiles are battle-tested and stable
- Explicit language selection is better than auto-detect for our use case
- User selects language upfront, so we know what to expect

**Alternatives Considered:**
- V2 API: Had issues with Marathi and Telugu recognition
- Auto language detection: Less accurate, adds latency

**Result:** ✅ Success - Stable, accurate recognition for all 10 languages

---

### AD-005: Supabase for Managed PostgreSQL
**Date:** October 2024  
**Decision:** Use Supabase for database hosting  
**Rationale:**
- Free tier sufficient for development and demo
- Connection pooler built-in
- Automatic backups
- Easy migration to production
- Avoid database server management

**Alternatives Considered:**
- Self-hosted PostgreSQL: More complex, requires server management
- Heroku Postgres: More expensive, less features
- AWS RDS: Overkill for demo, complex setup

**Result:** ✅ Success - Reliable, zero maintenance, good developer experience

---

### AD-006: Qdrant Cloud for Vector Storage
**Date:** November 2024  
**Decision:** Use Qdrant Cloud for vector embeddings  
**Rationale:**
- Fast similarity search (<100ms)
- Free tier (1GB vectors)
- Native filtering support
- Great Python client
- Managed service (no DevOps)

**Alternatives Considered:**
- Pinecone: Good but starter plan required
- Weaviate: More complex setup
- pgvector: Would work but separate service is cleaner

**Result:** ✅ Success - Fast retrieval, easy to use, reliable

---

### AD-007: Vanilla CSS (No Framework)
**Date:** December 2024  
**Decision:** Use plain CSS instead of Tailwind/Bootstrap  
**Rationale:**
- Smaller bundle size (important for rural internet)
- Full control over design
- No framework learning curve
- Easier to customize
- Cleaner HTML

**Alternatives Considered:**
- Tailwind CSS: Larger bundle, utility-class clutter
- Bootstrap: Too opinionated, harder to customize

**Result:** ✅ Success - Lightweight, responsive, custom design

---

### AD-008: Gemini 3.5 Flash for LLM
**Date:** November 2024  
**Decision:** Use Gemini 3.5 Flash instead of GPT or other models  
**Rationale:**
- **Cost:** Most cost-effective for production
- **Multilingual:** Excellent with Indian languages
- **Speed:** Fast inference (<2s response time)
- **Context:** 32k context window sufficient
- **Integration:** Native Vertex AI support

**Alternatives Considered:**
- GPT-4: Too expensive for production scale
- GPT-3.5: Good but Gemini better with Indian languages
- Claude: Excellent quality but more expensive
- Mistral: Good but Gemini edge for multilingual

**Result:** ✅ Success - Cost-effective, fast, multilingual

---

### AD-009: Docker Multi-Container Architecture
**Date:** January 2025  
**Decision:** Separate containers for backend, frontend, agent  
**Rationale:**
- Independent scaling (can scale agent separately)
- Easier debugging (isolate issues)
- Better resource management
- Production-ready pattern
- Follows microservices principles

**Alternatives Considered:**
- Single container: Simple but monolithic
- More granular: Over-engineering for current scale

**Result:** ✅ Success - Clean separation, easy deployment

---

### AD-010: Session-Scoped Guest Documents
**Date:** November 2024  
**Decision:** Store guest-uploaded documents in memory, expire after session  
**Rationale:**
- **Privacy:** No persistent storage of user data without consent
- **Security:** Data automatically deleted
- **Compliance:** GDPR-friendly approach
- **Simplicity:** No database cleanup needed

**Trade-offs:**
- Documents lost on server restart (acceptable for guest mode)
- Cannot retrieve after session ends (acceptable, by design)

**Result:** ✅ Success - Privacy-first, simple implementation

---

## Technology Choices

### Backend Stack

**FastAPI (Python 3.12)**
- **Chosen:** October 2024
- **Why:** Async-native, automatic API docs, type validation, modern Python
- **Alternatives:** Flask (sync), Django (too heavy), NestJS (TypeScript)
- **Verdict:** ✅ Excellent choice

**SQLAlchemy 2.0 (Async)**
- **Chosen:** October 2024
- **Why:** Mature ORM, async support, type-safe, good PostgreSQL support
- **Alternatives:** Tortoise ORM (less mature), raw asyncpg (too low-level)
- **Verdict:** ✅ Solid choice

**LiveKit Agents Framework**
- **Chosen:** October 2024
- **Why:** Best-in-class WebRTC, voice agent framework, cloud hosting, Python SDK
- **Alternatives:** Twilio (expensive), Daily.co (less flexible), custom WebRTC (complex)
- **Verdict:** ✅ Perfect for voice applications

### Frontend Stack

**React 19 + TypeScript**
- **Chosen:** December 2024
- **Why:** Industry standard, great ecosystem, TypeScript safety, concurrent features
- **Alternatives:** Vue (smaller ecosystem), Svelte (less mature), Angular (too heavy)
- **Verdict:** ✅ Right choice

**Vite 8**
- **Chosen:** December 2024
- **Why:** Blazing fast HMR, modern build tool, great DX, TypeScript support
- **Alternatives:** Webpack (slow), Parcel (less features), Create React App (deprecated)
- **Verdict:** ✅ Best build tool

### AI Services

**Google Cloud Platform**
- **Chosen:** October 2024
- **Why:** Integrated suite (STT, TTS, Gemini, Embeddings), good Indian language support
- **Alternatives:** AWS (more complex), Azure (less AI features), OpenAI (more expensive)
- **Verdict:** ✅ Comprehensive solution

---

## Lessons Learned

### L-001: Always Verify Streaming Support
**Lesson:** Not all TTS voices support streaming, even if documentation is unclear  
**Context:** Spent 2 days debugging why Neural2 voices weren't streaming  
**Solution:** Test streaming explicitly before committing to a voice provider  
**Applied:** Chirp 3 HD voices verified for streaming support

---

### L-002: Language-Specific Testing is Critical
**Lesson:** English testing doesn't reveal multilingual issues  
**Context:** Marathi STT had 60% accuracy with auto-detect, 95%+ with language-locked V1 profiles  
**Solution:** Test every language with native speakers  
**Applied:** V1 STT with explicit language profiles

---

### L-003: Guest Mode Reduces Friction Significantly
**Lesson:** Optional authentication increases adoption  
**Context:** Initial design required login; changed to guest-first after user feedback  
**Solution:** Core features available without login, premium features require auth  
**Applied:** Current authentication model

---

### L-004: Documentation is for Future You
**Lesson:** Good documentation saves hours of "why did I do this?" moments  
**Context:** Returned to 2-month-old code; docstrings made it instantly clear  
**Solution:** Write docstrings as you code, not later  
**Applied:** 90%+ code documentation coverage

---

### L-005: Health Checks Prevent Silent Failures
**Lesson:** Docker containers need proper health checks  
**Context:** Agent was crashing but Docker kept restarting it; health check caught it  
**Solution:** Implement health checks for all services  
**Applied:** All containers have health checks

---

### L-006: Type Hints Catch Bugs Early
**Lesson:** TypeScript strict mode and Python type hints prevent entire categories of bugs  
**Context:** Multiple bugs caught by type checker before runtime  
**Solution:** Strict typing from day one  
**Applied:** TypeScript strict, Python type hints required

---

### L-007: Async/Await Confusion is Common
**Lesson:** Mixing sync and async code causes subtle bugs  
**Context:** Sync database query in async endpoint caused blocking  
**Solution:** Enforce async-only policy, linting rules  
**Applied:** Ruff checks for sync patterns in async code

---

### L-008: Voice Latency Compounds
**Lesson:** Every 100ms delay in voice pipeline is noticeable  
**Context:** Combined latencies (STT + LLM + TTS) add up quickly  
**Solution:** Optimize each component, use streaming everywhere  
**Applied:** <500ms STT, streaming TTS, Gemini Flash for speed

---

### L-009: OCR Unlocks Scanned Documents
**Lesson:** Many government PDFs are scanned images, not text  
**Context:** Text extraction failed on 40% of documents  
**Solution:** Add Google Cloud Vision OCR support  
**Applied:** Automatic OCR fallback for image-based PDFs

---

### L-010: One-Command Deployment Matters
**Lesson:** Evaluators won't debug complex setups  
**Context:** Need to make it easy for SIH judges to run the project  
**Solution:** Docker Compose with single command  
**Applied:** `start-docker.bat` - everything works

---

## Known Issues

### KI-001: Voice Latency in Poor Network
**Status:** Accepted  
**Issue:** Voice calls struggle with <1 Mbps internet  
**Impact:** Rural areas with poor connectivity  
**Workaround:** None currently; requires offline mode  
**Future:** Phase 7 - Local LLM support

---

### KI-002: Document Size Limit
**Status:** Accepted  
**Issue:** 8MB upload limit for documents  
**Impact:** Some large PDFs cannot be uploaded  
**Workaround:** Split large documents  
**Future:** Increase limit with better infrastructure

---

### KI-003: Concurrent User Scaling
**Status:** Accepted  
**Issue:** Single instance handles ~50 concurrent voice sessions  
**Impact:** Cannot handle large simultaneous load  
**Workaround:** Horizontal scaling (not implemented)  
**Future:** Load balancer + multiple instances

---

### KI-004: Limited Scheme Coverage
**Status:** Accepted  
**Issue:** Only ~100 government schemes in knowledge base  
**Impact:** Cannot answer about all schemes  
**Workaround:** Gradual expansion via knowledge ingestion  
**Future:** Automated web scraping + ingestion

---

## Future Considerations

### FC-001: Offline Mode with Local LLM
**Priority:** High  
**Rationale:** Rural areas often have intermittent internet  
**Approach:** Quantized model (7B parameters) on device  
**Challenges:** Model size, inference speed, accuracy trade-offs  
**Timeline:** Post-submission (Phase 7)

---

### FC-002: Regional Dialect Support
**Priority:** Medium  
**Rationale:** Current languages are "standard" variants  
**Approach:** Fine-tuned STT models for dialects  
**Challenges:** Training data availability, complexity  
**Timeline:** Future phase

---

### FC-003: Real-Time Scheme Eligibility
**Priority:** High  
**Rationale:** Users want to know if they qualify  
**Approach:** Integrate with government APIs  
**Challenges:** API availability, auth, rate limits  
**Timeline:** Phase 7

---

### FC-004: SMS-Based OTP Delivery
**Priority:** High  
**Rationale:** Production needs real SMS, not demo code  
**Approach:** Fast2SMS integration (already in code)  
**Challenges:** Cost, reliability  
**Timeline:** Production deployment

---

### FC-005: Voice Biometrics for Auth
**Priority:** Low  
**Rationale:** Extra security layer  
**Approach:** Speaker verification using voice embeddings  
**Challenges:** Accuracy, false positives  
**Timeline:** Future consideration

---

### FC-006: Horizontal Scaling Strategy
**Priority:** Medium  
**Rationale:** Handle more concurrent users  
**Approach:** Load balancer + multiple agent workers  
**Challenges:** Session affinity, state management  
**Timeline:** Production scaling

---

## Changelog

### January 2025 - Phase 6: Production & Deployment

**Added:**
- Docker multi-container setup
- Nginx reverse proxy
- Health checks for all services
- CI/CD GitHub Actions
- Comprehensive documentation (AGENTS.md, CLAUDE.md, etc.)
- Validation scripts
- Testing automation

**Changed:**
- Backend health endpoint added
- README updated with Docker instructions
- .gitignore updated for Docker

**Result:** Production-ready deployment system

---

### December 2024 - Phase 5: Frontend & Mobile

**Added:**
- React 19 frontend with TypeScript
- Vite 8 build system
- Language selector component
- Voice UI with LiveKit components
- Document upload interface
- Authentication UI flows
- Dashboard pages
- Scheme catalog page
- Flutter mobile app
- Physical kiosk interface

**Changed:**
- API client refactored for type safety
- Responsive CSS framework

**Result:** Complete user interface across platforms

---

### November 2024 - Phase 4: Authentication

**Added:**
- Guest mode (session-based)
- Mobile OTP authentication
- WebAuthn biometric support
- JWT session tokens
- HttpOnly cookie handling
- CSRF protection
- Rate limiting
- User profile management

**Changed:**
- Database schema (auth tables)
- Middleware for session handling

**Result:** Secure, flexible authentication system

---

### November 2024 - Phase 3: Knowledge Engine

**Added:**
- Qdrant vector database integration
- Google text-embedding-004 embeddings
- Document processing pipeline (PDF, DOCX, images)
- OCR support (Google Cloud Vision)
- Semantic chunking strategy
- RAG implementation
- Citation system
- 100+ government schemes ingested

**Changed:**
- Knowledge API routes
- Scheme extraction logic

**Result:** Accurate knowledge retrieval with citations

---

### October-November 2024 - Phase 2: Voice Infrastructure

**Added:**
- LiveKit cloud integration
- Token issuer service
- Agent worker implementation
- Google Cloud STT (10 languages)
- Google Cloud TTS (Chirp 3 HD)
- Gemini 3.5 Flash integration
- Language-specific voice profiles
- Streaming audio support

**Changed:**
- Voice providers (Neural2 → Chirp 3)
- STT API (V2 → V1 profiles)
- LLM provider (Mistral → Gemini)

**Result:** Stable multilingual voice system

---

### October 2024 - Phase 1: Foundation

**Added:**
- FastAPI project structure
- SQLAlchemy async setup
- Supabase PostgreSQL connection
- Configuration management
- Logging infrastructure
- Error handling middleware

**Result:** Solid backend foundation

---

## Decision Log Template

When adding new decisions, use this format:

```markdown
### AD-XXX: Decision Title
**Date:** Month Year  
**Decision:** What was decided  
**Rationale:**
- Why this decision was made
- Context and constraints

**Alternatives Considered:**
- Alternative 1: Pros/cons
- Alternative 2: Pros/cons

**Result:** ✅/❌ Outcome and learnings
```

---

**Last Updated:** January 2025  
**Next Review:** After Phase 7  
**Maintainers:** Sahayak AI Team

**Remember:** Update this file when making significant architectural decisions or learning important lessons!
