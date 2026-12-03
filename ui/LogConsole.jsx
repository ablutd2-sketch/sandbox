import React from 'react';

export function LogConsole({ logs = [] }) {
  const getLevelColor = (level) => {
    switch (level) {
      case 'ERROR': return '#f85149';
      case 'WARN': return '#d29922';
      case 'SUCCESS': return '#3fb950';
      default: return '#58a6ff';
    }
  };

  return (
    <div style={{
      backgroundColor: '#0d1117',
      color: '#c9d1d9',
      fontFamily: 'monospace',
      padding: '12px',
      borderRadius: '6px',
      border: '1px solid #30363d'
    }}>
      {logs.map((entry, index) => (
        <div key={index} style={{ marginBottom: '4px' }}>
          <span style={{ color: '#8b949e' }}>[{entry.time}] </span>
          <span style={{ color: getLevelColor(entry.level), fontWeight: 'bold' }}>
            [{entry.level}]
          </span>{' '}
          <span>{entry.message}</span>
        </div>
      ))}
    </div>
  );
}

export default LogConsole;
