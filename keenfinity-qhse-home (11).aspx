<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>QM | HSE | OSU | PSO - KEENFINITY</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
*, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }

:root {
  --navy-deep: #070F1B;
  --navy-dark: #0B1A2E;
  --navy-mid: #0F2440;
  --navy-light: #163A5F;
  --cyan-accent: #00A3E0;
  --cyan-glow: rgba(0, 163, 224, 0.15);
  --cyan-subtle: rgba(0, 163, 224, 0.08);
  --white-full: #FFFFFF;
  --white-90: rgba(255,255,255,0.9);
  --white-70: rgba(255,255,255,0.7);
  --white-55: rgba(255,255,255,0.55);
  --white-40: rgba(255,255,255,0.4);
  --white-20: rgba(255,255,255,0.2);
  --white-08: rgba(255,255,255,0.08);
  --white-04: rgba(255,255,255,0.04);
  --glass-border: rgba(255,255,255,0.07);
  --card-bg: rgba(255,255,255,0.035);
  --font: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
}

body {
  font-family: var(--font);
  background: var(--navy-deep);
  color: var(--white-70);
  line-height: 1.6;
  -webkit-font-smoothing: antialiased;
}

.page-wrapper {
  max-width: 1200px;
  margin: 0 auto;
}

/* ── NAV ── */
.topnav {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 18px 48px;
  border-bottom: 1px solid var(--glass-border);
  background: rgba(7,15,27,0.6);
  backdrop-filter: blur(12px);
  position: sticky;
  top: 0;
  z-index: 100;
}
.topnav-left {
  display: flex;
  align-items: center;
  gap: 28px;
}
.brand-name {
  font-size: 14px;
  font-weight: 700;
  color: var(--white-90);
  letter-spacing: 0.06em;
}
.nav-links {
  display: flex;
  gap: 24px;
}
.nav-links a {
  font-size: 13px;
  color: var(--white-40);
  text-decoration: none;
  transition: color 0.2s;
}
.nav-links a:hover { color: var(--cyan-accent); }
.nav-links a.active { color: var(--cyan-accent); }

/* ── HERO ── */
.hero {
  text-align: center;
  padding: 80px 48px 60px;
  position: relative;
}
.hero::before {
  content: '';
  position: absolute;
  top: 0; left: 50%;
  transform: translateX(-50%);
  width: 600px; height: 600px;
  background: radial-gradient(circle, rgba(0,163,224,0.06) 0%, transparent 70%);
  pointer-events: none;
}
.hero-label {
  display: inline-block;
  font-size: 11px;
  letter-spacing: 0.14em;
  text-transform: uppercase;
  color: var(--cyan-accent);
  background: var(--cyan-glow);
  padding: 6px 18px;
  border-radius: 100px;
  margin-bottom: 28px;
  font-weight: 600;
}
.hero h1 {
  font-size: 36px;
  font-weight: 700;
  color: var(--white-full);
  line-height: 1.25;
  margin-bottom: 20px;
  max-width: 720px;
  margin-left: auto;
  margin-right: auto;
}
.hero p {
  font-size: 16px;
  color: var(--white-55);
  max-width: 600px;
  margin: 0 auto;
  line-height: 1.7;
}

/* ── QUOTE ── */
.quote-section {
  padding: 0 48px 60px;
}
.quote-inner {
  max-width: 680px;
  margin: 0 auto;
  padding: 28px 36px;
  border-left: 3px solid var(--cyan-accent);
  background: var(--cyan-subtle);
  border-radius: 0 10px 10px 0;
}
.quote-inner p {
  font-size: 16px;
  font-style: italic;
  color: var(--cyan-accent);
  line-height: 1.6;
}

/* ── SECTION HEADINGS ── */
.section-label {
  font-size: 11px;
  letter-spacing: 0.14em;
  text-transform: uppercase;
  color: var(--white-40);
  text-align: center;
  margin-bottom: 12px;
}
.section-title {
  font-size: 24px;
  font-weight: 700;
  color: var(--white-full);
  text-align: center;
  margin-bottom: 40px;
}

/* ── AREA CARDS ── */
.areas-section {
  padding: 20px 48px 70px;
}
.areas-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 18px;
}
.area-card {
  background: var(--card-bg);
  border: 1px solid var(--glass-border);
  border-radius: 14px;
  overflow: hidden;
  transition: border-color 0.3s, transform 0.25s;
  cursor: pointer;
  text-decoration: none;
}
.area-card:hover {
  border-color: rgba(0,163,224,0.35);
  transform: translateY(-3px);
}
.area-card-visual {
  height: 130px;
  background: linear-gradient(145deg, var(--navy-mid) 0%, var(--navy-light) 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  position: relative;
  overflow: hidden;
}
.area-card-visual::after {
  content: '';
  position: absolute;
  width: 120px; height: 120px;
  border-radius: 50%;
  background: var(--cyan-glow);
  top: -30px; right: -30px;
  opacity: 0;
  transition: opacity 0.3s;
}
.area-card:hover .area-card-visual::after { opacity: 1; }
.area-icon {
  width: 48px; height: 48px;
  border-radius: 12px;
  background: var(--cyan-glow);
  display: flex;
  align-items: center;
  justify-content: center;
}
.area-icon svg { width: 24px; height: 24px; }
.area-card-body {
  padding: 20px 22px 24px;
}
.area-card-body h3 {
  font-size: 15px;
  font-weight: 600;
  color: var(--white-90);
  margin-bottom: 8px;
}
.area-card-body p {
  font-size: 13px;
  color: var(--white-40);
  line-height: 1.55;
}

/* ── WHO / MISSION ── */
.about-band {
  background: var(--cyan-subtle);
  padding: 64px 48px;
  border-top: 1px solid rgba(0,163,224,0.1);
  border-bottom: 1px solid rgba(0,163,224,0.1);
}
.about-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 56px;
  max-width: 800px;
  margin: 0 auto;
}
.about-block h2 {
  font-size: 18px;
  font-weight: 600;
  color: var(--cyan-accent);
  margin-bottom: 14px;
}
.about-block p {
  font-size: 14px;
  color: var(--white-55);
  line-height: 1.75;
}

/* ── FEATURED / DRONE ── */
.featured-section {
  padding: 70px 48px 50px;
}
.featured-card {
  background: var(--card-bg);
  border: 1px solid var(--glass-border);
  border-radius: 14px;
  padding: 32px 36px;
  display: flex;
  gap: 32px;
  align-items: flex-start;
  max-width: 800px;
  margin: 0 auto;
  transition: border-color 0.3s;
}
.featured-card:hover { border-color: rgba(0,163,224,0.25); }
.featured-icon-wrap {
  flex-shrink: 0;
  width: 60px; height: 60px;
  border-radius: 14px;
  background: var(--cyan-glow);
  display: flex;
  align-items: center;
  justify-content: center;
}
.featured-icon-wrap svg { width: 28px; height: 28px; }
.featured-content h3 {
  font-size: 18px;
  font-weight: 600;
  color: var(--white-90);
  margin-bottom: 8px;
}
.featured-content > p {
  font-size: 14px;
  color: var(--white-55);
  line-height: 1.7;
  margin-bottom: 14px;
}
.featured-speaker {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 18px;
  padding: 12px 16px;
  background: var(--white-04);
  border-radius: 10px;
}
.speaker-avatar {
  width: 40px; height: 40px;
  border-radius: 50%;
  background: var(--navy-light);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 13px;
  font-weight: 600;
  color: var(--cyan-accent);
}
.speaker-info span {
  display: block;
}
.speaker-name {
  font-size: 13px;
  font-weight: 600;
  color: var(--white-90);
}
.speaker-role {
  font-size: 11px;
  color: var(--white-40);
}
.tag-row {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}
.tag {
  font-size: 11px;
  font-weight: 600;
  padding: 5px 14px;
  border-radius: 100px;
  letter-spacing: 0.02em;
}
.tag--cyan {
  background: var(--cyan-glow);
  color: var(--cyan-accent);
}
.tag--muted {
  background: var(--white-08);
  color: var(--white-40);
}
.topics-list {
  margin-top: 16px;
  display: flex;
  gap: 10px;
  flex-wrap: wrap;
}
.topic-item {
  font-size: 12px;
  color: var(--white-55);
  padding: 6px 14px;
  border: 1px solid var(--glass-border);
  border-radius: 8px;
}

/* ── LEADERSHIP ── */
.leadership-section {
  padding: 20px 48px 80px;
}
.leader-card {
  background: var(--card-bg);
  border: 1px solid var(--glass-border);
  border-radius: 14px;
  padding: 28px 32px;
  display: flex;
  align-items: center;
  gap: 24px;
  max-width: 560px;
  margin: 0 auto;
  transition: border-color 0.3s;
}
.leader-card:hover { border-color: rgba(0,163,224,0.25); }
.leader-avatar {
  width: 68px; height: 68px;
  border-radius: 50%;
  background: var(--cyan-glow);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20px;
  font-weight: 700;
  color: var(--cyan-accent);
  flex-shrink: 0;
  border: 2px solid rgba(0,163,224,0.2);
}
.leader-info h3 {
  font-size: 16px;
  font-weight: 600;
  color: var(--white-90);
  margin-bottom: 3px;
}
.leader-role {
  font-size: 13px;
  color: var(--white-40);
  margin-bottom: 12px;
}
.leader-contact {
  display: flex;
  flex-direction: column;
  gap: 4px;
}
.leader-contact a,
.leader-contact span {
  font-size: 13px;
  display: flex;
  align-items: center;
  gap: 8px;
}
.leader-contact a {
  color: var(--cyan-accent);
  text-decoration: none;
  transition: opacity 0.2s;
}
.leader-contact a:hover { opacity: 0.8; }
.leader-contact span { color: var(--white-40); }
.contact-icon {
  width: 16px; height: 16px;
  opacity: 0.6;
}

/* ── FOOTER ── */
.site-footer {
  border-top: 1px solid var(--glass-border);
  padding: 28px 48px;
  text-align: center;
}
.site-footer p {
  font-size: 12px;
  color: var(--white-20);
}

/* ── RESPONSIVE ── */
@media (max-width: 900px) {
  .areas-grid { grid-template-columns: repeat(2, 1fr); }
  .hero h1 { font-size: 28px; }
  .topnav, .hero, .quote-section, .areas-section,
  .featured-section, .leadership-section, .site-footer {
    padding-left: 24px;
    padding-right: 24px;
  }
  .about-band { padding: 48px 24px; }
}
@media (max-width: 600px) {
  .areas-grid { grid-template-columns: 1fr; }
  .about-grid { grid-template-columns: 1fr; gap: 32px; }
  .featured-card { flex-direction: column; }
  .leader-card { flex-direction: column; text-align: center; }
  .leader-contact { align-items: center; }
  .nav-links { display: none; }
  .hero h1 { font-size: 24px; }
}
</style>
</head>
<body>

<div class="page-wrapper">

  <!-- NAV -->
  <nav class="topnav">
    <div class="topnav-left">
      <span class="brand-name">KEENFINITY</span>
      <div class="nav-links">
        <a href="#" class="active">QM | HSE | OSU | PSO</a>
        <a href="#">ICNet - Home</a>
      </div>
    </div>
  </nav>

  <!-- HERO -->
  <section class="hero">
    <span class="hero-label">Integrated Management</span>
    <h1>Quality | Health, Safety &amp; Environment | Sustainability | Security</h1>
    <p>We bring together Quality, Health, Safety &amp; Environment, Sustainability, and Corporate Security as pillars of our daily work. This integrated approach ensures our products meet the highest standards, our people and workplaces remain safe, our actions contribute to a sustainable future, and our company stays protected.</p>
  </section>

  <!-- QUOTE -->
  <div class="quote-section">
    <div class="quote-inner">
      <p>"Excellence, safety, responsibility, and protection are at the heart of everything we do."</p>
    </div>
  </div>

  <!-- OUR AREAS -->
  <section class="areas-section">
    <p class="section-label">Our areas</p>
    <h2 class="section-title">What we do</h2>

    <div class="areas-grid">
      <!-- QM -->
      <div class="area-card">
        <div class="area-card-visual">
          <div class="area-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="#00A3E0" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
              <circle cx="12" cy="12" r="8"/>
              <path d="M8 12l3 3 5-5"/>
            </svg>
          </div>
        </div>
        <div class="area-card-body">
          <h3>Quality Management (QM)</h3>
          <p>Standards, audits, and continuous improvement ensuring all processes and products meet the highest quality benchmarks.</p>
        </div>
      </div>

      <!-- HSE -->
      <div class="area-card">
        <div class="area-card-visual">
          <div class="area-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="#00A3E0" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
              <path d="M12 3v5M8 8h8v9a2 2 0 01-2 2h-4a2 2 0 01-2-2V8z"/>
              <path d="M10 13h4"/>
            </svg>
          </div>
        </div>
        <div class="area-card-body">
          <h3>Health &amp; Safety (HSE)</h3>
          <p>Keeping our people safe and our workplaces compliant with health, safety, and environmental regulations.</p>
        </div>
      </div>

      <!-- OSU -->
      <div class="area-card">
        <div class="area-card-visual">
          <div class="area-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="#00A3E0" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
              <path d="M12 3v7l4 2"/>
              <circle cx="12" cy="12" r="9"/>
              <path d="M7 20c-2-2-3-4-3-6" stroke-dasharray="2 2"/>
              <path d="M17 20c2-2 3-4 3-6" stroke-dasharray="2 2"/>
            </svg>
          </div>
        </div>
        <div class="area-card-body">
          <h3>Sustainability (OSU)</h3>
          <p>Driving environmental responsibility and ensuring our actions contribute to a sustainable and resilient future.</p>
        </div>
      </div>

      <!-- PSO -->
      <div class="area-card">
        <div class="area-card-visual">
          <div class="area-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="#00A3E0" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
              <rect x="7" y="11" width="10" height="9" rx="2"/>
              <path d="M10 11V8a2 2 0 114 0v3"/>
              <circle cx="12" cy="15.5" r="1.5" fill="#00A3E0" stroke="none"/>
            </svg>
          </div>
        </div>
        <div class="area-card-body">
          <h3>Protection &amp; Security (PSO)</h3>
          <p>Corporate security measures safeguarding our company, assets, information, and people at all times.</p>
        </div>
      </div>
    </div>
  </section>

  <!-- WHO WE ARE / OUR MISSION -->
  <section class="about-band">
    <div class="about-grid">
      <div class="about-block">
        <h2>Who we are</h2>
        <p>We develop and implement integrated management systems that set the standard for excellence at KEENFINITY. By uniting Quality, Health, Safety, Environment, Sustainability, and Corporate Security, we foster trust, accountability, and high performance across all our processes and products.</p>
      </div>
      <div class="about-block">
        <h2>Our mission</h2>
        <p>We benchmark excellence through lean, agile, and digital ways of working, empowering our people, engaging our customers, and driving data-based improvement. With innovation, collaboration, and commitment, we safeguard reliability today while shaping a sustainable and secure future.</p>
      </div>
    </div>
  </section>

  <!-- FEATURED: DRONE INDUSTRY -->
  <section class="featured-section">
    <p class="section-label">Featured</p>
    <h2 class="section-title">Drone industry spotlight</h2>

    <div class="featured-card">
      <div class="featured-icon-wrap">
        <svg viewBox="0 0 28 28" fill="none" stroke="#00A3E0" stroke-width="1.3" stroke-linecap="round" stroke-linejoin="round">
          <circle cx="14" cy="14" r="3"/>
          <path d="M14 7v-3M14 24v-3M7 14H4M24 14h-3"/>
          <path d="M5 5l3 3M20 5l-3 3M5 23l3-3M20 23l-3-3"/>
          <circle cx="5" cy="5" r="2" fill="none"/>
          <circle cx="23" cy="5" r="2" fill="none"/>
          <circle cx="5" cy="23" r="2" fill="none"/>
          <circle cx="23" cy="23" r="2" fill="none"/>
        </svg>
      </div>
      <div class="featured-content">
        <h3>Drone industry</h3>
        <p>Exploring the latest developments in commercial drone technology, from agricultural applications to advanced optics and propulsion systems.</p>

        <div class="featured-speaker">
          <div class="speaker-avatar">DW</div>
          <div class="speaker-info">
            <span class="speaker-name">Dane Walls</span>
            <span class="speaker-role">Guest speaker — Drone technology &amp; regulatory compliance</span>
          </div>
        </div>

        <div class="tag-row">
          <span class="tag tag--cyan">UAV Expo</span>
          <span class="tag tag--muted">Coming soon</span>
        </div>

        <div class="topics-list">
          <span class="topic-item">Commercial drones in agriculture</span>
          <span class="topic-item">Advanced optics technologies</span>
          <span class="topic-item">Latest prop tech advancements</span>
        </div>
      </div>
    </div>
  </section>

  <!-- LEADERSHIP -->
  <section class="leadership-section">
    <p class="section-label">Our leadership</p>
    <h2 class="section-title">Contact</h2>

    <div class="leader-card">
      <div class="leader-avatar">RJ</div>
      <div class="leader-info">
        <h3>Ronny Jakubasch</h3>
        <p class="leader-role">BT/QM-ST</p>
        <div class="leader-contact">
          <a href="mailto:Ronny.Jakubasch@keenfinity-group.com">
            <svg class="contact-icon" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.2"><rect x="1" y="3" width="14" height="10" rx="2"/><path d="M1 3l7 5 7-5"/></svg>
            Ronny.Jakubasch@keenfinity-group.com
          </a>
          <span>
            <svg class="contact-icon" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.2"><path d="M3 2h3l1.5 3.5L6 7s1 2.5 3 3l1.5-1.5L14 10v3a1 1 0 01-1 1C7 14 2 9 2 3a1 1 0 011-1z"/></svg>
            +49 (173) 169 3704
          </span>
        </div>
      </div>
    </div>
  </section>

  <!-- FOOTER -->
  <footer class="site-footer">
    <p>&copy; KEENFINITY — QM | HSE | OSU | PSO</p>
  </footer>

</div>

</body>
</html>
