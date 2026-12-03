import React from 'react';

export function MetricBadge({ label, value, accentColor = '#1f6feb' }) {
  return (
    <span style={{
      display: 'inline-flex',
      alignItems: 'center',
      borderRadius: '6px',
      overflow: 'hidden',
      fontSize: '12px',
      fontFamily: 'sans-serif',
      border: '1px solid #30363d'
    }}>
      <span style={{ backgroundColor: '#21262d', color: '#c9d1d9', padding: '4px 8px' }}>
        {label}
      </span>
      <span style={{ backgroundColor: accentColor, color: '#ffffff', padding: '4px 8px', fontWeight: 'bold' }}>
        {value}
      </span>
    </span>
  );
}

export default MetricBadge;
