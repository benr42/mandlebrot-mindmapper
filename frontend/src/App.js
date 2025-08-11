import React, { useState, useEffect } from 'react';
import './App.css';

function App() {
  const [nodejsMessage, setNodejsMessage] = useState('');
  const [pythonMessage, setPythonMessage] = useState('');
  const [loading, setLoading] = useState(false);

  const testNodejsBackend = async () => {
    setLoading(true);
    try {
      const response = await fetch('/api/hello');
      const data = await response.json();
      setNodejsMessage(data.message);
    } catch (error) {
      setNodejsMessage('Error connecting to Node.js backend');
      console.error('Node.js backend error:', error);
    } finally {
      setLoading(false);
    }
  };

  const testPythonBackend = async () => {
    setLoading(true);
    try {
      const response = await fetch('http://localhost:8000/api/hello');
      const data = await response.json();
      setPythonMessage(data.message);
    } catch (error) {
      setPythonMessage('Error connecting to Python backend');
      console.error('Python backend error:', error);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="App">
      <header className="App-header">
        <h1>🚀 Mandlebrot Mindmapper</h1>
        <p>React Frontend with Node.js & Python Backends</p>
        
        <div className="backend-tests">
          <div className="test-section">
            <h3>Node.js Backend Test</h3>
            <button onClick={testNodejsBackend} disabled={loading}>
              {loading ? 'Testing...' : 'Test Node.js Backend'}
            </button>
            {nodejsMessage && (
              <p className="message">{nodejsMessage}</p>
            )}
          </div>

          <div className="test-section">
            <h3>Python Backend Test</h3>
            <button onClick={testPythonBackend} disabled={loading}>
              {loading ? 'Testing...' : 'Test Python Backend'}
            </button>
            {pythonMessage && (
              <p className="message">{pythonMessage}</p>
            )}
          </div>
        </div>

        <div className="debug-info">
          <h4>Debug Information:</h4>
          <p>Frontend: http://localhost:3000</p>
          <p>Node.js Backend: http://localhost:3001</p>
          <p>Python Backend: http://localhost:8000</p>
        </div>
      </header>
    </div>
  );
}

export default App; 