# 🚀 Deployment Package - AI Functional Medicine Doctor

This folder contains everything you need to deploy your application to GitHub and Vercel.

## 📦 What's Included

All source code and configuration files needed for production deployment:

- ✅ Frontend code (`client/`)
- ✅ Backend code (`server/`)
- ✅ Shared schemas (`shared/`)
- ✅ All configuration files
- ✅ Deployment configs (vercel.json, .env.example)
- ✅ Documentation (README.md, DEPLOY.md)
- ✅ Helper script (deploy-to-github.sh)

## 🎯 Quick Start - 3 Steps to Deploy

### Step 1: Create GitHub Repository

1. Go to https://github.com/new
2. Create a new repository (e.g., "ai-functional-medicine-doctor")
3. **DO NOT** initialize with README
4. Copy the repository URL

### Step 2: Push to GitHub

**Option A - Using Helper Script:**
```bash
cd deployment-package
./deploy-to-github.sh
```

**Option B - Manual:**
```bash
cd deployment-package
git init
git add .
git commit -m "Initial deployment"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git push -u origin main
```

### Step 3: Deploy to Vercel

1. Go to https://vercel.com/dashboard
2. Click "Add New Project"
3. Import your GitHub repository
4. Configure:
   - Framework: **Other**
   - Build Command: `npm run build`
   - Output Directory: `dist`
   - Install Command: `npm install`

5. Add Environment Variables (click "Environment Variables"):
   ```
   DATABASE_URL=your-neon-database-url
   PGHOST=your-host.neon.tech
   PGDATABASE=your-database
   PGUSER=your-user
   PGPASSWORD=your-password
   PGPORT=5432
   SESSION_SECRET=generate-with-openssl-rand-base64-32
   ADMIN_EMAIL=your-admin-email
   AI_INTEGRATIONS_OPENAI_API_KEY=sk-your-key
   AI_INTEGRATIONS_OPENAI_BASE_URL=https://api.openai.com/v1
   WHOOP_CLIENT_ID=your-whoop-client-id
   WHOOP_CLIENT_SECRET=your-whoop-client-secret
   ```

6. Click "Deploy"

### Step 4: Configure Whoop

Once deployed:
1. Get your Vercel URL (e.g., `https://your-app.vercel.app`)
2. Go to Whoop Developer Portal
3. Update Redirect URI to: `https://your-app.vercel.app/api/whoop/callback`
4. Save changes

**Whoop OAuth will now work perfectly!** ✅

## 📚 Documentation

- **`README.md`** - Full project documentation
- **`DEPLOY.md`** - Detailed deployment guide
- **`.env.example`** - All environment variables explained

## 🔄 Future Updates

To update your deployed app:
1. Make changes in Replit
2. Copy to `deployment-package`
3. Push to GitHub:
   ```bash
   cd deployment-package
   git add .
   git commit -m "Update description"
   git push
   ```
4. Vercel auto-deploys!

## ⚠️ Important Notes

- **DO NOT commit `.env` files** (they're already in .gitignore)
- Generate a new `SESSION_SECRET` for production
- Use the same Neon database or migrate data if using a new one
- Check Vercel build logs if deployment fails

## 📞 Need Help?

- See `DEPLOY.md` for troubleshooting
- Check Vercel docs: https://vercel.com/docs
- Review `replit.md` for architecture details

---

Your app is ready to go live! 🎉
