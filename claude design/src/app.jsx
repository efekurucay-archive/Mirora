// app.jsx — Mirora: 12 screens on a design canvas
// Each screen is an interactive iOS device frame. A few frames are linked
// into a mini "live flow" — dream entry → loading → interpretation.

const TWEAK_DEFAULTS = /*EDITMODE-BEGIN*/{
  "timeOfDay": "morning",
  "school": "jung",
  "density": "airy",
  "onboardStep": 1
}/*EDITMODE-END*/;

function MiroraApp() {
  const [tweaks, setTweaks] = React.useState(TWEAK_DEFAULTS);
  const [tweaksOpen, setTweaksOpen] = React.useState(false);

  // Listen for host tweak messages
  React.useEffect(() => {
    const onMsg = (e) => {
      const d = e.data;
      if (!d || !d.type) return;
      if (d.type === '__activate_edit_mode') setTweaksOpen(true);
      if (d.type === '__deactivate_edit_mode') setTweaksOpen(false);
    };
    window.addEventListener('message', onMsg);
    window.parent.postMessage({ type: '__edit_mode_available' }, '*');
    return () => window.removeEventListener('message', onMsg);
  }, []);

  const updateTweaks = (partial) => {
    setTweaks(t => ({ ...t, ...partial }));
    window.parent.postMessage({ type: '__edit_mode_set_keys', edits: partial }, '*');
  };

  // Live flow state — the 4 main tabs (Home, Journal, Insights, Profile)
  // live inside a single frame group and share tab state.
  const [tab, setTab] = React.useState('home');
  const [dreamText, setDreamText] = React.useState('');
  const [entryOpen, setEntryOpen] = React.useState(false);
  const [loading, setLoading] = React.useState(false);
  const [detailOpen, setDetailOpen] = React.useState(false);
  const [symbolOpen, setSymbolOpen] = React.useState(false);

  // Onboarding flow (screen 1)
  const [onboardLocal, setOnboardLocal] = React.useState(tweaks.onboardStep);
  React.useEffect(() => setOnboardLocal(tweaks.onboardStep), [tweaks.onboardStep]);

  const handleSubmitDream = () => {
    setEntryOpen(false);
    setLoading(true);
    setTimeout(() => {
      setLoading(false);
      setDetailOpen(true);
    }, 2200);
  };

  const frame = (title, children, w, h) => (
    <DCArtboard label={title} width={402} height={874}>
      <IOSDevice>{children}</IOSDevice>
    </DCArtboard>
  );

  return (
    <DesignCanvas>
      {/* Title block */}
      <div style={{ padding: '0 60px 30px', maxWidth: 900 }}>
        <div style={{
          fontFamily: M.fontSerif, fontSize: 48, fontWeight: 400,
          color: M.plum, letterSpacing: -0.8, marginBottom: 8,
        }}>Mirora</div>
        <div style={{ fontSize: 16, color: M.plum60, lineHeight: 1.5, maxWidth: 560 }}>
          Rüya günlüğü ve psikodinamik yorum uygulaması · iPhone 15 Pro · 12 ekran · Türkçe
        </div>
        <div style={{ fontSize: 13, color: M.plum40, marginTop: 12, maxWidth: 560 }}>
          All screens are interactive. Tap the FAB on Home to enter the live dream → loading → interpretation flow.
          Use the <strong>Tweaks</strong> panel (bottom-right) to switch time of day, psychology school, or onboarding step.
        </div>
      </div>

      {/* ─── SECTION 1: Entry & onboarding ─── */}
      <DCSection title="① Giriş Akışı" subtitle="Splash · Auth · Profile Setup">
        {frame('01  Splash / Onboarding',
          <Screen01Splash
            onboardStep={onboardLocal}
            onStepChange={v => {
              if (v === 'done') setOnboardLocal(0);
              else setOnboardLocal(v);
            }}
          />
        )}
        {frame('02  Kayıt / Giriş', <Screen02Auth onAuth={() => {}}/>)}
        {frame('03  Profil Kurulum',
          <Screen03Profile
            selectedSchool={tweaks.school}
            onSelectSchool={v => updateTweaks({ school: v })}
          />
        )}
      </DCSection>

      {/* ─── SECTION 2: Core loop — live flow ─── */}
      <DCSection title="② Rüya Akışı (canlı)" subtitle="Bu 3 ekran birbirine bağlı. + Rüya → yaz → yorum.">
        {/* Home — main frame with overlay flows */}
        <DCArtboard label="04  Ana Sayfa  ·  tab=home / journal / insights / profil" width={402} height={874}>
          <IOSDevice>
            {tab === 'home' && (
              <Screen04Home
                timeOfDay={tweaks.timeOfDay}
                activeTab={tab}
                onTabChange={setTab}
                onOpenDream={() => setDetailOpen(true)}
                onFAB={() => setEntryOpen(true)}
              />
            )}
            {tab === 'journal' && (
              <Screen08Journal
                activeTab={tab}
                onTabChange={setTab}
                onOpenDream={() => setDetailOpen(true)}
                onFAB={() => setEntryOpen(true)}
              />
            )}
            {tab === 'insights' && (
              <Screen09Insights
                activeTab={tab}
                onTabChange={setTab}
              />
            )}
            {tab === 'profile' && (
              <Screen11Settings
                activeTab={tab}
                onTabChange={setTab}
                school={tweaks.school}
                onSchoolChange={v => updateTweaks({ school: v })}
              />
            )}

            {/* overlays within this frame */}
            {entryOpen && (
              <div style={{ position: 'absolute', inset: 0, zIndex: 200 }}>
                <Screen05DreamEntry
                  text={dreamText}
                  onTextChange={setDreamText}
                  onSubmit={handleSubmitDream}
                  onClose={() => setEntryOpen(false)}
                />
              </div>
            )}
            {loading && (
              <div style={{ position: 'absolute', inset: 0, zIndex: 250 }}>
                <Screen06Loading school={tweaks.school}/>
              </div>
            )}
            {detailOpen && (
              <div style={{ position: 'absolute', inset: 0, zIndex: 300, background: M.parchment }}>
                <Screen07Interpretation
                  school={tweaks.school}
                  onOpenSymbol={() => setSymbolOpen(true)}
                  onBack={() => setDetailOpen(false)}
                />
                {symbolOpen && (
                  <div style={{ position: 'absolute', inset: 0, zIndex: 400 }}>
                    <div style={{
                      position: 'absolute', inset: 0, background: 'rgba(43,36,56,0.35)',
                    }} onClick={() => setSymbolOpen(false)}/>
                    <Screen10Symbol onClose={() => setSymbolOpen(false)}/>
                  </div>
                )}
              </div>
            )}
          </IOSDevice>
        </DCArtboard>

        {frame('05  Rüya Girişi',
          <Screen05DreamEntry
            text="Büyük bir binanın çatısındayım. Aşağıda deniz var ama tuzlu değil, süt gibi. Annemi görüyorum ama yüzü yok."
            onTextChange={() => {}}
            onSubmit={() => {}}
            onClose={() => {}}
          />
        )}

        {frame('06  Yorum Yükleniyor', <Screen06Loading school={tweaks.school}/>)}
      </DCSection>

      {/* ─── SECTION 3: Reading & library ─── */}
      <DCSection title="③ Yorum & Kütüphane" subtitle="Interpretation detail · Symbol library sheet">
        {frame('07  Yorum Detay',
          <Screen07Interpretation
            school={tweaks.school}
            onOpenSymbol={() => {}}
            onBack={() => {}}
          />
        )}
        <DCArtboard label="10  Sembol Kütüphanesi" width={402} height={874}>
          <IOSDevice>
            <div style={{ width: '100%', height: '100%', position: 'relative' }}>
              <Screen07Interpretation school={tweaks.school} onOpenSymbol={() => {}} onBack={() => {}}/>
              <div style={{ position: 'absolute', inset: 0, background: 'rgba(43,36,56,0.35)' }}/>
              <Screen10Symbol onClose={() => {}}/>
            </div>
          </IOSDevice>
        </DCArtboard>
      </DCSection>

      {/* ─── SECTION 4: Library, insights, library ─── */}
      <DCSection title="④ Günlük & İçgörüler" subtitle="Heatmap, örüntü analizi, duygusal tonlar">
        {frame('08  Rüya Günlüğü',
          <Screen08Journal
            activeTab="journal"
            onTabChange={() => {}}
            onOpenDream={() => {}}
            onFAB={() => {}}
          />
        )}
        {frame('09  Örüntü & İçgörüler',
          <Screen09Insights activeTab="insights" onTabChange={() => {}}/>
        )}
      </DCSection>

      {/* ─── SECTION 5: Profile & paywall ─── */}
      <DCSection title="⑤ Hesap" subtitle="Minimal ayarlar, freemium duvarı — yumuşak dil">
        {frame('11  Profil & Ayarlar',
          <Screen11Settings
            activeTab="profile"
            onTabChange={() => {}}
            school={tweaks.school}
            onSchoolChange={v => updateTweaks({ school: v })}
          />
        )}
        {frame('12  Premium', <Screen12Premium onClose={() => {}}/>)}
      </DCSection>

      {/* ─── System summary ─── */}
      <DCSection title="Sistem" subtitle="Palet, tipografi, tab bar">
        <DCArtboard label="Design tokens" width={520} height={420}>
          <div style={{ padding: 28, fontFamily: M.fontSans, height: '100%', background: '#fff' }}>
            <div style={{ fontFamily: M.fontSerif, fontSize: 22, color: M.plum, marginBottom: 14, letterSpacing: -0.2 }}>Palette</div>
            <div style={{ display: 'flex', gap: 10, marginBottom: 20 }}>
              {[
                ['#F5F2EE', 'parchment'],
                ['#6B5B95', 'violet'],
                ['#7FB5B0', 'teal'],
                ['#D4B896', 'sand'],
                ['#2B2438', 'plum'],
              ].map(([hex, name]) => (
                <div key={hex} style={{ flex: 1 }}>
                  <div style={{ aspectRatio: '1/1', background: hex, borderRadius: 10, border: `1px solid ${M.plum08}`, marginBottom: 6 }}/>
                  <div style={{ fontSize: 11, color: M.plum, fontWeight: 500 }}>{name}</div>
                  <div style={{ fontSize: 10, color: M.plum40, fontFamily: 'monospace' }}>{hex}</div>
                </div>
              ))}
            </div>
            <div style={{ fontFamily: M.fontSerif, fontSize: 22, color: M.plum, marginBottom: 10, letterSpacing: -0.2 }}>Type</div>
            <div style={{ display: 'flex', gap: 24 }}>
              <div>
                <div style={{ fontFamily: M.fontSerif, fontSize: 32, color: M.plum, letterSpacing: -0.4 }}>Aa</div>
                <div style={{ fontSize: 11, color: M.plum60, marginTop: 2 }}>Fraunces · headline</div>
              </div>
              <div>
                <div style={{ fontFamily: M.fontSans, fontSize: 32, color: M.plum, letterSpacing: -0.4, fontWeight: 500 }}>Aa</div>
                <div style={{ fontSize: 11, color: M.plum60, marginTop: 2 }}>SF Pro · body/UI</div>
              </div>
            </div>
            <div style={{ marginTop: 18, fontSize: 11, color: M.plum60, lineHeight: 1.55 }}>
              SF Pro on Apple; Inter fallback elsewhere. Headlines in Fraunces (organic serif) for the reflective, almost literary tone of dream interpretation.
            </div>
          </div>
        </DCArtboard>
      </DCSection>

      {/* Tweaks panel */}
      {tweaksOpen && (
        <TweaksPanel
          state={tweaks}
          setState={updateTweaks}
          onClose={() => setTweaksOpen(false)}
        />
      )}
      {/* Always-on small toggle as fallback */}
      {!tweaksOpen && (
        <button onClick={() => setTweaksOpen(true)} style={{
          position: 'fixed', right: 20, bottom: 20,
          padding: '10px 16px', borderRadius: 99,
          background: '#fff', border: `1px solid ${M.plum08}`,
          boxShadow: '0 8px 24px rgba(43,36,56,0.15)',
          cursor: 'pointer', fontFamily: M.fontSans,
          fontSize: 12, fontWeight: 600, color: M.plum, letterSpacing: 0.2,
          zIndex: 999,
        }}>⚙  Tweaks</button>
      )}
    </DesignCanvas>
  );
}

ReactDOM.createRoot(document.getElementById('root')).render(<MiroraApp/>);
