# 📤 How to Publish CC Profile Manager to GitHub

## Step 1: Prepare GitHub Repository

### Create Repository on GitHub

1. Go to https://github.com/new
2. Fill in:
   - **Repository name**: `cc-profile-manager`
   - **Description**: `⚡ Lightning-fast API configuration manager for Claude Code, Codex, and Gemini CLI tools`
   - **Visibility**: Public
   - **DON'T** initialize with README (we already have one)
3. Click "Create repository"

### Add Repository Topics

After creating, add topics:
- `cli`
- `claude-code`
- `api-management`
- `configuration`
- `bash`
- `shell-script`
- `developer-tools`

## Step 2: Update Placeholder URLs

Replace `kenchikuliu` with your actual GitHub username:

```bash
cd ~/cc-profile-manager

# Replace in all files
find . -type f -exec sed -i 's/kenchikuliu/your-actual-username/g' {} +
```

**Files to check:**
- `README.md`
- `install.sh`
- `RELEASE_NOTES.md`
- `CONTRIBUTING.md`
- `PROJECT_SUMMARY.md`

## Step 3: Commit and Push

```bash
cd ~/cc-profile-manager

# Stage all files
git add .

# Commit
git commit -m "Initial release v1.0.0

- Add cc-api command for fast switching
- Add cc-add-api for adding configurations
- Add cc-remove-api for removing configurations
- Add cc-show-api for detailed view
- Add cc-switch for interactive menu
- Support for Claude Code, Codex, and Gemini
- Automatic configuration backup
- Auto-apply changes (no manual source needed)
- Comprehensive documentation"

# Add remote (replace kenchikuliu)
git remote add origin git@github.com:kenchikuliu/cc-profile-manager.git

# Rename branch to main
git branch -M main

# Push
git push -u origin main
```

## Step 4: Create First Release

### Via GitHub Web Interface

1. Go to your repository
2. Click "Releases" → "Create a new release"
3. Fill in:
   - **Tag**: `v1.0.0`
   - **Release title**: `v1.0.0 - Initial Release`
   - **Description**: Copy from `RELEASE_NOTES.md`
4. Click "Publish release"

### Via Command Line (gh CLI)

```bash
# Install gh if needed: https://cli.github.com/

# Create release
gh release create v1.0.0 \
  --title "v1.0.0 - Initial Release" \
  --notes-file RELEASE_NOTES.md
```

## Step 5: Test Installation

Test the installation script works:

```bash
# In a clean environment
curl -fsSL https://raw.githubusercontent.com/kenchikuliu/cc-profile-manager/main/install.sh | bash
```

## Step 6: Promote Your Project

### Update Repository Settings

1. **About Section**: Add description and topics
2. **README**: Ensure badges are visible
3. **Issues**: Enable issue tracking
4. **Discussions**: Enable discussions (optional)

### Share Your Project

Post on:
- Reddit: r/commandline, r/ClaudeAI
- Twitter/X: Tag @AnthropicAI
- Discord: Claude community servers
- Hacker News: Show HN
- Dev.to: Write a blog post

### Example Social Post

```
🚀 Just released CC Profile Manager v1.0.0!

⚡ Switch between Claude Code API configs in 3 characters
🎯 Numbered profiles for instant access
🔄 Auto-apply changes (no manual source needed)
🛠️ Supports Claude Code, Codex & Gemini

GitHub: https://github.com/kenchikuliu/cc-profile-manager

#ClaudeCode #CLI #DevTools
```

## Step 7: Monitor and Maintain

### Watch for Issues

```bash
# Subscribe to notifications
gh repo set-default kenchikuliu/cc-profile-manager
gh issue list --watch
```

### Respond to Feedback

- Reply to issues within 24-48 hours
- Label issues: bug, enhancement, question
- Thank contributors

### Plan Updates

Future features to consider:
- [ ] Support for more CLI tools
- [ ] Config validation
- [ ] Cloud sync for profiles
- [ ] GUI version
- [ ] Docker support

## Checklist

Before publishing:
- [ ] Replace all `kenchikuliu` placeholders
- [ ] Test installation script
- [ ] Verify all links work
- [ ] Check documentation accuracy
- [ ] Add LICENSE file (already done ✓)
- [ ] Create .gitignore (already done ✓)
- [ ] Write clear README (already done ✓)
- [ ] Add examples (already done ✓)

After publishing:
- [ ] Test fresh install
- [ ] Create GitHub release
- [ ] Add repository topics
- [ ] Share on social media
- [ ] Monitor for issues
- [ ] Celebrate! 🎉

---

Good luck with your project! 🚀
