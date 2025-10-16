# AI Functional Medicine Doctor

A comprehensive web application for personalized health recommendations and wellness tracking. This AI-powered functional medicine assistant provides multi-user support, family health profiles, automated health data collection from Whoop devices, and intelligent health consultations.

## Features

### 🤖 AI Health Consultations
- Powered by OpenAI GPT-4o-mini
- "Dr. Wellness" persona with functional medicine expertise
- Conversation memory with RAG (Retrieval-Augmented Generation)
- Voice input/output capabilities
- Medical disclaimers and safety measures

### 👨‍👩‍👧‍👦 Family Health Management
- Multi-user authentication via Replit Auth
- Family member profiles with comprehensive health data
- Admin-controlled access whitelist
- Secure data isolation per user

### 📊 Health Data Integration
- **Whoop Integration**: Automatic sync of recovery, sleep, cycles, and workout data
- **Manual Entry**: Vitals, physical stats, DNA/genetics, medications
- **DNA Upload**: Support for genetic data files
- **JSONB Storage**: Flexible health data structure

### 💬 Consultation System
- User-controlled "Save as Recommendation" feature
- Persistent conversation history
- Feedback system for quality improvement
- Consultation review and management

### 🎨 Modern UI/UX
- Hybrid Material Design 3 & Apple HIG
- Light/dark mode support
- Mobile-first responsive design
- Custom medical-themed color palette

## Tech Stack

### Frontend
- **Framework**: React 18 with TypeScript
- **Build Tool**: Vite
- **Routing**: Wouter
- **State Management**: TanStack Query v5
- **UI Components**: Shadcn/ui (Radix UI primitives)
- **Styling**: Tailwind CSS v4

### Backend
- **Runtime**: Node.js with Express.js
- **Language**: TypeScript
- **Database**: PostgreSQL (Neon serverless)
- **ORM**: Drizzle ORM
- **Auth**: Replit Auth with OpenID Connect
- **Session**: Express Session with PostgreSQL store

### AI/LLM
- **Provider**: OpenAI API (GPT-4o-mini)
- **Architecture**: RAG with conversation memory
- **Privacy**: Data anonymization before API calls

### External APIs
- **Whoop API v2**: Health metrics integration
- **OpenAI**: AI consultations

## Quick Start

### Development

1. **Install dependencies:**
   ```bash
   npm install
   ```

2. **Set up environment variables:**
   ```bash
   cp .env.example .env
   # Edit .env with your credentials
   ```

3. **Initialize database:**
   ```bash
   npm run db:push
   ```

4. **Start development server:**
   ```bash
   npm run dev
   ```

   Application runs on http://localhost:5000

### Production Build

```bash
npm run build
npm start
```

## Deployment

See [DEPLOY.md](./DEPLOY.md) for detailed deployment instructions to:
- ✅ Vercel (recommended for Whoop OAuth)
- ✅ Your own server
- ✅ Other cloud providers (Railway, Render, Fly.io, Netlify)

**Note**: Whoop OAuth currently requires deployment to a non-Replit platform due to Whoop's domain restrictions.

## Environment Variables

See [.env.example](./.env.example) for all required environment variables:

- **Database**: Neon PostgreSQL credentials
- **Session**: Secret for session encryption
- **Admin**: Email for initial admin user
- **OpenAI**: API key and base URL
- **Whoop**: Client ID and secret

## Project Structure

```
├── client/                 # React frontend
│   ├── src/
│   │   ├── components/    # UI components
│   │   ├── pages/         # Page components
│   │   ├── lib/           # Utilities and config
│   │   └── hooks/         # Custom React hooks
├── server/                # Express backend
│   ├── routes.ts          # API routes
│   ├── storage.ts         # Database operations
│   ├── auth.ts            # Authentication
│   └── services/          # External API integrations
├── shared/                # Shared types and schemas
│   └── schema.ts          # Database schema (Drizzle)
└── design_guidelines.md   # UI/UX design system
```

## Key Features Explained

### Whoop Integration
- **OAuth 2.0**: Secure authorization flow
- **API v2**: Latest Whoop API (migrated October 2025)
- **Auto-sync**: Recovery, sleep, cycles, workout data
- **Token Management**: Automatic refresh token handling

### AI Consultation System
- **Context-aware**: Accesses user and family health data
- **Memory**: Remembers past 20 conversations via RAG
- **Privacy**: Anonymizes sensitive data before API calls
- **Voice**: Speech-to-text input, text-to-speech output

### Access Control
- **Whitelist System**: Admin manages allowed email addresses
- **Secure Sessions**: PostgreSQL-backed session storage
- **Data Isolation**: Users only access their own data
- **Family Sharing**: Controlled access to family member profiles

## Database Schema

Key tables:
- `users`: User accounts and profiles
- `family_members`: Family health profiles (JSONB health data)
- `whoop_data`: Whoop API sync data
- `consultations`: Saved consultation history
- `conversation_memory`: AI conversation history for RAG
- `whitelist_emails`: Access control

## Development Notes

### Whoop API Migration (v1 → v2)
- Completed October 2025
- UUIDs for sleep/workout resources (previously integers)
- Enhanced data models and error handling
- Backwards compatible via `activityV1Id` fields

### Known Issues
- **Whoop OAuth on Replit**: Currently blocked by Whoop's domain restrictions
  - ✅ Solution: Deploy to Vercel/other platform
  - Proxy architecture available but Whoop blocks Replit referrers

## Contributing

This is a personal health application. For modifications:
1. Fork the repository
2. Create a feature branch
3. Make changes with tests
4. Submit pull request

## Security

- Never commit `.env` files
- Use strong `SESSION_SECRET` (generate: `openssl rand -base64 32`)
- Enable HTTPS in production
- Review Whoop/OpenAI API usage limits
- Implement rate limiting for production

## License

MIT

## Support

For issues or questions:
- Check [DEPLOY.md](./DEPLOY.md) for deployment help
- Review [replit.md](./replit.md) for architecture details
- See [design_guidelines.md](./design_guidelines.md) for UI/UX specs

---

Built with ❤️ for personal health and wellness management
