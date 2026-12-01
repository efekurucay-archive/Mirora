// atoms.jsx — Mirora design-system atoms
// Shared palette, type, and building blocks used across all 12 screens.

const M = {
  parchment: '#F5F2EE',
  violet: '#6B5B95',
  teal: '#7FB5B0',
  sand: '#D4B896',
  plum: '#2B2438',
  plum60: 'rgba(43, 36, 56, 0.6)',
  plum40: 'rgba(43, 36, 56, 0.4)',
  plum20: 'rgba(43, 36, 56, 0.2)',
  plum08: 'rgba(43, 36, 56, 0.08)',
  plum04: 'rgba(43, 36, 56, 0.04)',
  fontSans: '-apple-system, BlinkMacSystemFont, "SF Pro Display", "Inter", system-ui, sans-serif',
  fontSerif: '"Fraunces", Georgia, serif',
};

// Framework palette — swaps accents based on school
const Frameworks = {
  freud: { name: 'Freud', color: '#6B5B95', tint: 'rgba(107,91,149,0.12)', short: 'FR', label: 'Freudyen' },
  jung:  { name: 'Jung',  color: '#7FB5B0', tint: 'rgba(127,181,176,0.16)', short: 'JU', label: 'Jungian' },
  gestalt:{ name: 'Gestalt', color: '#D4B896', tint: 'rgba(212,184,150,0.26)', short: 'GE', label: 'Gestalt' },
};

// ─────────────────────────────────────────────────────────────
// Mirora logo — a minimal mark: two overlapping circles (mirror + aura)
// ─────────────────────────────────────────────────────────────
function MiroraMark({ size = 44, color = M.violet, breathing = false }) {
  return (
    <div style={{
      width: size, height: size, position: 'relative',
      display: 'flex', alignItems: 'center', justifyContent: 'center',
    }}>
      <svg width={size} height={size} viewBox="0 0 44 44" fill="none" style={{
        animation: breathing ? 'mirora-breathe-slow 6s ease-in-out infinite' : 'none',
      }}>
        <circle cx="17" cy="22" r="13" stroke={color} strokeWidth="1.4" opacity="0.9"/>
        <circle cx="27" cy="22" r="13" stroke={color} strokeWidth="1.4" opacity="0.6"/>
        <circle cx="22" cy="22" r="2" fill={color} opacity="0.8"/>
      </svg>
    </div>
  );
}

function MiroraWordmark({ size = 28, color = M.plum }) {
  return (
    <div style={{
      fontFamily: M.fontSerif,
      fontSize: size,
      fontWeight: 400,
      letterSpacing: size * 0.12,
      color,
      textTransform: 'uppercase',
    }}>MIRORA</div>
  );
}

// ─────────────────────────────────────────────────────────────
// Breathing orb — soft radial gradient, animated scale
// Used on splash, loading, and home hero.
// ─────────────────────────────────────────────────────────────
function BreathingOrb({ size = 240, color = M.violet, intensity = 1, slow = false }) {
  const stops = [
    `${color} 0%`,
    `${color}66 35%`,
    `${color}22 60%`,
    `transparent 80%`,
  ].join(', ');
  return (
    <div style={{
      width: size, height: size, position: 'relative',
      pointerEvents: 'none',
    }}>
      <div style={{
        position: 'absolute', inset: 0,
        background: `radial-gradient(circle at 50% 50%, ${stops})`,
        opacity: 0.7 * intensity,
        animation: `mirora-breathe${slow ? '-slow' : ''} ${slow ? 8 : 5}s ease-in-out infinite`,
        filter: 'blur(2px)',
      }}/>
      <div style={{
        position: 'absolute', inset: '15%',
        background: `radial-gradient(circle at 45% 45%, #fff 0%, transparent 45%)`,
        opacity: 0.5 * intensity,
        animation: `mirora-breathe ${slow ? 6 : 4}s ease-in-out infinite`,
      }}/>
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// Warm parchment background + time-of-day tint
// ─────────────────────────────────────────────────────────────
function DreamBackground({ timeOfDay = 'morning', children, style = {} }) {
  // morning: soft peach / sand tint from upper-right
  // evening: violet / deep-plum from upper-right
  const grad = timeOfDay === 'evening'
    ? `radial-gradient(130% 80% at 80% -10%, rgba(107,91,149,0.28), transparent 55%),
       radial-gradient(90% 60% at 10% 110%, rgba(43,36,56,0.14), transparent 60%),
       linear-gradient(180deg, #EDE7E0 0%, #F5F2EE 60%)`
    : `radial-gradient(120% 70% at 85% -5%, rgba(212,184,150,0.32), transparent 55%),
       radial-gradient(90% 55% at 10% 110%, rgba(127,181,176,0.14), transparent 60%),
       linear-gradient(180deg, #F7F3ED 0%, #F5F2EE 100%)`;
  return (
    <div className="mirora-screen" style={{
      width: '100%', height: '100%',
      background: grad,
      overflow: 'auto',
      position: 'relative',
      ...style,
    }}>{children}</div>
  );
}

// ─────────────────────────────────────────────────────────────
// Framework badge — the little colored pill shown on interpretations
// ─────────────────────────────────────────────────────────────
function FrameworkBadge({ framework = 'jung', size = 'sm' }) {
  const f = Frameworks[framework] || Frameworks.jung;
  const small = size === 'sm';
  return (
    <div style={{
      display: 'inline-flex', alignItems: 'center', gap: 6,
      padding: small ? '4px 10px 4px 8px' : '6px 14px 6px 10px',
      borderRadius: 99,
      background: f.tint,
      fontSize: small ? 12 : 13,
      fontWeight: 500,
      color: f.color,
      letterSpacing: 0.1,
    }}>
      <div style={{
        width: small ? 6 : 7, height: small ? 6 : 7, borderRadius: 99,
        background: f.color,
      }}/>
      {f.label}
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// Bottom tab bar (iOS-style, 4 tabs)
// ─────────────────────────────────────────────────────────────
function TabBar({ active = 'home', onChange = () => {}, hidden = false }) {
  if (hidden) return null;
  const tabs = [
    { id: 'home', label: 'Ana Sayfa', icon: TabIconHome },
    { id: 'journal', label: 'Günlük', icon: TabIconJournal },
    { id: 'insights', label: 'İçgörüler', icon: TabIconInsights },
    { id: 'profile', label: 'Profil', icon: TabIconProfile },
  ];
  return (
    <div style={{
      position: 'absolute', left: 0, right: 0, bottom: 0,
      paddingTop: 8, paddingBottom: 28,
      background: 'linear-gradient(180deg, rgba(245,242,238,0) 0%, rgba(245,242,238,0.9) 30%, rgba(245,242,238,1) 60%)',
      backdropFilter: 'blur(18px) saturate(180%)',
      WebkitBackdropFilter: 'blur(18px) saturate(180%)',
      display: 'flex', justifyContent: 'space-around',
      zIndex: 40,
      borderTop: '0.5px solid rgba(43,36,56,0.08)',
    }}>
      {tabs.map(t => {
        const Icon = t.icon;
        const isActive = t.id === active;
        const c = isActive ? M.violet : M.plum40;
        return (
          <button key={t.id}
            onClick={() => onChange(t.id)}
            style={{
              flex: 1, border: 0, background: 'transparent',
              padding: '6px 0', cursor: 'pointer',
              display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 3,
              color: c, fontFamily: M.fontSans,
            }}>
            <Icon color={c} active={isActive}/>
            <span style={{ fontSize: 10, fontWeight: 500, letterSpacing: 0.1 }}>{t.label}</span>
          </button>
        );
      })}
    </div>
  );
}
function TabIconHome({ color, active }) {
  return (
    <svg width="24" height="24" viewBox="0 0 24 24" fill="none">
      <circle cx="9" cy="12" r="6" stroke={color} strokeWidth="1.6" fill={active ? color + '22' : 'none'}/>
      <circle cx="15" cy="12" r="6" stroke={color} strokeWidth="1.6"/>
    </svg>
  );
}
function TabIconJournal({ color, active }) {
  return (
    <svg width="24" height="24" viewBox="0 0 24 24" fill="none">
      <rect x="4" y="3" width="16" height="18" rx="2" stroke={color} strokeWidth="1.6" fill={active ? color + '18' : 'none'}/>
      <path d="M8 8h8M8 12h8M8 16h5" stroke={color} strokeWidth="1.4" strokeLinecap="round"/>
    </svg>
  );
}
function TabIconInsights({ color, active }) {
  return (
    <svg width="24" height="24" viewBox="0 0 24 24" fill="none">
      <path d="M4 17l4-5 4 2 5-8 3 3" stroke={color} strokeWidth="1.6" strokeLinecap="round" strokeLinejoin="round"/>
      <circle cx="4" cy="17" r="1.3" fill={color}/>
      <circle cx="20" cy="9" r="1.3" fill={color}/>
      {active && <circle cx="17" cy="9" r="5" fill={color + '18'}/>}
    </svg>
  );
}
function TabIconProfile({ color, active }) {
  return (
    <svg width="24" height="24" viewBox="0 0 24 24" fill="none">
      <circle cx="12" cy="9" r="4" stroke={color} strokeWidth="1.6" fill={active ? color + '18' : 'none'}/>
      <path d="M4 20c1-4 4.5-6 8-6s7 2 8 6" stroke={color} strokeWidth="1.6" strokeLinecap="round"/>
    </svg>
  );
}

// ─────────────────────────────────────────────────────────────
// Primary pill button (filled violet) + secondary (ghost)
// ─────────────────────────────────────────────────────────────
function PrimaryButton({ children, onClick, fullWidth = true, color = M.violet, style = {} }) {
  return (
    <button onClick={onClick} style={{
      width: fullWidth ? '100%' : undefined,
      border: 0, background: color, color: '#fff',
      padding: '16px 24px', borderRadius: 99,
      fontFamily: M.fontSans, fontSize: 16, fontWeight: 500,
      letterSpacing: 0.1, cursor: 'pointer',
      boxShadow: `0 6px 20px ${color}44, 0 1px 2px ${color}22`,
      transition: 'transform .15s ease',
      ...style,
    }}
    onMouseDown={e => e.currentTarget.style.transform = 'scale(0.98)'}
    onMouseUp={e => e.currentTarget.style.transform = ''}
    onMouseLeave={e => e.currentTarget.style.transform = ''}
    >{children}</button>
  );
}
function GhostButton({ children, onClick, fullWidth = true, style = {} }) {
  return (
    <button onClick={onClick} style={{
      width: fullWidth ? '100%' : undefined,
      border: `1px solid ${M.plum20}`, background: 'transparent', color: M.plum,
      padding: '15px 24px', borderRadius: 99,
      fontFamily: M.fontSans, fontSize: 16, fontWeight: 500,
      cursor: 'pointer', letterSpacing: 0.1,
      ...style,
    }}>{children}</button>
  );
}

// ─────────────────────────────────────────────────────────────
// Floating Action Button — the "+ Rüya" CTA
// ─────────────────────────────────────────────────────────────
function DreamFAB({ onClick, label = '+ Rüya' }) {
  return (
    <button onClick={onClick} style={{
      position: 'absolute', right: 20, bottom: 100,
      padding: '0 22px', height: 56, borderRadius: 99,
      border: 0, background: M.plum, color: '#F5F2EE',
      fontFamily: M.fontSans, fontSize: 16, fontWeight: 500,
      letterSpacing: 0.2, cursor: 'pointer',
      display: 'flex', alignItems: 'center', gap: 8,
      boxShadow: '0 10px 30px rgba(43,36,56,0.32), 0 2px 6px rgba(43,36,56,0.2)',
      zIndex: 30,
    }}>
      <span style={{ fontSize: 22, fontWeight: 300, lineHeight: 1, marginTop: -2 }}>＋</span>
      <span>Rüya</span>
    </button>
  );
}

// ─────────────────────────────────────────────────────────────
// Status bar override (dark / light) — matches ios frame
// ─────────────────────────────────────────────────────────────
function MiroraStatusBar({ dark = false }) {
  return (
    <div style={{ position: 'absolute', top: 0, left: 0, right: 0, zIndex: 10 }}>
      <IOSStatusBar dark={dark}/>
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// Symbol chip — tappable symbol inside interpretation text
// ─────────────────────────────────────────────────────────────
function SymbolChip({ label, onClick, inline = true }) {
  return (
    <span onClick={onClick} style={{
      display: 'inline-flex', alignItems: 'center', gap: 4,
      padding: '2px 9px 3px',
      margin: inline ? '0 1px' : 0,
      borderRadius: 6,
      background: 'rgba(107,91,149,0.1)',
      color: M.violet,
      fontWeight: 500,
      cursor: 'pointer',
      borderBottom: `1.5px solid ${M.violet}66`,
      letterSpacing: 0.1,
    }}>{label}</span>
  );
}

Object.assign(window, {
  M, Frameworks,
  MiroraMark, MiroraWordmark, BreathingOrb, DreamBackground,
  FrameworkBadge, TabBar, PrimaryButton, GhostButton, DreamFAB,
  MiroraStatusBar, SymbolChip,
});
