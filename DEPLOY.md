# Deployment Guide - AI Functional Medicine Doctor

This guide will help you deploy your application to Vercel and connect it to GitHub.

## Prerequisites

- GitHub account
- Vercel account (sign up at https://vercel.com)
- Neon PostgreSQL database (current database can be used)
- OpenAI API key
- Whoop API credentials

## Step 1: Push to GitHub

### Option A: Create New Repository on GitHub

1. **Create a new repository on GitHub:**
   - Go to https://github.com/new
   - Name it (e.g., "ai-functional-medicine-doctor")
   - Choose Private or Public
   - **DO NOT** initialize with README, .gitignore, or license
   - Click "Create repository"

2. **Push your code from Replit:**
   ```bash
   # Add your GitHub repository as remote
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
   
   # Push to GitHub
   git add .
   git commit -m "Initial commit - AI Functional Medicine Doctor"
   git branch -M main
   git push -u origin main
   ```

### Option B: Use Replit's Git Integration

1. Open Replit's Version Control panel
2. Click "Connect to GitHub"
3. Follow prompts to create/connect repository
4. Push all changes

## Step 2: Deploy to Vercel

### Method 1: Vercel CLI (Recommended)

1. **Install Vercel CLI in Replit:**
   ```bash
   npm i -g vercel
   ```

2. **Login to Vercel:**
   ```bash
   vercel login
   ```

3. **Deploy:**
   ```bash
   vercel
   ```
   - Follow prompts
   - Link to existing project or create new
   - Vercel will auto-detect settings

### Method 2: Vercel Dashboard (Easier)

1. **Go to https://vercel.com/dashboard**

2. **Click "Add New Project"**

3. **Import from GitHub:**
   - Select your repository
   - Click "Import"

4. **Configure Project:**
   - Framework Preset: **Other**
   - Build Command: `npm run build`
   - Output Directory: `dist`
   - Install Command: `npm install`

5. **Add Environment Variables:**
   Click "Environment Variables" and add ALL variables from `.env.example`:

   **Database (Neon):**
   - `DATABASE_URL`
   - `PGHOST`
   - `PGDATABASE`
   - `PGUSER`
   - `PGPASSWORD`
   - `PGPORT`

   **Session:**
   - `SESSION_SECRET` (generate new: `openssl rand -base64 32`)

   **Admin:**
   - `ADMIN_EMAIL`

   **OpenAI:**
   - `AI_INTEGRATIONS_OPENAI_API_KEY`
   - `AI_INTEGRATIONS_OPENAI_BASE_URL`

   **Whoop:**
   - `WHOOP_CLIENT_ID`
   - `WHOOP_CLIENT_SECRET`

6. **Deploy:**
   - Click "Deploy"
   - Wait for build to complete (~2-3 minutes)

## Step 3: Update Whoop Redirect URI

1. **Get your Vercel URL** (e.g., `https://your-app.vercel.app`)

2. **Update Whoop Developer Portal:**
   - Go to https://developer.whoop.com
   - Select your application
   - Update Redirect URI to: `https://your-app.vercel.app/api/whoop/callback`
   - Save changes

3. **Test Whoop OAuth:**
   - Visit your Vercel app
   - Try connecting Whoop
   - Should work without "request_forbidden" error! ✅

## Step 4: Database Migration (if needed)

If using a new database:

```bash
# From your Vercel deployment or locally with Vercel env
npm run db:push
```

## Step 5: Verify Deployment

1. **Test the application:**
   - Visit your Vercel URL
   - Login with Replit Auth or whitelisted email
   - Test AI consultation
   - Test Whoop connection (should work!)
   - Test family member management

2. **Check logs:**
   - Go to Vercel Dashboard → Your Project → Logs
   - Monitor for any errors

## Continuous Deployment

Every time you push to GitHub `main` branch:
- Vercel automatically rebuilds and deploys
- Zero downtime deployments
- Rollback available in Vercel dashboard

## Development Workflow

1. **Develop on Replit:**
   - Make changes in Replit
   - Test locally

2. **Push to GitHub:**
   ```bash
   git add .
   git commit -m "Description of changes"
   git push
   ```

3. **Auto-deploy to Vercel:**
   - Vercel detects push
   - Automatically builds and deploys
   - Live in ~2-3 minutes

## Troubleshooting

### Build Fails
- Check Vercel build logs
- Ensure all environment variables are set
- Verify `package.json` scripts are correct

### Database Connection Issues
- Verify all `PG*` environment variables
- Check `DATABASE_URL` format
- Ensure Neon database allows connections from Vercel IPs

### Whoop OAuth Still Fails
- Verify redirect URI in Whoop portal matches exactly
- Check `WHOOP_CLIENT_ID` and `WHOOP_CLIENT_SECRET`
- Ensure Whoop app is approved/active

### Session Issues
- Verify `SESSION_SECRET` is set
- For production, ensure it's a strong random value

## Redeploying to Replit (Future)

Once Whoop support resolves Replit domain issue:

1. Update Whoop redirect URI back to Replit domain
2. Continue development on Replit
3. Optionally keep Vercel for production or deactivate

## Support

- Vercel Docs: https://vercel.com/docs
- Neon Docs: https://neon.tech/docs
- Whoop API: https://developer.whoop.com/docs
