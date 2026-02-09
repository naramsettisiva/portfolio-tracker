# 🚀 GitHub Pages Deployment Guide

Step-by-step instructions to deploy your Portfolio Tracker to GitHub Pages.

## Prerequisites

- [x] GitHub account (free)
- [x] Git installed on your computer
- [x] Basic command line knowledge

## Method 1: Using GitHub Web Interface (Easiest)

### Step 1: Create Repository

1. Go to [GitHub](https://github.com)
2. Click **"New"** or **"+"** → **"New repository"**
3. Repository settings:
   - **Name**: `portfolio-tracker` (or your preferred name)
   - **Description**: "Investment Portfolio Tracker - ₹5,000/Day Strategy"
   - **Visibility**: Public (for GitHub Pages)
   - **Initialize**: Don't check any boxes yet
4. Click **"Create repository"**

### Step 2: Upload Files

1. On the repository page, click **"uploading an existing file"**
2. Drag and drop ALL files from the `portfolio-tracker-site` folder:
   - `index.html`
   - `README.md`
   - `LICENSE`
   - `.gitignore`
   - `docs/` folder
   - Any other files
3. Add commit message: "Initial commit - Portfolio Tracker v1.0"
4. Click **"Commit changes"**

### Step 3: Enable GitHub Pages

1. Go to repository **Settings**
2. Scroll to **Pages** section (left sidebar)
3. Under **Source**:
   - Branch: Select `main` (or `master`)
   - Folder: Select `/ (root)`
4. Click **Save**
5. Wait 1-2 minutes
6. Your site will be live at: `https://YOUR-USERNAME.github.io/portfolio-tracker/`

### Step 4: Verify Deployment

1. Visit your GitHub Pages URL
2. Should see the portfolio tracker
3. Test adding a transaction
4. Verify data persists after refresh

✅ **Done!** Your tracker is live.

---

## Method 2: Using Git Command Line (Recommended)

### Step 1: Create GitHub Repository

1. Go to [GitHub](https://github.com)
2. Click **"New repository"**
3. Name: `portfolio-tracker`
4. Visibility: Public
5. Click **"Create repository"**
6. **Don't initialize** with README, .gitignore, or license

### Step 2: Initialize Local Repository

Open terminal/command prompt in the `portfolio-tracker-site` folder:

```bash
# Navigate to the folder
cd /path/to/portfolio-tracker-site

# Initialize git repository
git init

# Add all files
git add .

# Commit files
git commit -m "Initial commit - Portfolio Tracker v1.0"

# Rename branch to main (if needed)
git branch -M main
```

### Step 3: Connect to GitHub

Replace `YOUR-USERNAME` with your actual GitHub username:

```bash
# Add remote repository
git remote add origin https://github.com/YOUR-USERNAME/portfolio-tracker.git

# Push to GitHub
git push -u origin main
```

**If prompted for credentials:**
- Username: Your GitHub username
- Password: Use Personal Access Token (not password)

**How to create Personal Access Token:**
1. GitHub → Settings → Developer settings
2. Personal access tokens → Tokens (classic)
3. Generate new token → Select `repo` scope
4. Copy token and use as password

### Step 4: Enable GitHub Pages

```bash
# Option A: Use GitHub CLI (if installed)
gh repo edit --enable-pages --pages-branch main

# Option B: Manual (recommended)
# Go to: https://github.com/YOUR-USERNAME/portfolio-tracker/settings/pages
# Select main branch → Save
```

### Step 5: Verify Deployment

```bash
# Visit your site
https://YOUR-USERNAME.github.io/portfolio-tracker/

# Or use GitHub CLI to open
gh browse
```

---

## Method 3: Fork This Repository

### Fastest Method (If repository is public)

1. Go to the original repository
2. Click **"Fork"** button (top right)
3. Select your account
4. Wait for fork to complete
5. Go to Settings → Pages
6. Enable GitHub Pages (main branch)
7. Done! Site live at `https://YOUR-USERNAME.github.io/portfolio-tracker/`

---

## Custom Domain Setup (Optional)

Want to use your own domain? Example: `portfolio.yourdomain.com`

### Step 1: Configure DNS

In your domain registrar (GoDaddy, Namecheap, etc.):

**Option A: Subdomain**
```
Type: CNAME
Name: portfolio
Value: YOUR-USERNAME.github.io
TTL: 3600
```

**Option B: Apex Domain**
```
Type: A
Name: @
Value: 185.199.108.153
Value: 185.199.109.153
Value: 185.199.110.153
Value: 185.199.111.153
TTL: 3600
```

### Step 2: Add CNAME File

Create `CNAME` file in repository root:

```bash
# Create CNAME file
echo "portfolio.yourdomain.com" > CNAME

# Commit and push
git add CNAME
git commit -m "Add custom domain"
git push
```

Or via GitHub web:
1. Go to repository
2. Click "Add file" → "Create new file"
3. Name: `CNAME`
4. Content: `portfolio.yourdomain.com`
5. Commit

### Step 3: Configure GitHub Pages

1. Settings → Pages
2. Custom domain: Enter `portfolio.yourdomain.com`
3. Save
4. Wait for DNS check (can take 24-48 hours)
5. Enable "Enforce HTTPS" once DNS is verified

---

## Updating Your Site

### After Initial Deployment

**Method 1: GitHub Web Interface**
1. Go to repository
2. Navigate to file
3. Click ✏️ (edit)
4. Make changes
5. Commit changes
6. Wait 1-2 minutes for deployment

**Method 2: Git Command Line**
```bash
# Make changes to files locally

# Check status
git status

# Stage changes
git add .

# Commit changes
git commit -m "Description of changes"

# Push to GitHub
git push

# Wait 1-2 minutes for automatic deployment
```

### Automatic Deployment

GitHub Pages automatically rebuilds when you push to main branch:
- Usually takes 1-2 minutes
- Check status: Repository → Actions
- View deployments: Repository → Environments

---

## Troubleshooting Deployment

### Issue: "404 - Page Not Found"

**Solutions:**
1. Check GitHub Pages is enabled (Settings → Pages)
2. Verify branch is `main` (not `master`)
3. Ensure `index.html` is in root directory
4. Wait 5 minutes and clear browser cache
5. Try incognito mode

### Issue: "Site not updating after push"

**Solutions:**
1. Hard refresh browser: `Ctrl+Shift+R` (Windows/Linux) or `Cmd+Shift+R` (Mac)
2. Clear browser cache
3. Check GitHub Actions for build errors
4. Wait up to 10 minutes
5. Verify commit pushed: `git log --oneline`

### Issue: "403 - Forbidden"

**Solutions:**
1. Repository must be Public (not Private)
2. Check Settings → Pages → Source is configured
3. Verify GitHub Pages is enabled
4. Check if you're logged into correct GitHub account

### Issue: "CSS/Styles not loading"

**Solutions:**
1. Check browser console for errors (F12)
2. Verify all CSS is in `<style>` tag in HTML (inline)
3. Hard refresh browser
4. Check file paths are relative (not absolute)

### Issue: "Can't push to repository"

**Solutions:**
1. Check you have write access (Settings → Collaborators)
2. Use Personal Access Token (not password)
3. Verify remote: `git remote -v`
4. Try: `git push -f origin main` (careful - force push)

---

## GitHub Actions (Advanced)

Automate deployment with GitHub Actions:

### Create `.github/workflows/deploy.yml`

```yaml
name: Deploy Portfolio Tracker

on:
  push:
    branches: [ main ]
  workflow_dispatch:

permissions:
  contents: read
  pages: write
  id-token: write

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Pages
        uses: actions/configure-pages@v3
      
      - name: Upload artifact
        uses: actions/upload-pages-artifact@v2
        with:
          path: '.'
      
      - name: Deploy to GitHub Pages
        uses: actions/deploy-pages@v2
```

**Benefits:**
- Automated deployment on push
- Build status badges
- Deployment history
- Rollback capability

---

## Environment Setup

### Local Development Server

**Python:**
```bash
# Python 3
python -m http.server 8000

# Python 2
python -m SimpleHTTPServer 8000

# Visit: http://localhost:8000
```

**Node.js:**
```bash
npx http-server -p 8000
# Visit: http://localhost:8000
```

**PHP:**
```bash
php -S localhost:8000
```

### Live Reload (Optional)

For development with auto-refresh:

```bash
# Install live-server
npm install -g live-server

# Run in project directory
live-server

# Auto-opens browser and reloads on file changes
```

---

## Best Practices

### Commit Messages

Good examples:
```bash
git commit -m "Add transaction export feature"
git commit -m "Fix: Alert notification not displaying"
git commit -m "Update: Improve mobile responsiveness"
git commit -m "Docs: Add user guide for holdings"
```

### Branching Strategy

For larger changes:
```bash
# Create feature branch
git checkout -b feature/price-api-integration

# Make changes and commit
git add .
git commit -m "Add NSE API integration"

# Push feature branch
git push origin feature/price-api-integration

# Create Pull Request on GitHub
# Merge after review
# Delete feature branch
```

### Version Tagging

Mark releases:
```bash
# Create tag
git tag -a v1.0.0 -m "Initial release"

# Push tag
git push origin v1.0.0

# View tags
git tag
```

---

## Deployment Checklist

Before deploying:

- [ ] Test locally (open index.html)
- [ ] Check all links work
- [ ] Verify responsive design (mobile/tablet)
- [ ] Test transaction adding
- [ ] Verify data persistence
- [ ] Check browser console for errors
- [ ] Update README with correct URLs
- [ ] Add proper LICENSE
- [ ] Include .gitignore
- [ ] Test in incognito mode
- [ ] Verify localStorage works

After deploying:

- [ ] Visit GitHub Pages URL
- [ ] Test on different devices
- [ ] Check HTTPS is working
- [ ] Verify no 404 errors
- [ ] Test all features
- [ ] Share link with test users
- [ ] Monitor GitHub Actions
- [ ] Check deployment logs

---

## Resources

**Official Documentation:**
- [GitHub Pages Docs](https://docs.github.com/en/pages)
- [Git Documentation](https://git-scm.com/doc)
- [GitHub CLI](https://cli.github.com/)

**Helpful Tools:**
- [GitHub Desktop](https://desktop.github.com/) - GUI for Git
- [VS Code](https://code.visualstudio.com/) - Code editor with Git integration
- [GitKraken](https://www.gitkraken.com/) - Advanced Git client

**Community:**
- [GitHub Community Forum](https://github.community/)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/github-pages)

---

## Quick Reference

### Common Git Commands

```bash
# Clone repository
git clone https://github.com/YOUR-USERNAME/portfolio-tracker.git

# Check status
git status

# Add files
git add .                    # All files
git add index.html          # Specific file

# Commit changes
git commit -m "Message"

# Push to GitHub
git push

# Pull latest changes
git pull

# View history
git log --oneline

# Create branch
git branch feature-name

# Switch branch
git checkout feature-name

# Merge branch
git merge feature-name

# Delete branch
git branch -d feature-name
```

### GitHub Pages URLs

**Default URL:**
```
https://YOUR-USERNAME.github.io/REPO-NAME/
```

**User/Organization site:**
```
https://YOUR-USERNAME.github.io/
(requires repo named: YOUR-USERNAME.github.io)
```

**Custom domain:**
```
https://your-custom-domain.com/
```

---

## Need Help?

**Stuck? Try this checklist:**

1. ✅ Repository is Public
2. ✅ Files are in main branch
3. ✅ index.html is in root directory
4. ✅ GitHub Pages is enabled in Settings
5. ✅ Waited at least 5 minutes
6. ✅ Tried hard refresh (Ctrl+Shift+R)
7. ✅ Checked browser console for errors
8. ✅ Tested in incognito mode

**Still stuck?**
- Open GitHub Issue with error details
- Include screenshots
- Share repository URL (if public)
- Describe steps taken

---

**Happy Deploying! 🚀**
