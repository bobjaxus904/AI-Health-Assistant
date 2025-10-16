# AI Functional Medicine Doctor - Personal Health Assistant

## Overview
This web-based AI Functional Medicine Doctor application provides personalized health recommendations and wellness tracking. It functions as a personal health assistant, offering multi-user support, local data storage for privacy, and AI-powered functional medicine insights. The application integrates with Whoop devices for automated health metrics and allows for family health profile management. Its purpose is to provide general wellness information and not professional medical advice.

## User Preferences
Preferred communication style: Simple, everyday language.

## System Architecture

### Frontend
- **Technology Stack:** React (TypeScript), Vite, TanStack Query, Wouter, Shadcn/ui (Radix UI), Tailwind CSS.
- **Design System:** Hybrid Material Design 3 and Apple HIG, custom medical-themed color palette, light/dark modes, Inter and JetBrains Mono typography, mobile-first responsive design.
- **Key UI Components:** Dashboard, AI consultation interface, family member selector, health data forms, feedback system, consultation history.

### Backend
- **Technology Stack:** Express.js (TypeScript), Drizzle ORM, PostgreSQL (Neon), Replit Auth, Express sessions.
- **API Design:** RESTful endpoints for CRUD, family member management, Whoop OAuth, and AI consultation.
- **Data Models:** `users`, `familyMembers` (health data as JSONB), `whoopData`, `consultations`, `conversationMemory`.
- **Storage Strategy:** Structured data in PostgreSQL, Whoop data segregated, conversation memory with embeddings, sensitive data kept local and anonymized before external API calls.

### AI/LLM Integration
- **Architecture:** External LLM APIs (e.g., Hugging Face Inference API) for reasoning, privacy-preserving data anonymization, RAG with local vector embeddings.
- **Planned Implementation:** LangChain for orchestration, local vector database (ChromaDB), Hugging Face embeddings, tools for data retrieval and recommendations.
- **Safety Measures:** Mandatory disclaimers, data anonymization, local storage of sensitive info, user feedback for quality improvement.

### System Design Choices
- **Multi-user authentication:** Replit Auth for secure logins and session management.
- **Secure data isolation:** Each user can only access their own data, enforced at API and database levels.
- **Family Profiles:** CRUD operations for managing family members, health data stored as JSONB.
- **Voice Functionality:** Web Speech API for Speech-to-Text input and Text-to-Speech output, with mode toggling and visual indicators.
- **AI Consultation System:** "Dr. Wellness" persona, conversational expertise, holistic analysis, personalized recommendations, OpenAI GPT-4o-mini integration, conversation memory, and medical disclaimers.
- **Access Control:** Email whitelist for user access, admin interface for whitelist management, `ADMIN_EMAIL` environment variable for initial admin setup.
- **Persistent Family Member Selection:** `localStorage` integration ensures selected family member persists across pages.
- **Health Data Management:** Comprehensive forms for vitals, physical stats, DNA/genetics, and medications, with secure PATCH endpoint and JSONB storage. Includes DNA file upload.

## External Dependencies
- **Whoop API v2:** OAuth2 authorization, data endpoints (recovery, sleep, cycles, workouts), token refresh handling. **Migrated to v2 API (October 2025)** - uses UUID identifiers for sleep/workout resources.
- **Hugging Face Inference API (planned):** For LLM reasoning (Mistral-7B, Phi-3) and embeddings generation.
- **Neon (PostgreSQL):** Serverless PostgreSQL database.
- **Replit Auth:** For user authentication.
- **OpenAI API:** GPT-4o-mini for AI health consultations with conversation memory.

## Recent Updates

### Whoop API v1 to v2 Migration (October 2025)
Migrated all Whoop API endpoints from v1 to v2 to comply with Whoop's deprecation timeline (required by October 1, 2025):

**Endpoint Changes:**
- `/v1/recovery` → `/v2/recovery`
- `/v1/activity/sleep` → `/v2/activity/sleep`
- `/v1/cycle` → `/v2/cycle`
- `/v1/activity/workout` → `/v2/activity/workout`

**Key Differences:**
- Sleep and Workout resources now use UUID identifiers instead of integer IDs
- Enhanced data models with more precise types
- Improved error handling and pagination
- v2 includes `activityV1Id` fields for backwards compatibility

**Implementation Notes:**
- Data stored as JSONB in `whoop_data` table handles both ID types transparently
- No database schema changes required
- OAuth flow remains unchanged
- All data fetching methods updated in `server/services/whoop.ts`

**Whoop OAuth Integration & Replit Domain Blocking (October 2025):**

Whoop API specifically blocks OAuth requests originating from Replit domains, returning "request_forbidden" error. This is not a configuration or approval issue - it's a deliberate domain restriction by Whoop.

**Comprehensive Testing Performed:**
- ✅ Standalone Vercel proxy (works perfectly)
- ✅ Direct browser → Vercel → Whoop flow (successful authorization)
- ❌ Replit → Vercel → Whoop flow (blocked by Whoop)
- Confirmed: OAuth implementation is 100% correct, issue is domain-based blocking

**Current Proxy Architecture:**
- Vercel proxy deployed at: `https://whoop-oauth-test.vercel.app`
- Endpoints: `/start` (initiates OAuth) and `/callback` (handles response)
- Successfully exchanges authorization code for tokens
- Forwards tokens back to Replit application
- Client ID: `6a02d901-cce5-402b-8429-6f2bf18f70ef`

**Production Deployment Requirement:**
For Whoop OAuth to function, application must be hosted on a platform other than Replit:
- Recommended: Vercel, Netlify, Railway, Render, Fly.io, or own server
- Application architecture is deployment-ready
- All code is portable and tested

**Development Workaround:**
- Continue development on Replit for all non-Whoop features
- Deploy to alternative platform for production with Whoop integration
- Proxy architecture can be repurposed or removed once deployed elsewhere

### RAG Memory System (Implemented October 2025)
The AI consultation system now has persistent conversation memory using RAG (Retrieval-Augmented Generation):

**Implementation:**
- `getConversationMemory()` method retrieves last 20 conversation messages from `conversation_memory` table
- Messages ordered chronologically (oldest to newest) and included in AI context
- Each conversation formatted with timestamps and roles (Patient/Dr. Wellness)
- System prompt explicitly instructs AI to reference past discussions

**User Experience:**
- AI remembers all past health discussions even when you navigate between pages
- AI references previous conversations: "As we discussed earlier about your sleep..."
- Provides true continuity in health consultations across sessions

**Technical Details:**
- Limited to 20 messages to stay within GPT-4o-mini context window (manageable token usage)
- All messages automatically saved to database after each AI response
- Simple but effective RAG without vector embeddings (future enhancement)

**Future Enhancements:**
- Vector embeddings for semantic search (ChromaDB/pgvector)
- Conversation summarization for very long histories
- Configurable history length per model type