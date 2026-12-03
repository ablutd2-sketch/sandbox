import React from 'react';

export function StatusCard({ moduleName, language, status = 'OK', version = '1.2.0' }) {
  const isHealthy = status === 'OK';

  return (
    <div className="status-card" style={{ border: '1px solid #30363d', borderRadius: '8px', padding: '16px' }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
        <h3 style={{ margin: 0 }}>{moduleName}</h3>
        <span
          style={{
            padding: '2px 8px',
            borderRadius: '12px',
            fontSize: '12px',
            backgroundColor: isHealthy ? '#238636' : '#da3633',
            color: '#ffffff'
          }}
        >
          {status}
        </span>
      </div>

      <p style={{ color: '#8b949e', marginTop: '8px', marginBottom: 0 }}>
        Jezyk: <strong>{language}</strong> • Wersja: <code>v{version}</code>
      </p>
    </div>
  );
}

export default StatusCard;
