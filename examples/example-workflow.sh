#!/bin/bash
# Example workflow for CC Profile Manager

echo "=== CC Profile Manager Example Workflow ==="
echo ""

# Step 1: Add multiple API configurations
echo "Step 1: Adding API configurations..."
cc-add-api primary sk-primary-key https://api.primary.com
cc-add-api backup sk-backup-key https://api.backup.com
cc-add-api official sk-ant-key https://api.anthropic.com

# Step 2: View all configurations
echo ""
echo "Step 2: Viewing all configurations..."
cc-api

# Step 3: Switch to backup
echo ""
echo "Step 3: Switching to backup API..."
cc-api backup

# Step 4: Verify switch
echo ""
echo "Step 4: Verifying configuration..."
echo "Current BASE_URL: $ANTHROPIC_BASE_URL"

# Step 5: Switch back to primary
echo ""
echo "Step 5: Switching back to primary..."
cc-api 1

echo ""
echo "=== Workflow Complete ==="
