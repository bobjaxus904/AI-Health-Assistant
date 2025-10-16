# 🎯 START HERE - Quick Deployment Guide

## What is This?

This folder contains your **complete AI Functional Medicine Doctor application** ready for GitHub and Vercel deployment.

## ⚡ Super Quick Deploy (3 Commands)

```bash
# 1. Navigate to this folder
cd deployment-package

# 2. Run the deployment script
./deploy-to-github.sh

# 3. Go to vercel.com and import your GitHub repo
```

That's it! 🎉

## 📋 What You'll Need

Before starting, have these ready:

1. **GitHub account** - Create one at https://github.com/join
2. **Vercel account** - Sign up at https://vercel.com (use GitHub login)
3. **Your current environment variables:**
   - Database credentials (from Replit)
   - OpenAI API key
   - Whoop client ID & secret
   - Admin email

## 🚀 Step-by-Step (First Time)

### Step 1: Push to GitHub (2 minutes)

**Using the helper script:**
```bash
./deploy-to-github.sh
```

Enter your GitHub repository URL when prompted:
```
https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
```

**Or manually:**
```bash
git init
git add .
git commit -m "Deploy AI Functional Medicine Doctor"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
git push -u origin main
```

### Step 2: Deploy to Vercel (3 minutes)

1. Go to **https://vercel.com/dashboard**
2. Click **"Add New Project"**
3. Click **"Import"** next to your GitHub repository
4. Keep default settings (Vercel auto-detects configuration)
5. Add environment variables (see `.env.example`)
6. Click **"Deploy"**

### Step 3: Configure Whoop (1 minute)

1. Get your Vercel URL: `https://your-app-name.vercel.app`
2. Go to **Whoop Developer Portal**
3. Update **Redirect URI** to: `https://your-app-name.vercel.app/api/whoop/callback`
4. Save

**Whoop OAuth will now work!** ✅

## 📦 What's Included

✅ Complete source code (frontend + backend)
✅ All configuration files
✅ Deployment configs (Vercel)
✅ Environment variable template
✅ Complete documentation

## 📖 Documentation Files

- **This file** - Quick start guide
- **DEPLOYMENT-INSTRUCTIONS.md** - Detailed deployment steps
- **DEPLOY.md** - Complete deployment manual
- **README.md** - Project documentation
- **.env.example** - Environment variables guide

## 🆘 Troubleshooting

**Script won't run?**
```bash
chmod +x deploy-to-github.sh
./deploy-to-github.sh
```

**Git errors?**
- Make sure you have a GitHub repository created
- Use Personal Access Token instead of password
- Generate at: https://github.com/settings/tokens

**Vercel build fails?**
- Check all environment variables are set
- Review build logs in Vercel dashboard
- Ensure DATABASE_URL is correct

**Whoop still doesn't work?**
- Verify redirect URI matches exactly
- Check WHOOP_CLIENT_ID and SECRET are set
- Confirm Whoop app is approved

## 💡 Pro Tips

1. **Generate a new SESSION_SECRET** for production:
   ```bash
   openssl rand -base64 32
   ```

2. **Test locally first:**
   ```bash
   npm install
   npm run build
   npm start
   ```

3. **Monitor logs in Vercel:**
   Dashboard → Your Project → Logs

## 🔄 Future Updates

To update your live app:

```bash
cd deployment-package
git add .
git commit -m "Update: describe your changes"
git push
```

Vercel automatically redeploys! 🚀

## ✨ Success Checklist

- [ ] Created GitHub repository
- [ ] Pushed code to GitHub
- [ ] Deployed to Vercel
- [ ] Added all environment variables
- [ ] Updated Whoop redirect URI
- [ ] Tested Whoop OAuth connection
- [ ] Verified AI consultations work
- [ ] Checked family member features

---

**Ready to deploy?** Run `./deploy-to-github.sh` and follow the prompts! 🎉

Questions? See **DEPLOY.md** for detailed help.
