// screens-1-6.jsx — Splash, Auth, Profile Setup, Home, Dream Entry, Loading

// ─────────────────────────────────────────────────────────────
// 01 — SPLASH / ONBOARDING
// ─────────────────────────────────────────────────────────────
function Screen01Splash({ onboardStep = 0, onStepChange = () => {}, timeOfDay }) {
  const steps = [
    {
      title: 'Rüyalarında kendini gör.',
      body: 'Mirora, rüyalarını Freud, Jung ve Gestalt gibi okullarla okuyarak sana tutulan bir ayna sunar.',
    },
    {
      title: 'Her sabah, bir yorum.',
      body: 'Gördüğün rüyayı yaz; seçtiğin psikoloji okuluna göre sembolleri açımlayalım.',
    },
    {
      title: 'Zamanla, örüntüler.',
      body: 'Tekrar eden semboller ve duygular, bilinçdışının sessizce söylediklerini gösterir.',
    },
  ];
  const s = steps[onboardStep];
  const isLast = onboardStep === steps.length - 1;
  return (
    <DreamBackground timeOfDay="evening">
      <MiroraStatusBar/>
      {/* atmospheric orb */}
      <div style={{ position: 'absolute', top: 90, left: '50%', transform: 'translateX(-50%)' }}>
        <BreathingOrb size={320} color={M.violet} slow/>
      </div>
      <div style={{ position: 'absolute', top: 60, right: -40 }}>
        <BreathingOrb size={180} color={M.teal} slow/>
      </div>

      <div style={{
        position: 'absolute', top: 90, left: 0, right: 0,
        display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 18,
        animation: 'mirora-fade-in 1.4s ease both',
      }}>
        <MiroraMark size={56} color={M.plum} breathing/>
        <MiroraWordmark size={22}/>
      </div>

      {/* copy + controls */}
      <div style={{
        position: 'absolute', left: 0, right: 0, bottom: 0,
        padding: '0 32px 50px', display: 'flex', flexDirection: 'column', gap: 28,
        animation: 'mirora-fade-in .6s ease both',
      }} key={onboardStep}>
        <div>
          <div style={{
            fontFamily: M.fontSerif, fontSize: 34, fontWeight: 400, lineHeight: 1.15,
            color: M.plum, letterSpacing: -0.5, marginBottom: 14,
            textWrap: 'pretty',
          }}>{s.title}</div>
          <div style={{
            fontSize: 16, fontWeight: 400, lineHeight: 1.5,
            color: M.plum60, letterSpacing: 0.1, textWrap: 'pretty',
          }}>{s.body}</div>
        </div>
        {/* step dots */}
        <div style={{ display: 'flex', gap: 6, justifyContent: 'center' }}>
          {steps.map((_, i) => (
            <div key={i} style={{
              width: i === onboardStep ? 22 : 6, height: 6, borderRadius: 99,
              background: i === onboardStep ? M.violet : M.plum20,
              transition: 'width .3s ease',
            }}/>
          ))}
        </div>
        <PrimaryButton onClick={() => onStepChange(isLast ? 'done' : onboardStep + 1)}>
          {isLast ? 'Başla' : 'Devam'}
        </PrimaryButton>
      </div>
    </DreamBackground>
  );
}

// ─────────────────────────────────────────────────────────────
// 02 — AUTH
// ─────────────────────────────────────────────────────────────
function Screen02Auth({ onAuth = () => {} }) {
  return (
    <DreamBackground timeOfDay="morning">
      <MiroraStatusBar/>
      <div style={{ paddingTop: 70, display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 10 }}>
        <MiroraMark size={40} color={M.violet}/>
        <MiroraWordmark size={16}/>
      </div>

      <div style={{ padding: '54px 28px 0' }}>
        <div style={{
          fontFamily: M.fontSerif, fontSize: 30, fontWeight: 400, lineHeight: 1.15,
          color: M.plum, letterSpacing: -0.4, marginBottom: 8,
        }}>Hoş geldin.</div>
        <div style={{ fontSize: 15, color: M.plum60, lineHeight: 1.5, marginBottom: 32 }}>
          Rüyaların sadece senin. Sadece sen görürsün.
        </div>

        {/* SSO buttons */}
        <button onClick={() => onAuth('apple')} style={{
          width: '100%', border: 0, background: M.plum, color: '#fff',
          padding: '14px 20px', borderRadius: 14, marginBottom: 10,
          fontFamily: M.fontSans, fontSize: 16, fontWeight: 500,
          display: 'flex', alignItems: 'center', justifyContent: 'center', gap: 10,
          cursor: 'pointer',
        }}>
          <svg width="16" height="19" viewBox="0 0 16 19" fill="#fff">
            <path d="M13.2 14.3c-.3.7-.6 1.3-1 1.9-.6.8-1.1 1.4-1.5 1.7-.6.5-1.2.8-1.9.8-.5 0-1-.1-1.7-.4-.7-.3-1.3-.4-1.8-.4-.6 0-1.2.1-1.9.4-.7.3-1.3.4-1.7.5-.6 0-1.2-.3-1.9-.9-.4-.4-1-1-1.6-1.9-.7-.9-1.2-2-1.6-3.3C.2 11.2 0 10 0 8.8c0-1.3.3-2.5.9-3.5.5-.8 1.1-1.4 1.9-1.9.8-.5 1.7-.7 2.6-.7.5 0 1.1.2 1.9.5.8.3 1.3.5 1.5.5.2 0 .8-.2 1.7-.6 1-.4 1.8-.5 2.5-.4 1.9.2 3.3.9 4.3 2.3-1.7 1-2.5 2.5-2.5 4.3 0 1.5.5 2.7 1.6 3.6.5.4 1 .8 1.6 1-.1.4-.3.7-.5 1.1zM11.2.4c0 .9-.3 1.8-1 2.6-.8.9-1.8 1.5-2.8 1.4 0-.1 0-.2 0-.3 0-.9.4-1.8 1.1-2.6.4-.4.8-.7 1.3-1 .5-.3 1-.4 1.4-.5 0 .2 0 .3 0 .4z"/>
          </svg>
          Apple ile devam et
        </button>

        <button onClick={() => onAuth('google')} style={{
          width: '100%', border: `1px solid ${M.plum20}`, background: '#fff', color: M.plum,
          padding: '14px 20px', borderRadius: 14, marginBottom: 24,
          fontFamily: M.fontSans, fontSize: 16, fontWeight: 500,
          display: 'flex', alignItems: 'center', justifyContent: 'center', gap: 10,
          cursor: 'pointer',
        }}>
          <svg width="18" height="18" viewBox="0 0 48 48">
            <path fill="#EA4335" d="M24 9.5c3.5 0 6.6 1.2 9 3.5l6.7-6.7C35.6 2.4 30.2 0 24 0 14.6 0 6.5 5.4 2.6 13.2l7.8 6C12.3 13.2 17.7 9.5 24 9.5z"/>
            <path fill="#4285F4" d="M46.5 24.5c0-1.6-.1-3.1-.4-4.5H24v9h12.7c-.5 2.9-2.1 5.3-4.4 7l7.6 5.9c4.4-4.1 7-10.1 7-17.4z"/>
            <path fill="#FBBC05" d="M10.4 28.8c-.5-1.5-.8-3.1-.8-4.8s.3-3.3.8-4.8l-7.8-6C.9 16.4 0 20.1 0 24s.9 7.6 2.6 10.8l7.8-6z"/>
            <path fill="#34A853" d="M24 48c6.5 0 11.9-2.1 15.8-5.8l-7.6-5.9c-2.1 1.4-4.8 2.2-8.2 2.2-6.3 0-11.7-3.7-13.6-9.7l-7.8 6C6.5 42.6 14.6 48 24 48z"/>
          </svg>
          Google ile devam et
        </button>

        <div style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 24, color: M.plum40, fontSize: 13 }}>
          <div style={{ flex: 1, height: 1, background: M.plum08 }}/>
          <span>veya e-posta</span>
          <div style={{ flex: 1, height: 1, background: M.plum08 }}/>
        </div>

        <AuthInput label="E-posta" placeholder="sen@mirora.app"/>
        <AuthInput label="Şifre" placeholder="•••••••••" type="password"/>

        <div style={{ marginTop: 24 }}>
          <PrimaryButton onClick={() => onAuth('email')}>Giriş yap</PrimaryButton>
        </div>
        <div style={{ textAlign: 'center', marginTop: 16, fontSize: 14, color: M.plum60 }}>
          Hesabın yok mu? <span style={{ color: M.violet, fontWeight: 500 }}>Kayıt ol</span>
        </div>
      </div>
    </DreamBackground>
  );
}
function AuthInput({ label, placeholder, type = 'text' }) {
  return (
    <div style={{ marginBottom: 12 }}>
      <div style={{ fontSize: 12, color: M.plum60, marginBottom: 6, letterSpacing: 0.1 }}>{label}</div>
      <input type={type} placeholder={placeholder} style={{
        width: '100%', padding: '14px 16px', borderRadius: 12,
        border: `1px solid ${M.plum08}`, background: 'rgba(255,255,255,0.6)',
        fontFamily: M.fontSans, fontSize: 15, color: M.plum,
        outline: 'none',
      }}/>
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// 03 — PROFILE SETUP
// ─────────────────────────────────────────────────────────────
function Screen03Profile({ selectedSchool = 'jung', onSelectSchool = () => {}, onDone = () => {} }) {
  const schools = [
    { id: 'freud',   name: 'Freud',  desc: 'Rüyaları bilinçdışı arzuların, bastırılmış duyguların dili olarak okur.', color: M.violet },
    { id: 'jung',    name: 'Jung',   desc: 'Arketipler ve kolektif bilinçdışı üzerinden sembolik anlamları arar.',   color: M.teal },
    { id: 'gestalt', name: 'Gestalt',desc: 'Her sembolü rüyayı görenin bir parçası olarak ele alır; bütünü vurgular.',color: M.sand },
  ];
  return (
    <DreamBackground timeOfDay="morning">
      <MiroraStatusBar/>
      <div style={{ padding: '64px 28px 20px' }}>
        <div style={{ fontSize: 13, color: M.plum40, letterSpacing: 0.8, textTransform: 'uppercase', marginBottom: 14 }}>
          Adım 2 / 3
        </div>
        <div style={{
          fontFamily: M.fontSerif, fontSize: 30, fontWeight: 400, lineHeight: 1.15,
          color: M.plum, letterSpacing: -0.4, marginBottom: 8, textWrap: 'balance',
        }}>Hangi ayna ile bakalım?</div>
        <div style={{ fontSize: 15, color: M.plum60, lineHeight: 1.5, marginBottom: 24 }}>
          Seçtiğin okul yorumlarını şekillendirir. İstediğin zaman değiştirebilirsin.
        </div>

        {schools.map(s => {
          const active = s.id === selectedSchool;
          return (
            <div key={s.id} onClick={() => onSelectSchool(s.id)} style={{
              border: `1.5px solid ${active ? s.color : M.plum08}`,
              background: active ? `${s.color}0f` : 'rgba(255,255,255,0.55)',
              borderRadius: 18, padding: '16px 18px', marginBottom: 12,
              cursor: 'pointer', transition: 'all .2s',
              display: 'flex', gap: 14,
            }}>
              <div style={{
                width: 24, height: 24, borderRadius: 99,
                border: `1.5px solid ${active ? s.color : M.plum20}`,
                background: active ? s.color : 'transparent',
                flexShrink: 0, marginTop: 2,
                display: 'flex', alignItems: 'center', justifyContent: 'center',
              }}>
                {active && <div style={{ width: 8, height: 8, borderRadius: 99, background: '#fff' }}/>}
              </div>
              <div>
                <div style={{ fontSize: 17, fontWeight: 600, color: M.plum, marginBottom: 4 }}>{s.name}</div>
                <div style={{ fontSize: 13, color: M.plum60, lineHeight: 1.45 }}>{s.desc}</div>
              </div>
            </div>
          );
        })}

        <div style={{ marginTop: 24 }}>
          <PrimaryButton onClick={onDone}>Devam</PrimaryButton>
        </div>
      </div>
    </DreamBackground>
  );
}

// ─────────────────────────────────────────────────────────────
// 04 — HOME
// ─────────────────────────────────────────────────────────────
function Screen04Home({ timeOfDay = 'morning', onOpenDream, onFAB, activeTab, onTabChange, lastDream }) {
  const greeting = timeOfDay === 'evening' ? 'İyi geceler' : 'Günaydın';
  const subtitle = timeOfDay === 'evening' ? 'Ay yavaş ilerliyor.' : 'Bugün, dün gece konuşur.';
  return (
    <DreamBackground timeOfDay={timeOfDay}>
      <MiroraStatusBar/>
      {/* soft orb upper-right */}
      <div style={{ position: 'absolute', top: -60, right: -80, pointerEvents: 'none' }}>
        <BreathingOrb size={280} color={timeOfDay === 'evening' ? M.violet : M.sand} slow/>
      </div>

      <div style={{ padding: '62px 24px 20px', position: 'relative', zIndex: 1 }}>
        <div style={{ fontSize: 13, color: M.plum40, letterSpacing: 0.6, textTransform: 'uppercase', marginBottom: 6 }}>
          {greeting}, Elif
        </div>
        <div style={{
          fontFamily: M.fontSerif, fontSize: 32, fontWeight: 400, lineHeight: 1.15,
          color: M.plum, letterSpacing: -0.4, textWrap: 'pretty',
        }}>{subtitle}</div>
      </div>

      {/* last dream card */}
      <div style={{ padding: '18px 20px 0' }}>
        <div style={{ fontSize: 11, color: M.plum40, letterSpacing: 1, textTransform: 'uppercase', marginBottom: 10, paddingLeft: 4 }}>
          Son rüyan
        </div>
        <div onClick={onOpenDream} style={{
          background: 'rgba(255,255,255,0.7)',
          backdropFilter: 'blur(10px)',
          borderRadius: 22,
          padding: 20,
          border: `1px solid ${M.plum08}`,
          cursor: 'pointer',
          boxShadow: '0 1px 2px rgba(43,36,56,0.04), 0 10px 30px rgba(43,36,56,0.06)',
        }}>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 10 }}>
            <FrameworkBadge framework="jung"/>
            <div style={{ fontSize: 12, color: M.plum40 }}>Bu sabah · 06:42</div>
          </div>
          <div style={{
            fontFamily: M.fontSerif, fontSize: 19, fontWeight: 400, color: M.plum,
            lineHeight: 1.35, marginBottom: 10, letterSpacing: -0.2,
          }}>
            "Su dolu bir evden çıkıyorum; anahtar elimde kalıyor."
          </div>
          <div style={{ fontSize: 13, color: M.plum60, lineHeight: 1.5 }}>
            Su, bilinçdışının akışkan yüzü. Ev içsel yapı. Elinde kalan anahtar — hâlâ açılabilir bir kapı…
          </div>
          <div style={{ marginTop: 14, display: 'flex', gap: 6 }}>
            {['su', 'ev', 'anahtar'].map(s => (
              <span key={s} style={{
                fontSize: 11, padding: '4px 9px', borderRadius: 99,
                background: M.plum04, color: M.plum60, letterSpacing: 0.2,
              }}>#{s}</span>
            ))}
          </div>
        </div>
      </div>

      {/* quick stats */}
      <div style={{ padding: '20px 20px 160px', display: 'flex', gap: 10 }}>
        <StatCard label="Bu hafta" value="4" sub="rüya"/>
        <StatCard label="Toplam" value="47" sub="kayıt"/>
        <StatCard label="Süregelen" value="12" sub="gün"/>
      </div>

      <DreamFAB onClick={onFAB}/>
      <TabBar active={activeTab} onChange={onTabChange}/>
    </DreamBackground>
  );
}
function StatCard({ label, value, sub }) {
  return (
    <div style={{
      flex: 1, background: 'rgba(255,255,255,0.55)',
      border: `1px solid ${M.plum08}`,
      borderRadius: 16, padding: '12px 14px',
    }}>
      <div style={{ fontSize: 11, color: M.plum40, letterSpacing: 0.2, marginBottom: 4 }}>{label}</div>
      <div style={{ display: 'flex', alignItems: 'baseline', gap: 4 }}>
        <div style={{ fontFamily: M.fontSerif, fontSize: 28, fontWeight: 400, color: M.plum, letterSpacing: -0.3 }}>{value}</div>
        <div style={{ fontSize: 12, color: M.plum60 }}>{sub}</div>
      </div>
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// 05 — DREAM ENTRY
// ─────────────────────────────────────────────────────────────
function Screen05DreamEntry({ text, onTextChange, onSubmit, onClose }) {
  return (
    <DreamBackground timeOfDay="evening">
      <MiroraStatusBar/>
      <div style={{
        display: 'flex', justifyContent: 'space-between', alignItems: 'center',
        padding: '58px 20px 10px', position: 'relative', zIndex: 2,
      }}>
        <button onClick={onClose} style={{
          border: 0, background: 'transparent', color: M.plum60,
          fontFamily: M.fontSans, fontSize: 15, cursor: 'pointer', padding: 8,
        }}>Kapat</button>
        <div style={{ fontSize: 12, color: M.plum40, letterSpacing: 0.4, textTransform: 'uppercase' }}>
          Bu gece
        </div>
        <button onClick={() => {}} style={{
          border: 0, background: 'transparent',
          width: 32, height: 32, borderRadius: 99,
          display: 'flex', alignItems: 'center', justifyContent: 'center',
          color: M.plum60, cursor: 'pointer',
        }}>
          {/* mic icon */}
          <svg width="16" height="20" viewBox="0 0 16 20" fill="none">
            <rect x="4" y="1" width="8" height="12" rx="4" stroke={M.plum60} strokeWidth="1.6"/>
            <path d="M1 9a7 7 0 0014 0M8 16v3" stroke={M.plum60} strokeWidth="1.6" strokeLinecap="round"/>
          </svg>
        </button>
      </div>

      <div style={{ padding: '30px 28px 0' }}>
        <div style={{
          fontFamily: M.fontSerif, fontSize: 15, color: M.plum40,
          fontStyle: 'italic', marginBottom: 18, letterSpacing: 0.1,
        }}>Bu gece ne gördün?</div>
        <textarea
          value={text}
          onChange={e => onTextChange(e.target.value)}
          placeholder="Rüyayı hatırladığın gibi, akışla yaz. Mantık ya da sıra aramaya gerek yok…"
          style={{
            width: '100%', minHeight: 220,
            border: 0, background: 'transparent', outline: 'none',
            fontFamily: M.fontSerif, fontSize: 20, fontWeight: 400, lineHeight: 1.5,
            color: M.plum, letterSpacing: -0.1, resize: 'none',
          }}/>
      </div>

      {/* bottom submit bar */}
      <div style={{
        position: 'absolute', left: 0, right: 0, bottom: 0,
        padding: '16px 20px 36px',
        background: 'linear-gradient(180deg, rgba(245,242,238,0) 0%, rgba(245,242,238,0.95) 50%)',
        display: 'flex', alignItems: 'center', gap: 12, zIndex: 3,
      }}>
        <div style={{ flex: 1, fontSize: 12, color: M.plum40 }}>
          {(text || '').trim().split(/\s+/).filter(Boolean).length} kelime
        </div>
        <button onClick={onSubmit} disabled={!text.trim()} style={{
          border: 0, padding: '12px 20px', borderRadius: 99,
          background: text.trim() ? M.violet : M.plum20, color: '#fff',
          fontFamily: M.fontSans, fontSize: 15, fontWeight: 500,
          cursor: text.trim() ? 'pointer' : 'default',
          letterSpacing: 0.1,
        }}>Yorumla →</button>
      </div>
    </DreamBackground>
  );
}

// ─────────────────────────────────────────────────────────────
// 06 — LOADING / INTERPRETATION IN PROGRESS
// ─────────────────────────────────────────────────────────────
function Screen06Loading({ school = 'jung' }) {
  const f = Frameworks[school];
  const steps = [
    'Metin ayrıştırılıyor',
    'Semboller kütüphaneyle eşleşiyor',
    `${f.label} çerçevesinde okunuyor`,
    'Yorum dokunuyor',
  ];
  const [stage, setStage] = React.useState(0);
  React.useEffect(() => {
    const id = setInterval(() => {
      setStage(s => (s + 1) % steps.length);
    }, 1400);
    return () => clearInterval(id);
  }, []);
  return (
    <DreamBackground timeOfDay="evening">
      <MiroraStatusBar/>
      <div style={{
        position: 'absolute', inset: 0,
        display: 'flex', flexDirection: 'column',
        alignItems: 'center', justifyContent: 'center',
      }}>
        {/* multi-ring breathing orb */}
        <div style={{ position: 'relative', width: 280, height: 280, display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
          <BreathingOrb size={280} color={f.color} slow/>
          <div style={{
            position: 'absolute',
            width: 160, height: 160, borderRadius: 99,
            border: `1px solid ${f.color}55`,
            animation: 'mirora-breathe-slow 5s ease-in-out infinite',
          }}/>
          <div style={{
            position: 'absolute',
            width: 100, height: 100, borderRadius: 99,
            border: `1px solid ${f.color}`,
            animation: 'mirora-breathe 3.5s ease-in-out infinite',
          }}/>
        </div>
        <div style={{
          fontFamily: M.fontSerif, fontSize: 22, fontWeight: 400,
          color: M.plum, marginTop: 24, letterSpacing: -0.2,
        }}>Rüyan okunuyor</div>
        <div style={{ marginTop: 24, display: 'flex', flexDirection: 'column', gap: 10, alignItems: 'center' }}>
          {steps.map((s, i) => (
            <div key={i} style={{
              display: 'flex', alignItems: 'center', gap: 10,
              opacity: i === stage ? 1 : i < stage ? 0.4 : 0.25,
              transition: 'opacity .4s',
            }}>
              <div style={{
                width: 5, height: 5, borderRadius: 99,
                background: i <= stage ? f.color : M.plum20,
              }}/>
              <div style={{ fontSize: 13, color: M.plum60, letterSpacing: 0.1 }}>{s}</div>
            </div>
          ))}
        </div>
        <div style={{ marginTop: 30 }}>
          <FrameworkBadge framework={school}/>
        </div>
      </div>
    </DreamBackground>
  );
}

Object.assign(window, {
  Screen01Splash, Screen02Auth, Screen03Profile,
  Screen04Home, Screen05DreamEntry, Screen06Loading,
});
