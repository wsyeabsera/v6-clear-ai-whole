# Cloud Agent Troubleshooting Guide

## Finding Setup Logs

### In Cursor UI:
1. **Output Panel**: View → Output (or Cmd/Ctrl+Shift+U)
   - Select "Cloud Agent" or "Docker" from the dropdown
   
2. **Problems Panel**: View → Problems (or Cmd/Ctrl+Shift+M)
   - Check for Docker/build errors

3. **Cloud Agent Panel**: 
   - Look for a "Logs" or "Details" button in the cloud agent interface
   - Check the status/error message for a "View Logs" link

4. **Terminal**: 
   - If Cursor shows a terminal, check for Docker build output there

## Common Issues & Fixes

### Issue 1: Dockerfile Not Found
**Error**: `failed to read dockerfile` or `dockerfile not found`

**Fix**: Try these Dockerfile path configurations in `environment.json`:

**Option A** (current):
```json
{
  "build": {
    "dockerfile": ".cursor/Dockerfile",
    "context": "."
  }
}
```

**Option B** (alternative):
```json
{
  "build": {
    "dockerfile": "Dockerfile",
    "context": ".cursor"
  }
}
```

### Issue 2: Build Fails
**Error**: Docker build errors

**Check**:
- Dockerfile syntax is correct
- Base image is accessible (node:20-slim)
- All RUN commands succeed

**Test locally**:
```bash
cd .cursor
docker build -f Dockerfile -t test-env .
```

### Issue 3: Install Command Fails
**Error**: npm install or build:shared fails

**Possible causes**:
- Missing dependencies
- Network issues
- Permission problems

**Fix**: The install command should handle errors. Current command:
```json
"install": "set -e && cd backend && npm install && npm run build:shared && cd ../ai-frontend && npm install"
```

### Issue 4: Permission Denied
**Error**: Permission denied errors

**Fix**: Ensure Dockerfile sets up user correctly:
- Creates `ubuntu` user
- Sets USER to `ubuntu`
- Sets WORKDIR to `/home/ubuntu`

## Testing the Configuration

### Test Dockerfile Locally:
```bash
# From project root
docker build -f .cursor/Dockerfile -t cursor-env .
docker run -it cursor-env /bin/bash
```

### Test Install Command:
Once in the container:
```bash
# Simulate the install
cd backend && npm install && npm run build:shared && cd ../ai-frontend && npm install
```

## Getting More Help

If logs are still not accessible:
1. Check Cursor's documentation for cloud agents
2. Look for error messages in the Cursor status bar
3. Try restarting Cursor
4. Check if Docker is running and accessible

## Current Configuration

- **Dockerfile**: `.cursor/Dockerfile`
- **Context**: `.` (project root)
- **User**: `ubuntu` with home directory `/home/ubuntu`
- **Node**: 20 (satisfies >=18 requirement)
- **Tools**: git, curl, wget, vim, build-essential, python3
- **Global npm**: typescript, tsx, concurrently

