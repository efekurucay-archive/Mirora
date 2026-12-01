// screens-7-12.jsx — Interpretation, Journal, Insights, Symbols, Settings, Premium

// ─────────────────────────────────────────────────────────────
// 07 — INTERPRETATION DETAIL
// ─────────────────────────────────────────────────────────────
function Screen07Interpretation({ school = 'jung', onOpenSymbol, onBack }) {
  const f = Frameworks[school];
  return (
    <DreamBackground timeOfDay="morning">
      <MiroraStatusBar/>
      {/* header */}
      <div style={{
        display: 'flex', justifyContent: 'space-between', alignItems: 'center',
        padding: '58px 18px 10px',
      }}>
        <button onClick={onBack} style={{
          border: 0, background: 'rgba(255,255,255,0.7)',
          width: 36, height: 36, borderRadius: 99,
          display: 'flex', alignItems: 'center', justifyContent: 'center',
          cursor: 'pointer', boxShadow: '0 1px 3px rgba(43,36,56,0.08)',
        }}>
          <svg width="8" height="14" viewBox="0 0 8 14"><path d="M7 1L1 7l6 6" stroke={M.plum} strokeWidth="1.8" fill="none" strokeLinecap="round"/></svg>
        </button>
        <div style={{ fontSize: 12, color: M.plum40, letterSpacing: 0.4 }}>3 Mart · 06:42</div>
        <button style={{
          border: 0, background: 'rgba(255,255,255,0.7)',
          width: 36, height: 36, borderRadius: 99, cursor: 'pointer',
          display: 'flex', alignItems: 'center', justifyContent: 'center',
          boxShadow: '0 1px 3px rgba(43,36,56,0.08)',
        }}>
          <svg width="14" height="16" viewBox="0 0 14 16"><path d="M1 1h12v14l-6-4-6 4V1z" stroke={M.plum} strokeWidth="1.6" fill="none" strokeLinejoin="round"/></svg>
        </button>
      </div>

      <div style={{ padding: '14px 24px 40px' }}>
        <FrameworkBadge framework={school} size="lg"/>

        <div style={{
          fontFamily: M.fontSerif, fontSize: 26, fontWeight: 400, lineHeight: 1.25,
          color: M.plum, letterSpacing: -0.3, margin: '18px 0 16px',
          fontStyle: 'italic',
        }}>
          "Su dolu bir evden çıkıyorum; anahtar elimde kalıyor."
        </div>

        <div style={{
          height: 1, background: `linear-gradient(90deg, ${f.color}44 0%, transparent 100%)`,
          marginBottom: 20,
        }}/>

        <div style={{ fontSize: 16, lineHeight: 1.7, color: M.plum, letterSpacing: 0.1 }}>
          Rüyanda <SymbolChip label="su" onClick={() => onOpenSymbol('su')}/> tüm bir evi — yani içsel yapını — doldurmuş.
          Jung için <SymbolChip label="ev" onClick={() => onOpenSymbol('ev')}/> psişenin kendisidir; farklı odalar, kişiliğin
          farklı katmanları. Suyun evi doldurması, bastırılmış duygusal içeriğin artık yapıya sızdığını söyler.
          <br/><br/>
          Ancak dışarı çıkman önemli: <strong style={{ color: M.plum, fontWeight: 600 }}>boğulmaya değil, tanık olmaya</strong> seçtiğin anlamına gelir.
          Elinde kalan <SymbolChip label="anahtar" onClick={() => onOpenSymbol('anahtar')}/> ise eşik sembolü — geri dönülebilir, yeniden girilebilir bir iç dünya.
          <br/><br/>
          <span style={{ color: M.plum60, fontStyle: 'italic' }}>
            "Kapıyı kapatmakla kilidi kaybetmek arasında, bilinç bir seçim yapar."
          </span>
        </div>

        <div style={{ marginTop: 28 }}>
          <div style={{ fontSize: 11, color: M.plum40, letterSpacing: 0.8, textTransform: 'uppercase', marginBottom: 10 }}>
            Belirgin Semboller
          </div>
          <div style={{ display: 'flex', flexWrap: 'wrap', gap: 8 }}>
            {[
              { s: 'su', m: 'bilinçdışı' },
              { s: 'ev', m: 'psişe' },
              { s: 'anahtar', m: 'eşik' },
              { s: 'çıkış', m: 'bireyleşme' },
            ].map(t => (
              <div key={t.s} onClick={() => onOpenSymbol(t.s)} style={{
                padding: '10px 14px', borderRadius: 12,
                background: 'rgba(255,255,255,0.7)',
                border: `1px solid ${M.plum08}`, cursor: 'pointer',
              }}>
                <div style={{ fontSize: 14, fontWeight: 500, color: M.plum }}>{t.s}</div>
                <div style={{ fontSize: 11, color: f.color, marginTop: 2, letterSpacing: 0.2 }}>{t.m}</div>
              </div>
            ))}
          </div>
        </div>

        <div style={{ marginTop: 28, display: 'flex', gap: 10 }}>
          <GhostButton fullWidth>Diğer okullarla oku</GhostButton>
        </div>
      </div>
    </DreamBackground>
  );
}

// ─────────────────────────────────────────────────────────────
// 08 — JOURNAL (heatmap + list)
// ─────────────────────────────────────────────────────────────
function Screen08Journal({ activeTab, onTabChange, onOpenDream, onFAB }) {
  // 12 cols × 7 rows heatmap
  const cells = React.useMemo(() => {
    const arr = [];
    for (let i = 0; i < 12 * 7; i++) {
      const v = Math.random();
      arr.push(v < 0.35 ? 0 : v < 0.6 ? 1 : v < 0.82 ? 2 : 3);
    }
    return arr;
  }, []);
  const months = ['Oca', 'Şub', 'Mar', 'Nis', 'May', 'Haz', 'Tem', 'Ağu', 'Eyl', 'Eki', 'Kas', 'Ara'];
  const heatShades = [M.plum04, 'rgba(107,91,149,0.2)', 'rgba(107,91,149,0.5)', M.violet];

  const [filter, setFilter] = React.useState('all');

  const dreams = [
    { d: '3 Mar', t: 'Su dolu bir evden çıkıyorum…', fw: 'jung', tags: ['su','ev'] },
    { d: '1 Mar', t: 'Tanımadığım bir sokakta koşuyorum.', fw: 'freud', tags: ['koşmak'] },
    { d: '28 Şub', t: 'Ayna bana bakmıyor.', fw: 'jung', tags: ['ayna'] },
    { d: '26 Şub', t: 'Eski evimizin tavanı açılıyor.', fw: 'gestalt', tags: ['ev','gökyüzü'] },
    { d: '24 Şub', t: 'Bir çocuk bana mektup veriyor.', fw: 'freud', tags: ['çocuk','mektup'] },
    { d: '21 Şub', t: 'Köpek uçuyor, hafif.', fw: 'jung', tags: ['hayvan'] },
  ];

  return (
    <DreamBackground timeOfDay="morning">
      <MiroraStatusBar/>
      <div style={{ padding: '58px 20px 14px' }}>
        <div style={{
          fontFamily: M.fontSerif, fontSize: 30, fontWeight: 400,
          color: M.plum, letterSpacing: -0.4,
        }}>Günlük</div>
        <div style={{ fontSize: 13, color: M.plum60, marginTop: 2 }}>47 rüya · 2025</div>
      </div>

      {/* heatmap */}
      <div style={{
        margin: '8px 20px 0',
        background: 'rgba(255,255,255,0.6)',
        borderRadius: 18, padding: '14px 14px 10px',
        border: `1px solid ${M.plum08}`,
      }}>
        <div style={{ display: 'flex', gap: 3, marginBottom: 6 }}>
          {cells.map((v, i) => (
            <div key={i} style={{ display: i % 7 === 0 ? 'flex' : 'none' }}/>
          ))}
          {Array.from({ length: 12 }, (_, col) => (
            <div key={col} style={{ flex: 1, display: 'flex', flexDirection: 'column', gap: 3 }}>
              {Array.from({ length: 7 }, (_, row) => {
                const v = cells[col * 7 + row];
                return <div key={row} style={{
                  aspectRatio: '1/1', borderRadius: 3,
                  background: heatShades[v],
                }}/>;
              })}
            </div>
          ))}
        </div>
        <div style={{ display: 'flex', justifyContent: 'space-between', marginTop: 6 }}>
          {months.map(m => (
            <div key={m} style={{ fontSize: 9, color: M.plum40, flex: 1, textAlign: 'center' }}>{m}</div>
          ))}
        </div>
      </div>

      {/* filter chips */}
      <div style={{
        display: 'flex', gap: 8, padding: '18px 20px 10px',
        overflowX: 'auto', whiteSpace: 'nowrap',
      }}>
        {[
          { id: 'all', l: 'Tümü' },
          { id: 'jung', l: '· Jung' },
          { id: 'freud', l: '· Freud' },
          { id: 'gestalt', l: '· Gestalt' },
          { id: 'water', l: '#su' },
          { id: 'mirror', l: '#ayna' },
        ].map(c => {
          const isActive = filter === c.id;
          return (
            <button key={c.id} onClick={() => setFilter(c.id)} style={{
              flexShrink: 0,
              border: `1px solid ${isActive ? M.plum : M.plum08}`,
              background: isActive ? M.plum : 'rgba(255,255,255,0.6)',
              color: isActive ? '#F5F2EE' : M.plum,
              padding: '7px 14px', borderRadius: 99,
              fontSize: 13, fontFamily: M.fontSans, fontWeight: 500,
              cursor: 'pointer', letterSpacing: 0.1,
            }}>{c.l}</button>
          );
        })}
      </div>

      {/* dream list */}
      <div style={{ padding: '4px 20px 160px', display: 'flex', flexDirection: 'column', gap: 10 }}>
        {dreams.map((d, i) => (
          <div key={i} onClick={onOpenDream} style={{
            background: 'rgba(255,255,255,0.72)',
            borderRadius: 16, padding: '14px 16px',
            border: `1px solid ${M.plum08}`, cursor: 'pointer',
          }}>
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 6 }}>
              <div style={{ fontSize: 11, color: M.plum40, letterSpacing: 0.4, textTransform: 'uppercase' }}>{d.d}</div>
              <FrameworkBadge framework={d.fw}/>
            </div>
            <div style={{
              fontFamily: M.fontSerif, fontSize: 16, color: M.plum,
              lineHeight: 1.35, letterSpacing: -0.1,
            }}>{d.t}</div>
            <div style={{ marginTop: 8, display: 'flex', gap: 6 }}>
              {d.tags.map(t => (
                <span key={t} style={{
                  fontSize: 11, padding: '3px 8px', borderRadius: 99,
                  background: M.plum04, color: M.plum60,
                }}>#{t}</span>
              ))}
            </div>
          </div>
        ))}
      </div>

      <DreamFAB onClick={onFAB}/>
      <TabBar active={activeTab} onChange={onTabChange}/>
    </DreamBackground>
  );
}

// ─────────────────────────────────────────────────────────────
// 09 — INSIGHTS
// ─────────────────────────────────────────────────────────────
function Screen09Insights({ activeTab, onTabChange }) {
  const symbols = [
    { name: 'su',     count: 14, c: M.violet },
    { name: 'ev',     count: 11, c: M.teal },
    { name: 'ayna',   count: 9,  c: M.sand },
    { name: 'anahtar',count: 7,  c: M.violet },
    { name: 'çocuk',  count: 6,  c: M.teal },
    { name: 'koşmak', count: 5,  c: M.plum60 },
  ];
  const max = symbols[0].count;
  const tones = [
    { t: 'Endişe', v: 0.38, c: M.violet },
    { t: 'Merak',  v: 0.27, c: M.teal },
    { t: 'Huzur',  v: 0.18, c: M.sand },
    { t: 'Üzüntü', v: 0.12, c: M.plum60 },
    { t: 'Diğer',  v: 0.05, c: M.plum20 },
  ];

  return (
    <DreamBackground timeOfDay="morning">
      <MiroraStatusBar/>
      <div style={{ padding: '58px 20px 8px' }}>
        <div style={{ fontFamily: M.fontSerif, fontSize: 30, fontWeight: 400, color: M.plum, letterSpacing: -0.4 }}>
          İçgörüler
        </div>
        <div style={{ fontSize: 13, color: M.plum60, marginTop: 2 }}>Son 30 gün</div>
      </div>

      {/* big pull quote */}
      <div style={{
        margin: '18px 20px 0',
        background: 'rgba(107,91,149,0.08)',
        border: `1px solid ${M.violet}22`,
        borderRadius: 20, padding: '18px 18px 16px',
        position: 'relative',
      }}>
        <div style={{
          position: 'absolute', top: -6, left: 14,
          fontFamily: M.fontSerif, fontSize: 44, color: M.violet,
          fontStyle: 'italic', opacity: 0.35, lineHeight: 1,
        }}>"</div>
        <div style={{
          fontFamily: M.fontSerif, fontSize: 17, color: M.plum,
          lineHeight: 1.4, letterSpacing: -0.1, paddingLeft: 14,
        }}>
          Son iki haftadır rüyalarında <strong style={{ fontWeight: 600 }}>kapanan kapılar</strong> tekrar ediyor.
          Bir <strong style={{ fontWeight: 600 }}>geçiş dönemi</strong> olabilir mi?
        </div>
      </div>

      {/* Top symbols */}
      <div style={{ padding: '22px 20px 0' }}>
        <SectionHead label="En sık semboller"/>
        <div style={{
          background: 'rgba(255,255,255,0.6)',
          border: `1px solid ${M.plum08}`,
          borderRadius: 18, padding: '14px 16px',
        }}>
          {symbols.map((s, i) => (
            <div key={s.name} style={{
              display: 'flex', alignItems: 'center', gap: 10,
              padding: '8px 0',
              borderBottom: i < symbols.length - 1 ? `1px solid ${M.plum04}` : 'none',
            }}>
              <div style={{ width: 74, fontSize: 14, color: M.plum, fontWeight: 500 }}>{s.name}</div>
              <div style={{ flex: 1, height: 6, background: M.plum04, borderRadius: 99, overflow: 'hidden' }}>
                <div style={{
                  width: `${(s.count / max) * 100}%`, height: '100%',
                  background: s.c, borderRadius: 99,
                }}/>
              </div>
              <div style={{ width: 24, textAlign: 'right', fontSize: 13, color: M.plum60 }}>{s.count}</div>
            </div>
          ))}
        </div>
      </div>

      {/* Emotional tones — stacked bar */}
      <div style={{ padding: '22px 20px 0' }}>
        <SectionHead label="Baskın duygusal tonlar"/>
        <div style={{
          background: 'rgba(255,255,255,0.6)',
          border: `1px solid ${M.plum08}`,
          borderRadius: 18, padding: '16px',
        }}>
          <div style={{ display: 'flex', height: 14, borderRadius: 99, overflow: 'hidden', marginBottom: 14 }}>
            {tones.map(t => (
              <div key={t.t} style={{ width: `${t.v * 100}%`, background: t.c }}/>
            ))}
          </div>
          <div style={{ display: 'flex', flexWrap: 'wrap', gap: '8px 16px' }}>
            {tones.map(t => (
              <div key={t.t} style={{ display: 'flex', alignItems: 'center', gap: 6 }}>
                <div style={{ width: 8, height: 8, borderRadius: 99, background: t.c }}/>
                <div style={{ fontSize: 13, color: M.plum }}>{t.t}</div>
                <div style={{ fontSize: 12, color: M.plum40 }}>{Math.round(t.v*100)}%</div>
              </div>
            ))}
          </div>
        </div>
      </div>

      {/* Framework split */}
      <div style={{ padding: '22px 20px 160px' }}>
        <SectionHead label="Okulların getirisi"/>
        <div style={{ display: 'flex', gap: 10 }}>
          {[
            { fw: 'jung', pct: 52 },
            { fw: 'freud', pct: 31 },
            { fw: 'gestalt', pct: 17 },
          ].map(x => {
            const f = Frameworks[x.fw];
            return (
              <div key={x.fw} style={{
                flex: 1, background: 'rgba(255,255,255,0.6)',
                border: `1px solid ${M.plum08}`,
                borderRadius: 16, padding: '14px 12px',
              }}>
                <FrameworkBadge framework={x.fw}/>
                <div style={{ fontFamily: M.fontSerif, fontSize: 28, fontWeight: 400, color: M.plum, marginTop: 10, letterSpacing: -0.3 }}>
                  {x.pct}<span style={{ fontSize: 14, color: M.plum40 }}>%</span>
                </div>
                <div style={{ fontSize: 11, color: M.plum40 }}>örüntü uyumu</div>
              </div>
            );
          })}
        </div>
      </div>

      <TabBar active={activeTab} onChange={onTabChange}/>
    </DreamBackground>
  );
}
function SectionHead({ label }) {
  return (
    <div style={{
      fontSize: 11, color: M.plum40, letterSpacing: 1,
      textTransform: 'uppercase', marginBottom: 10, paddingLeft: 4,
    }}>{label}</div>
  );
}

// ─────────────────────────────────────────────────────────────
// 10 — SYMBOL LIBRARY DETAIL (sheet)
// ─────────────────────────────────────────────────────────────
function Screen10Symbol({ onClose }) {
  const [tab, setTab] = React.useState('jung');
  const content = {
    jung: {
      title: 'Kolektif bilinçdışı',
      body: 'Jung için su, bilinçdışının kendisidir — derin, formsuz, yaratıcı. Rüyada evin içine dolması, bireyleşme sürecinin aniden bütünü kuşatması olabilir. Akışa direnmemek, dönüşümün ilk eşiğidir.',
      color: M.teal,
    },
    freud: {
      title: 'Bastırılmış arzu',
      body: 'Freud su sembolünü doğum, bastırılmış libidinal enerji ve anne figürü ile ilişkilendirir. Evin su ile dolması, erken dönem bağlanmanın bugüne sızan izidir.',
      color: M.violet,
    },
    gestalt: {
      title: 'Bir parça olarak su',
      body: 'Gestalt\'ta her sembol rüyayı görenin bir parçasıdır. "Ben bir suyum ve evi dolduruyorum" demek — hangi duyguyu taşıdığını fark ettirir.',
      color: M.sand,
    },
  }[tab];

  return (
    <div style={{
      position: 'absolute', left: 0, right: 0, bottom: 0, top: 80,
      background: M.parchment,
      borderRadius: '24px 24px 0 0',
      overflow: 'hidden',
      boxShadow: '0 -12px 40px rgba(43,36,56,0.18)',
    }}>
      {/* sheet grabber */}
      <div style={{ display: 'flex', justifyContent: 'center', padding: '8px 0 6px' }}>
        <div style={{ width: 36, height: 5, borderRadius: 99, background: M.plum20 }}/>
      </div>

      <div style={{ padding: '6px 24px 16px', display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
        <div style={{ fontSize: 11, color: M.plum40, letterSpacing: 0.8, textTransform: 'uppercase' }}>Sembol</div>
        <button onClick={onClose} style={{
          border: 0, background: M.plum04, color: M.plum60,
          width: 28, height: 28, borderRadius: 99, cursor: 'pointer',
          fontSize: 14, lineHeight: 1,
        }}>✕</button>
      </div>

      <div style={{ padding: '0 24px' }}>
        <div style={{
          fontFamily: M.fontSerif, fontSize: 48, fontWeight: 400,
          color: M.plum, letterSpacing: -0.8, lineHeight: 1,
        }}>su</div>
        <div style={{ fontSize: 14, color: M.plum60, marginTop: 8, fontStyle: 'italic', fontFamily: M.fontSerif }}>
          akışkan, kuşatan, hem anne hem bilinçdışı
        </div>

        {/* tabs */}
        <div style={{
          display: 'flex', marginTop: 22, marginBottom: 18,
          background: M.plum04, borderRadius: 99, padding: 4,
        }}>
          {['freud', 'jung', 'gestalt'].map(id => {
            const isActive = tab === id;
            return (
              <button key={id} onClick={() => setTab(id)} style={{
                flex: 1, border: 0, padding: '9px 8px', borderRadius: 99,
                background: isActive ? '#fff' : 'transparent',
                color: isActive ? M.plum : M.plum60,
                fontSize: 13, fontWeight: 500, fontFamily: M.fontSans,
                cursor: 'pointer', letterSpacing: 0.1,
                boxShadow: isActive ? '0 1px 3px rgba(43,36,56,0.08)' : 'none',
              }}>{Frameworks[id].label}</button>
            );
          })}
        </div>

        <div style={{
          padding: '16px 18px',
          background: `${content.color}14`,
          border: `1px solid ${content.color}33`,
          borderRadius: 16, marginBottom: 16,
        }}>
          <div style={{ fontSize: 11, letterSpacing: 0.8, textTransform: 'uppercase', color: content.color, marginBottom: 6 }}>
            {content.title}
          </div>
          <div style={{ fontSize: 15, lineHeight: 1.55, color: M.plum }}>{content.body}</div>
        </div>

        <div style={{ fontSize: 11, color: M.plum40, letterSpacing: 0.8, textTransform: 'uppercase', marginBottom: 10 }}>
          Senin rüyalarında (4 kez)
        </div>
        <div style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
          {[
            '3 Mar — "Su dolu bir evden çıkıyorum…"',
            '19 Şub — "Denizi avuçladım ama tutamadım."',
            '7 Şub — "Musluk akmıyor; çöl oldum."',
          ].map((t, i) => (
            <div key={i} style={{
              padding: '12px 14px', background: 'rgba(255,255,255,0.7)',
              border: `1px solid ${M.plum08}`, borderRadius: 12,
              fontFamily: M.fontSerif, fontSize: 14, color: M.plum60,
              fontStyle: 'italic',
            }}>{t}</div>
          ))}
        </div>
      </div>
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// 11 — PROFILE & SETTINGS
// ─────────────────────────────────────────────────────────────
function Screen11Settings({ activeTab, onTabChange, school, onSchoolChange }) {
  return (
    <DreamBackground timeOfDay="morning">
      <MiroraStatusBar/>
      <div style={{ padding: '58px 20px 14px', display: 'flex', alignItems: 'center', gap: 14 }}>
        <div style={{
          width: 64, height: 64, borderRadius: 99,
          background: `linear-gradient(135deg, ${M.violet}, ${M.teal})`,
          display: 'flex', alignItems: 'center', justifyContent: 'center',
          fontFamily: M.fontSerif, fontSize: 28, color: '#fff',
        }}>E</div>
        <div>
          <div style={{ fontFamily: M.fontSerif, fontSize: 22, color: M.plum, letterSpacing: -0.2 }}>Elif Yıldız</div>
          <div style={{ fontSize: 13, color: M.plum60 }}>47 rüya · Free üye</div>
        </div>
      </div>

      <SettingsGroup label="Yorum tercihleri">
        <div style={{
          padding: '12px 16px',
          display: 'flex', alignItems: 'center', justifyContent: 'space-between',
          borderBottom: `1px solid ${M.plum04}`,
        }}>
          <div>
            <div style={{ fontSize: 15, color: M.plum, fontWeight: 500 }}>Birincil okul</div>
            <div style={{ fontSize: 12, color: M.plum60, marginTop: 2 }}>Varsayılan yorumlayıcı</div>
          </div>
          <div style={{ display: 'flex', gap: 6 }}>
            {['freud', 'jung', 'gestalt'].map(id => (
              <button key={id} onClick={() => onSchoolChange(id)} style={{
                border: `1px solid ${school === id ? Frameworks[id].color : M.plum08}`,
                background: school === id ? Frameworks[id].tint : '#fff',
                color: school === id ? Frameworks[id].color : M.plum60,
                padding: '6px 10px', borderRadius: 99,
                fontSize: 12, fontWeight: 500, fontFamily: M.fontSans,
                cursor: 'pointer',
              }}>{Frameworks[id].name}</button>
            ))}
          </div>
        </div>
        <SettingsRow label="Çoklu okul göster" hint="Her rüyayı 3 okulla" toggle defaultOn/>
        <SettingsRow label="Sembol dili" detail="Türkçe" last/>
      </SettingsGroup>

      <SettingsGroup label="Hatırlatıcı">
        <SettingsRow label="Sabah hatırlatması" detail="07:15"/>
        <SettingsRow label="Haftalık içgörü özeti" toggle defaultOn last/>
      </SettingsGroup>

      <SettingsGroup label="Gizlilik">
        <SettingsRow label="Yerel şifreleme" hint="Cihazda end-to-end" toggle defaultOn/>
        <SettingsRow label="Biometric kilit" hint="Face ID" toggle/>
        <SettingsRow label="Verilerimi indir" detail=".json"/>
        <SettingsRow label="Verilerimi sil" danger last/>
      </SettingsGroup>

      <div style={{ padding: '10px 36px 160px', fontSize: 11, color: M.plum40, letterSpacing: 0.2, lineHeight: 1.5 }}>
        Mirora · 1.0.2 (48) · KVKK uyumlu. Verilerin yalnızca cihazında ve şifreli saklanır.
      </div>

      <TabBar active={activeTab} onChange={onTabChange}/>
    </DreamBackground>
  );
}
function SettingsGroup({ label, children }) {
  return (
    <div style={{ marginTop: 22 }}>
      <div style={{
        fontSize: 11, color: M.plum40, letterSpacing: 0.8, textTransform: 'uppercase',
        padding: '0 36px 8px',
      }}>{label}</div>
      <div style={{
        margin: '0 20px', background: 'rgba(255,255,255,0.72)',
        border: `1px solid ${M.plum08}`, borderRadius: 16, overflow: 'hidden',
      }}>{children}</div>
    </div>
  );
}
function SettingsRow({ label, hint, detail, toggle, defaultOn, danger, last }) {
  const [on, setOn] = React.useState(!!defaultOn);
  return (
    <div style={{
      padding: '12px 16px',
      display: 'flex', alignItems: 'center', justifyContent: 'space-between',
      borderBottom: last ? 'none' : `1px solid ${M.plum04}`,
      cursor: 'pointer',
    }} onClick={toggle ? () => setOn(!on) : undefined}>
      <div>
        <div style={{ fontSize: 15, color: danger ? '#B44' : M.plum, fontWeight: 500 }}>{label}</div>
        {hint && <div style={{ fontSize: 12, color: M.plum60, marginTop: 2 }}>{hint}</div>}
      </div>
      {toggle ? (
        <div style={{
          width: 46, height: 28, borderRadius: 99,
          background: on ? M.violet : M.plum20,
          position: 'relative', transition: 'background .2s',
        }}>
          <div style={{
            position: 'absolute', top: 2, left: on ? 20 : 2,
            width: 24, height: 24, borderRadius: 99, background: '#fff',
            boxShadow: '0 1px 3px rgba(0,0,0,0.2)', transition: 'left .2s',
          }}/>
        </div>
      ) : (
        <div style={{ display: 'flex', alignItems: 'center', gap: 6 }}>
          {detail && <div style={{ fontSize: 14, color: M.plum60 }}>{detail}</div>}
          <svg width="7" height="12" viewBox="0 0 7 12"><path d="M1 1l5 5-5 5" stroke={M.plum20} strokeWidth="1.6" fill="none" strokeLinecap="round"/></svg>
        </div>
      )}
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// 12 — PREMIUM PAYWALL
// ─────────────────────────────────────────────────────────────
function Screen12Premium({ onClose }) {
  const [plan, setPlan] = React.useState('yearly');
  return (
    <DreamBackground timeOfDay="evening">
      <MiroraStatusBar/>
      <div style={{ position: 'absolute', top: 50, right: 16 }}>
        <button onClick={onClose} style={{
          border: 0, background: 'rgba(255,255,255,0.6)',
          width: 32, height: 32, borderRadius: 99,
          cursor: 'pointer', fontSize: 14, color: M.plum60,
        }}>✕</button>
      </div>
      <div style={{ position: 'absolute', top: 30, right: -60, pointerEvents: 'none' }}>
        <BreathingOrb size={220} color={M.violet} slow/>
      </div>

      <div style={{ padding: '80px 28px 0' }}>
        <div style={{ fontSize: 12, color: M.violet, letterSpacing: 0.8, textTransform: 'uppercase', marginBottom: 10 }}>
          Mirora <strong style={{ fontWeight: 600 }}>Derin</strong>
        </div>
        <div style={{
          fontFamily: M.fontSerif, fontSize: 34, fontWeight: 400,
          color: M.plum, letterSpacing: -0.5, lineHeight: 1.1, marginBottom: 10,
          textWrap: 'balance',
        }}>Daha derin aynalar, sınırsız okumalar.</div>
        <div style={{ fontSize: 14, color: M.plum60, lineHeight: 1.5, marginBottom: 20 }}>
          Üç okulu da aynı anda, sınırsız rüya ile kullan.
        </div>

        {/* comparison */}
        <div style={{
          background: 'rgba(255,255,255,0.7)',
          border: `1px solid ${M.plum08}`,
          borderRadius: 18, padding: '14px 16px', marginBottom: 18,
        }}>
          <div style={{ display: 'flex', alignItems: 'center', fontSize: 11, color: M.plum40, letterSpacing: 0.6, textTransform: 'uppercase', paddingBottom: 10, borderBottom: `1px solid ${M.plum04}` }}>
            <div style={{ flex: 1 }}>Özellik</div>
            <div style={{ width: 50, textAlign: 'center' }}>Free</div>
            <div style={{ width: 50, textAlign: 'center', color: M.violet }}>Derin</div>
          </div>
          {[
            ['Aylık rüya sayısı', '5', '∞'],
            ['Okul seçimi', 'tek', 'üç'],
            ['Örüntü analizi', '—', '✓'],
            ['Sembol geçmişi', '30 gün', 'sınırsız'],
            ['Ses kaydı', '—', '✓'],
          ].map((r, i, arr) => (
            <div key={r[0]} style={{
              display: 'flex', alignItems: 'center',
              padding: '10px 0',
              borderBottom: i < arr.length - 1 ? `1px solid ${M.plum04}` : 'none',
              fontSize: 14, color: M.plum,
            }}>
              <div style={{ flex: 1 }}>{r[0]}</div>
              <div style={{ width: 50, textAlign: 'center', color: M.plum40 }}>{r[1]}</div>
              <div style={{ width: 50, textAlign: 'center', color: M.violet, fontWeight: 600 }}>{r[2]}</div>
            </div>
          ))}
        </div>

        {/* plans */}
        <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
          {[
            { id: 'yearly',  t: 'Yıllık',  p: '₺649', s: '≈ ₺54 / ay', badge: '%40 indirim' },
            { id: 'monthly', t: 'Aylık',   p: '₺89',  s: 'her ay'    },
          ].map(opt => {
            const isActive = plan === opt.id;
            return (
              <div key={opt.id} onClick={() => setPlan(opt.id)} style={{
                border: `1.5px solid ${isActive ? M.violet : M.plum08}`,
                background: isActive ? 'rgba(107,91,149,0.08)' : 'rgba(255,255,255,0.5)',
                borderRadius: 16, padding: '14px 16px',
                cursor: 'pointer',
                display: 'flex', alignItems: 'center', gap: 12, position: 'relative',
              }}>
                <div style={{
                  width: 20, height: 20, borderRadius: 99,
                  border: `1.5px solid ${isActive ? M.violet : M.plum20}`,
                  background: isActive ? M.violet : 'transparent',
                  display: 'flex', alignItems: 'center', justifyContent: 'center',
                  flexShrink: 0,
                }}>
                  {isActive && <div style={{ width: 8, height: 8, borderRadius: 99, background: '#fff' }}/>}
                </div>
                <div style={{ flex: 1 }}>
                  <div style={{ fontSize: 15, color: M.plum, fontWeight: 600 }}>{opt.t}</div>
                  <div style={{ fontSize: 12, color: M.plum60 }}>{opt.s}</div>
                </div>
                <div style={{ fontFamily: M.fontSerif, fontSize: 20, color: M.plum, letterSpacing: -0.2 }}>{opt.p}</div>
                {opt.badge && (
                  <div style={{
                    position: 'absolute', top: -8, right: 12,
                    padding: '2px 8px', borderRadius: 99,
                    background: M.sand, color: M.plum,
                    fontSize: 10, fontWeight: 600, letterSpacing: 0.3, textTransform: 'uppercase',
                  }}>{opt.badge}</div>
                )}
              </div>
            );
          })}
        </div>

        <div style={{ marginTop: 18 }}>
          <PrimaryButton>7 gün ücretsiz dene</PrimaryButton>
        </div>
        <div style={{ textAlign: 'center', marginTop: 12, fontSize: 11, color: M.plum40 }}>
          İstediğin zaman iptal edebilirsin. Yenilemeden 24 saat önce.
        </div>
      </div>
    </DreamBackground>
  );
}

Object.assign(window, {
  Screen07Interpretation, Screen08Journal, Screen09Insights,
  Screen10Symbol, Screen11Settings, Screen12Premium,
});
