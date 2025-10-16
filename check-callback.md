# Debugging Redirect URI Mismatch

## Step 1: Check What URL is Being Sent

Visit your Vercel deployment logs:
1. Go to Vercel Dashboard → Your Project → Deployments
2. Click on the latest deployment
3. Click "Functions" tab
4. Click on any function log entry
5. Look for the console.log output that shows:
   ```
   ========== STARTING OAUTH TEST ==========
   Auth Parameters (JSON):
   {
     "redirect_uri": "https://whoop-oauth-test.vercel.app/callback",
     ...
   }
   ```

## Step 2: Verify Whoop Dashboard Configuration

In Whoop Developer Dashboard, check EXACTLY what's registered:

**Common Issues:**
- ❌ Missing `https://` prefix
- ❌ Trailing slash: `https://whoop-oauth-test.vercel.app/callback/` 
- ❌ Wrong subdomain
- ❌ HTTP instead of HTTPS

**Correct format should be:**
```
https://whoop-oauth-test.vercel.app/callback
```

## Step 3: Double-Check Environment Variables

In Vercel:
1. Settings → Environment Variables
2. Verify `CALLBACK_URL` is exactly: `https://whoop-oauth-test.vercel.app/callback`
3. After any change, you MUST redeploy!

## Step 4: Screenshot Your Whoop Dashboard

Take a screenshot of:
1. The "Redirect URIs" section in your Whoop app settings
2. Show me exactly what you have registered
