// tweaks.jsx — Tweaks panel for Mirora

function TweaksPanel({ state, setState, onClose }) {
  return (
    <div style={{
      position: 'fixed', right: 20, bottom: 20, width: 280,
      background: '#fff',
      border: `1px solid ${M.plum08}`,
      borderRadius: 18,
      boxShadow: '0 24px 60px rgba(43,36,56,0.22), 0 2px 6px rgba(43,36,56,0.1)',
      padding: 16, zIndex: 1000, fontFamily: M.fontSans,
    }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 14 }}>
        <div style={{ fontWeight: 600, fontSize: 14, color: M.plum, letterSpacing: 0.1 }}>Tweaks</div>
        <button onClick={onClose} style={{
          border: 0, background: M.plum04, color: M.plum60,
          width: 22, height: 22, borderRadius: 99, cursor: 'pointer', fontSize: 12,
        }}>✕</button>
      </div>

      <TweakRow label="Time of day">
        <Seg options={[['morning','Sabah'],['evening','Gece']]}
             value={state.timeOfDay} onChange={v => setState({ timeOfDay: v })}/>
      </TweakRow>

      <TweakRow label="Primary school">
        <Seg options={[['freud','Freud'],['jung','Jung'],['gestalt','Gestalt']]}
             value={state.school} onChange={v => setState({ school: v })}/>
      </TweakRow>

      <TweakRow label="Density">
        <Seg options={[['airy','Airy'],['compact','Compact']]}
             value={state.density} onChange={v => setState({ density: v })}/>
      </TweakRow>

      <TweakRow label="Onboarding step">
        <Seg options={[['0','1'],['1','2'],['2','3']]}
             value={String(state.onboardStep)} onChange={v => setState({ onboardStep: parseInt(v, 10) })}/>
      </TweakRow>

      <div style={{
        marginTop: 10, padding: 10, borderRadius: 10,
        background: M.plum04, fontSize: 11, color: M.plum60, lineHeight: 1.45,
      }}>
        Tap any screen to interact. The Home/Journal/Insights/Profile tab bar works within each frame.
      </div>
    </div>
  );
}

function TweakRow({ label, children }) {
  return (
    <div style={{ marginBottom: 10 }}>
      <div style={{ fontSize: 11, color: M.plum60, marginBottom: 5, letterSpacing: 0.2, textTransform: 'uppercase' }}>{label}</div>
      {children}
    </div>
  );
}
function Seg({ options, value, onChange }) {
  return (
    <div style={{
      display: 'flex', background: M.plum04, borderRadius: 8, padding: 2,
    }}>
      {options.map(([v, l]) => {
        const isActive = value === v;
        return (
          <button key={v} onClick={() => onChange(v)} style={{
            flex: 1, border: 0, padding: '6px 4px', borderRadius: 6,
            background: isActive ? '#fff' : 'transparent',
            color: isActive ? M.plum : M.plum60,
            fontSize: 12, fontWeight: 500, fontFamily: M.fontSans,
            cursor: 'pointer',
            boxShadow: isActive ? '0 1px 2px rgba(43,36,56,0.08)' : 'none',
          }}>{l}</button>
        );
      })}
    </div>
  );
}

Object.assign(window, { TweaksPanel });
