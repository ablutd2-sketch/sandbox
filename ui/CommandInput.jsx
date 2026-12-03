import React, { useState } from 'react';

export function CommandInput({ placeholder = 'Wpisz komende (np. !ping)...', onExecute }) {
  const [command, setCommand] = useState('');

  const handleSubmit = (e) => {
    e.preventDefault();
    if (!command.trim()) return;
    if (onExecute) onExecute(command.trim());
    setCommand('');
  };

  return (
    <form onSubmit={handleSubmit} style={{ display: 'flex', gap: '8px' }}>
      <input
        type="text"
        value={command}
        onChange={(e) => setCommand(e.target.value)}
        placeholder={placeholder}
        style={{
          flex: 1,
          padding: '8px 12px',
          borderRadius: '6px',
          border: '1px solid #30363d',
          backgroundColor: '#0d1117',
          color: '#c9d1d9'
        }}
      />
      <button
        type="submit"
        style={{
          padding: '8px 16px',
          borderRadius: '6px',
          border: 'none',
          backgroundColor: '#238636',
          color: '#ffffff',
          cursor: 'pointer'
        }}
      >
        Uruchom
      </button>
    </form>
  );
}

export default CommandInput;
