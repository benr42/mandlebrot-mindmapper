# Local Debugging Guide

This guide explains how to debug your Mandlebrot application locally.

## Quick Start

### Option 1: Use the Development Script (Recommended)
```bash
./scripts/dev.sh
```

This script will:
- Install all dependencies
- Create necessary `.env` files
- Start all services automatically
- Show you the URLs for each service

### Option 2: Manual Setup

#### 1. Frontend (React)
```bash
cd frontend
npm install
npm start
```
- **URL**: http://localhost:3000
- **Debug**: Open browser DevTools (F12)
- **Hot Reload**: Enabled by default

#### 2. Node.js Backend
```bash
cd backend/nodejs
npm install
npm run dev          # Development with nodemon
npm run debug        # With Node.js debugger
npm run debug-brk    # With breakpoint on first line
```
- **URL**: http://localhost:3001
- **Health Check**: http://localhost:3001/health
- **Debug Port**: 9229 (when using debug mode)

#### 3. Python Backend
```bash
cd backend/python
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
python src/main.py
```
- **URL**: http://localhost:8000
- **Health Check**: http://localhost:8000/health
- **API Docs**: http://localhost:8000/docs (FastAPI auto-generated)

## Debugging Tools

### Frontend Debugging

#### React DevTools
1. Install React DevTools browser extension
2. Open browser DevTools (F12)
3. Go to "Components" tab to inspect React components
4. Go to "Profiler" tab for performance analysis

#### Console Debugging
```javascript
// Add to your React components
console.log('Debug data:', data);
console.error('Error:', error);
debugger; // Browser will pause here
```

### Node.js Backend Debugging

#### Using Node.js Debugger
```bash
# Start with debugger
npm run debug

# Start with breakpoint on first line
npm run debug-brk
```

Then:
1. Open Chrome/Edge
2. Go to `chrome://inspect`
3. Click "Open dedicated DevTools for Node"
4. Set breakpoints in your code

#### VS Code Debugging
Create `.vscode/launch.json`:
```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Debug Node.js Backend",
      "type": "node",
      "request": "launch",
      "program": "${workspaceFolder}/backend/nodejs/src/index.js",
      "cwd": "${workspaceFolder}/backend/nodejs",
      "env": {
        "NODE_ENV": "development",
        "PORT": "3001"
      },
      "console": "integratedTerminal"
    }
  ]
}
```

### Python Backend Debugging

#### Using Python Debugger
```python
# Add to your Python code
import pdb; pdb.set_trace()  # Python 3.7 and below
breakpoint()  # Python 3.8+

# Or use ipdb for better experience
import ipdb; ipdb.set_trace()
```

#### VS Code Debugging
Create `.vscode/launch.json`:
```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Debug Python Backend",
      "type": "python",
      "request": "launch",
      "program": "${workspaceFolder}/backend/python/src/main.py",
      "cwd": "${workspaceFolder}/backend/python",
      "env": {
        "DEBUG": "true",
        "PORT": "8000"
      },
      "console": "integratedTerminal"
    }
  ]
}
```

## Environment Variables

### Frontend (.env)
```env
REACT_APP_API_URL=http://localhost:3001
REACT_APP_PYTHON_API_URL=http://localhost:8000
```

### Node.js Backend (.env)
```env
NODE_ENV=development
PORT=3001
FRONTEND_URL=http://localhost:3000
```

### Python Backend (.env)
```env
DEBUG=true
PORT=8000
FRONTEND_URL=http://localhost:3000
```

## Common Issues & Solutions

### Port Already in Use
```bash
# Find process using port
lsof -i :3000
lsof -i :3001
lsof -i :8000

# Kill process
kill -9 <PID>
```

### CORS Issues
- Ensure CORS is properly configured in both backends
- Check that frontend URL matches backend CORS settings

### Module Not Found
```bash
# Frontend
cd frontend && npm install

# Node.js Backend
cd backend/nodejs && npm install

# Python Backend
cd backend/python
source venv/bin/activate
pip install -r requirements.txt
```

### Hot Reload Not Working
- Check if nodemon is running for Node.js
- Ensure Python server is started with `reload=True`
- Clear browser cache for frontend

## Testing Your Setup

1. **Frontend**: Visit http://localhost:3000
2. **Node.js Health**: http://localhost:3001/health
3. **Python Health**: http://localhost:8000/health
4. **Python API Docs**: http://localhost:8000/docs

Use the test buttons in the frontend to verify both backends are working correctly.

## Performance Monitoring

### Frontend
- Use React DevTools Profiler
- Monitor Network tab in DevTools
- Check for memory leaks

### Backend
- Monitor CPU and memory usage
- Use logging for performance tracking
- Consider using APM tools like New Relic or DataDog

## Logging

### Node.js
```javascript
console.log('Info:', data);
console.error('Error:', error);
console.warn('Warning:', warning);
```

### Python
```python
import logging

logging.basicConfig(level=logging.DEBUG)
logger = logging.getLogger(__name__)

logger.debug('Debug message')
logger.info('Info message')
logger.warning('Warning message')
logger.error('Error message')
``` 