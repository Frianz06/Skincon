<template>
  <div class="landing" ref="landingRef">
    <!-- ═══════════════════ NAVBAR ═══════════════════ -->
    <nav
      class="nav"
      :class="{ 'nav--scrolled': scrolled }"
    >
      <div class="nav__inner">
        <router-link to="/welcome" class="nav__brand">
          <div class="nav__logo">
            <svg class="nav__logo-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
            </svg>
          </div>
          <span class="nav__brand-text">DermaApp</span>
        </router-link>

        <div class="nav__links" :class="{ 'nav__links--open': mobileOpen }">
          <a href="#features" @click.prevent="scrollTo('features')" class="nav__link">Features</a>
          <a href="#how-it-works" @click.prevent="scrollTo('how-it-works')" class="nav__link">How It Works</a>
          <a href="#for-you" @click.prevent="scrollTo('for-you')" class="nav__link">For Clinics</a>
          <router-link to="/marketplace" class="nav__link">Marketplace</router-link>
          <div class="nav__links-cta">
            <router-link to="/login" class="nav__btn nav__btn--ghost">Log In</router-link>
            <router-link to="/register" class="nav__btn nav__btn--primary">Get Started</router-link>
          </div>
        </div>

        <div class="nav__actions">
          <router-link to="/login" class="nav__btn nav__btn--ghost nav__btn--desktop">Log In</router-link>
          <router-link to="/register" class="nav__btn nav__btn--primary nav__btn--desktop">Get Started</router-link>
          <button class="nav__hamburger" @click="mobileOpen = !mobileOpen" aria-label="Toggle menu">
            <svg v-if="!mobileOpen" class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
            </svg>
            <svg v-else class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
        </div>
      </div>
    </nav>

    <!-- ═══════════════════ HERO ═══════════════════ -->
    <section class="hero">
      <div class="hero__bg">
        <div class="hero__blob hero__blob--1"></div>
        <div class="hero__blob hero__blob--2"></div>
        <div class="hero__blob hero__blob--3"></div>
        <div class="hero__grid-pattern"></div>
      </div>

      <div class="hero__content fade-in" style="animation-delay: 0.1s">
        <div class="hero__badge">
          <span class="hero__badge-dot"></span>
          Trusted by 200+ Dermatology Clinics
        </div>
        <h1 class="hero__title">
          Expert Skin Care,<br />
          <span class="hero__title-accent">Reimagined</span> for the<br />
          Digital Age
        </h1>
        <p class="hero__subtitle">
          Connect with board-certified dermatologists, manage your clinic seamlessly,
          and discover curated skincare — all from one powerful platform.
        </p>
        <div class="hero__ctas">
          <router-link to="/register" class="hero__btn hero__btn--primary">
            Get Started Free
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7l5 5m0 0l-5 5m5-5H6" /></svg>
          </router-link>
          <a href="#how-it-works" @click.prevent="scrollTo('how-it-works')" class="hero__btn hero__btn--outline">
            See How It Works
          </a>
        </div>
        <div class="hero__proof">
          <div class="hero__avatars">
            <div class="hero__avatar" style="background: #93c5fd;">P</div>
            <div class="hero__avatar" style="background: #c4b5fd;">D</div>
            <div class="hero__avatar" style="background: #fcd34d;">M</div>
            <div class="hero__avatar" style="background: #6ee7b7;">S</div>
          </div>
          <p class="hero__proof-text">
            <strong>4,800+</strong> patients treated this month
          </p>
        </div>
      </div>

      <div class="hero__visual fade-in" style="animation-delay: 0.3s">
        <div class="hero__card hero__card--main">
          <div class="hero__card-header">
            <div class="hero__card-avatar">
              <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" /></svg>
            </div>
            <div>
              <p class="hero__card-name">Dr. Sarah Chen</p>
              <p class="hero__card-role">Board-Certified Dermatologist</p>
            </div>
          </div>
          <div class="hero__card-body">
            <div class="hero__card-status">
              <span class="hero__card-status-dot"></span>
              Available for consultation
            </div>
            <div class="hero__card-rating">
              <div class="hero__stars">
                <svg v-for="i in 5" :key="i" class="w-4 h-4 text-amber-400" fill="currentColor" viewBox="0 0 20 20"><path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" /></svg>
              </div>
              <span class="text-sm text-slate-500">4.9 (312 reviews)</span>
            </div>
          </div>
        </div>

        <div class="hero__card hero__card--floating hero__card--notif">
          <svg class="w-5 h-5 text-emerald-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>
          <span>Consultation confirmed</span>
        </div>

        <div class="hero__card hero__card--floating hero__card--symptom">
          <svg class="w-5 h-5 text-violet-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" /></svg>
          <span>Appointment booked</span>
        </div>
      </div>
    </section>

    <!-- ═══════════════════ TRUST BAR ═══════════════════ -->
    <section class="trust fade-in" style="animation-delay: 0.5s">
      <div class="trust__inner">
        <div class="trust__item">
          <svg class="trust__icon" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" /></svg>
          <span>HIPAA Compliant</span>
        </div>
        <div class="trust__divider"></div>
        <div class="trust__item">
          <svg class="trust__icon" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" /></svg>
          <span>256-bit Encryption</span>
        </div>
        <div class="trust__divider"></div>
        <div class="trust__item">
          <svg class="trust__icon" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z" /></svg>
          <span>Board-Certified Doctors</span>
        </div>
        <div class="trust__divider"></div>
        <div class="trust__item">
          <svg class="trust__icon" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>
          <span>24/7 Availability</span>
        </div>
      </div>
    </section>

    <!-- ═══════════════════ FEATURES ═══════════════════ -->
    <section id="features" class="features">
      <div class="section-container">
        <div class="section-header">
          <span class="section-tag">Platform Features</span>
          <h2 class="section-title">Everything Your Skin<br />Health Journey Needs</h2>
          <p class="section-desc">From consultations to curated skincare, DermaApp brings the full dermatology experience online.</p>
        </div>

        <div class="features__grid">
          <div class="feature-card" v-for="(f, i) in features" :key="i">
            <div class="feature-card__icon" :style="{ background: f.bg }">
              <div v-html="f.icon"></div>
            </div>
            <h3 class="feature-card__title">{{ f.title }}</h3>
            <p class="feature-card__desc">{{ f.desc }}</p>
            <a href="#" class="feature-card__link">
              Learn more
              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" /></svg>
            </a>
          </div>
        </div>
      </div>
    </section>

    <!-- ═══════════════════ HOW IT WORKS ═══════════════════ -->
    <section id="how-it-works" class="how-it-works">
      <div class="section-container">
        <div class="section-header">
          <span class="section-tag">Simple Process</span>
          <h2 class="section-title">Skin Care in<br />Three Easy Steps</h2>
          <p class="section-desc">Getting expert dermatology advice has never been simpler.</p>
        </div>

        <div class="steps">
          <div class="step" v-for="(s, i) in steps" :key="i">
            <div class="step__number">{{ String(i + 1).padStart(2, '0') }}</div>
            <div class="step__content">
              <div class="step__icon-wrap" :style="{ background: s.bg }">
                <div v-html="s.icon"></div>
              </div>
              <h3 class="step__title">{{ s.title }}</h3>
              <p class="step__desc">{{ s.desc }}</p>
            </div>
            <div v-if="i < steps.length - 1" class="step__connector">
              <svg class="w-6 h-6 text-slate-300" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7l5 5m0 0l-5 5m5-5H6" /></svg>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- ═══════════════════ FOR DIFFERENT USERS ═══════════════════ -->
    <section id="for-you" class="for-you">
      <div class="section-container">
        <div class="section-header">
          <span class="section-tag">Built For Everyone</span>
          <h2 class="section-title">Tailored for Your Role</h2>
          <p class="section-desc">Whether you're seeking care, providing it, or managing a clinic — DermaApp has you covered.</p>
        </div>

        <div class="roles">
          <div
            class="role-card"
            v-for="(r, i) in roles"
            :key="i"
            :class="{ 'role-card--active': activeRole === i }"
            @mouseenter="activeRole = i"
          >
            <div class="role-card__accent" :style="{ background: r.accent }"></div>
            <div class="role-card__icon" :style="{ color: r.accent }">
              <div v-html="r.icon"></div>
            </div>
            <h3 class="role-card__title">{{ r.title }}</h3>
            <p class="role-card__desc">{{ r.desc }}</p>
            <ul class="role-card__list">
              <li v-for="(item, j) in r.items" :key="j">
                <svg class="w-4 h-4 flex-shrink-0" :style="{ color: r.accent }" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" /></svg>
                {{ item }}
              </li>
            </ul>
            <router-link to="/register" class="role-card__btn" :style="{ '--btn-color': r.accent }">
              {{ r.cta }}
              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7l5 5m0 0l-5 5m5-5H6" /></svg>
            </router-link>
          </div>
        </div>
      </div>
    </section>

    <!-- ═══════════════════ STATISTICS ═══════════════════ -->
    <section id="marketplace-preview" class="stats">
      <div class="stats__bg">
        <div class="stats__blob stats__blob--1"></div>
        <div class="stats__blob stats__blob--2"></div>
      </div>
      <div class="section-container stats__inner">
        <div class="section-header">
          <span class="section-tag section-tag--light">Our Impact</span>
          <h2 class="section-title section-title--light">Trusted by Thousands<br />Across the Philippines</h2>
        </div>
        <div class="stats__grid">
          <div class="stat" v-for="(s, i) in stats" :key="i">
            <span class="stat__number">{{ s.value }}</span>
            <span class="stat__label">{{ s.label }}</span>
          </div>
        </div>
      </div>
    </section>

    <!-- ═══════════════════ TESTIMONIALS ═══════════════════ -->
    <section class="testimonials">
      <div class="section-container">
        <div class="section-header">
          <span class="section-tag">What People Say</span>
          <h2 class="section-title">Real Stories from<br />Real Users</h2>
        </div>

        <div class="testimonials__grid">
          <div class="testimonial" v-for="(t, i) in testimonials" :key="i">
            <div class="testimonial__stars">
              <svg v-for="s in 5" :key="s" class="w-4 h-4 text-amber-400" fill="currentColor" viewBox="0 0 20 20"><path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" /></svg>
            </div>
            <blockquote class="testimonial__quote">"{{ t.quote }}"</blockquote>
            <div class="testimonial__author">
              <div class="testimonial__avatar" :style="{ background: t.color }">{{ t.initials }}</div>
              <div>
                <p class="testimonial__name">{{ t.name }}</p>
                <p class="testimonial__role">{{ t.role }}</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- ═══════════════════ FINAL CTA ═══════════════════ -->
    <section class="cta-section">
      <div class="cta-section__inner">
        <div class="cta-section__bg">
          <div class="cta-section__ring cta-section__ring--1"></div>
          <div class="cta-section__ring cta-section__ring--2"></div>
        </div>
        <h2 class="cta-section__title">Ready to Transform<br />Your Skin Health?</h2>
        <p class="cta-section__desc">Join thousands of patients and clinics already on DermaApp. Start your journey today — it's free.</p>
        <div class="cta-section__actions">
          <router-link to="/register" class="hero__btn hero__btn--primary">
            Create Free Account
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7l5 5m0 0l-5 5m5-5H6" /></svg>
          </router-link>
          <router-link to="/login" class="hero__btn hero__btn--outline">
            Sign In
          </router-link>
        </div>
      </div>
    </section>

    <!-- ═══════════════════ DOWNLOAD APP ═══════════════════ -->
    <section class="download-app app-download-section" style="max-width:1200px;margin:0 auto 3rem;padding:0 1.5rem;">
      <div style="background:linear-gradient(135deg,#2563eb,#1d4ed8);border-radius:1rem;padding:2.5rem;display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:1.5rem;">
        <div style="color:white;">
          <h2 style="font-size:1.5rem;font-weight:700;margin-bottom:0.5rem;">Get DermaApp on Your Phone</h2>
          <p style="color:#bfdbfe;max-width:32rem;">Download our mobile app for a better experience. Book consultations, browse products, and manage your appointments anywhere.</p>
        </div>
        <a href="/downloads/dermaapp.apk" style="display:inline-flex;align-items:center;gap:0.5rem;padding:0.75rem 1.5rem;background:white;color:#1e293b;font-weight:600;border-radius:0.75rem;text-decoration:none;font-size:0.95rem;">
          <svg style="width:1.5rem;height:1.5rem;" viewBox="0 0 24 24" fill="currentColor"><path d="M17.523 2.078l-1.89 3.27a8.18 8.18 0 00-7.266 0L6.477 2.078a.498.498 0 00-.862.498l1.86 3.22A8.101 8.101 0 004 12.5h16a8.101 8.101 0 00-3.475-6.704l1.86-3.22a.498.498 0 00-.862-.498zM8.5 10a1 1 0 110-2 1 1 0 010 2zm7 0a1 1 0 110-2 1 1 0 010 2zM4 13.5v6A2.5 2.5 0 006.5 22h11a2.5 2.5 0 002.5-2.5v-6H4z"/></svg>
          Download for Android
        </a>
      </div>
    </section>

    <!-- ═══════════════════ FOOTER ═══════════════════ -->
    <footer class="footer">
      <div class="footer__inner">
        <div class="footer__top">
          <div class="footer__brand">
            <div class="nav__brand" style="text-decoration: none;">
              <div class="nav__logo nav__logo--footer">
                <svg class="nav__logo-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
                </svg>
              </div>
              <span class="nav__brand-text">DermaApp</span>
            </div>
            <p class="footer__tagline">Expert dermatology care, reimagined for the digital age.</p>
          </div>

          <div class="footer__links-group">
            <div class="footer__col">
              <h4 class="footer__col-title">Platform</h4>
              <a href="#features" @click.prevent="scrollTo('features')">Features</a>
              <a href="#how-it-works" @click.prevent="scrollTo('how-it-works')">How It Works</a>
              <a href="#marketplace-preview" @click.prevent="scrollTo('marketplace-preview')">Marketplace</a>
              <router-link to="/careers">Careers</router-link>
            </div>
            <div class="footer__col">
              <h4 class="footer__col-title">For Users</h4>
              <router-link to="/register">Patients</router-link>
              <router-link to="/register">Clinic Owners</router-link>
              <router-link to="/register">Clinic Owners</router-link>
            </div>
            <div class="footer__col">
              <h4 class="footer__col-title">Legal</h4>
              <a href="#">Privacy Policy</a>
              <a href="#">Terms of Service</a>
              <a href="#">Cookie Policy</a>
            </div>
            <div class="footer__col">
              <h4 class="footer__col-title">Contact</h4>
              <a href="mailto:support@dermaapp.com">support@dermaapp.com</a>
              <a href="#">Help Center</a>
            </div>
          </div>
        </div>

        <div class="footer__bottom">
          <p>&copy; 2026 DermaApp. All rights reserved.</p>
          <div class="footer__socials">
            <a href="#" aria-label="Facebook">
              <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 24 24"><path d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z"/></svg>
            </a>
            <a href="#" aria-label="Twitter">
              <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 24 24"><path d="M18.244 2.25h3.308l-7.227 8.26 8.502 11.24H16.17l-5.214-6.817L4.99 21.75H1.68l7.73-8.835L1.254 2.25H8.08l4.713 6.231zm-1.161 17.52h1.833L7.084 4.126H5.117z"/></svg>
            </a>
            <a href="#" aria-label="Instagram">
              <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 24 24"><path d="M12 2.163c3.204 0 3.584.012 4.85.07 3.252.148 4.771 1.691 4.919 4.919.058 1.265.069 1.645.069 4.849 0 3.205-.012 3.584-.069 4.849-.149 3.225-1.664 4.771-4.919 4.919-1.266.058-1.644.07-4.85.07-3.204 0-3.584-.012-4.849-.07-3.26-.149-4.771-1.699-4.919-4.92-.058-1.265-.07-1.644-.07-4.849 0-3.204.013-3.583.07-4.849.149-3.227 1.664-4.771 4.919-4.919 1.266-.057 1.645-.069 4.849-.069zM12 0C8.741 0 8.333.014 7.053.072 2.695.272.273 2.69.073 7.052.014 8.333 0 8.741 0 12c0 3.259.014 3.668.072 4.948.2 4.358 2.618 6.78 6.98 6.98C8.333 23.986 8.741 24 12 24c3.259 0 3.668-.014 4.948-.072 4.354-.2 6.782-2.618 6.979-6.98.059-1.28.073-1.689.073-4.948 0-3.259-.014-3.667-.072-4.947-.196-4.354-2.617-6.78-6.979-6.98C15.668.014 15.259 0 12 0zm0 5.838a6.162 6.162 0 100 12.324 6.162 6.162 0 000-12.324zM12 16a4 4 0 110-8 4 4 0 010 8zm6.406-11.845a1.44 1.44 0 100 2.881 1.44 1.44 0 000-2.881z"/></svg>
            </a>
          </div>
        </div>
      </div>
    </footer>
  </div>
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue'

const scrolled = ref(false)
const mobileOpen = ref(false)
const activeRole = ref(0)
const landingRef = ref(null)

// ─── Scroll handling ───
const handleScroll = () => {
  scrolled.value = window.scrollY > 20
}

const scrollTo = (id) => {
  mobileOpen.value = false
  const el = document.getElementById(id)
  if (el) {
    const offset = 80
    const top = el.getBoundingClientRect().top + window.pageYOffset - offset
    window.scrollTo({ top, behavior: 'smooth' })
  }
}

onMounted(() => {
  window.addEventListener('scroll', handleScroll, { passive: true })
})

onUnmounted(() => {
  window.removeEventListener('scroll', handleScroll)
})

// ─── Data ───
const features = [
  {
    title: 'Online Consultations',
    desc: 'Video and chat consultations with board-certified dermatologists. Get diagnosed from the comfort of your home, on your schedule.',
    bg: 'linear-gradient(135deg, #dbeafe, #ede9fe)',
    icon: '<svg class="w-7 h-7 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" /></svg>'
  },
  {
    title: 'Clinic Management',
    desc: 'Complete tools for appointments, patient records, staff scheduling, HR, payroll, and analytics — all in one dashboard.',
    bg: 'linear-gradient(135deg, #dcfce7, #d1fae5)',
    icon: '<svg class="w-7 h-7 text-emerald-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" /></svg>'
  },
  {
    title: 'Skincare Marketplace',
    desc: 'Browse dermatologist-recommended products tailored to your skin type. From cleansers to treatments, find what your skin needs.',
    bg: 'linear-gradient(135deg, #fef3c7, #fde68a)',
    icon: '<svg class="w-7 h-7 text-amber-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" /></svg>'
  },
  {
    title: 'Secure Medical Records',
    desc: 'Keep your consultation history, prescriptions, and treatment plans organized and accessible. Share records securely with your dermatologist.',
    bg: 'linear-gradient(135deg, #ede9fe, #e0e7ff)',
    icon: '<svg class="w-7 h-7 text-violet-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" /></svg>'
  }
]

const steps = [
  {
    title: 'Describe Your Concern',
    desc: 'Describe your skin concern in detail and upload photos for a more accurate assessment. Browse available dermatologists.',
    bg: '#dbeafe',
    icon: '<svg class="w-7 h-7 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" /></svg>'
  },
  {
    title: 'Get Matched',
    desc: 'We connect you with a board-certified dermatologist who specializes in your specific concern. Book at a time that works for you.',
    bg: '#ede9fe',
    icon: '<svg class="w-7 h-7 text-violet-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" /></svg>'
  },
  {
    title: 'Receive Care & Products',
    desc: 'Get your diagnosis, treatment plan, and personalized product recommendations. Order from our marketplace and track your progress.',
    bg: '#dcfce7',
    icon: '<svg class="w-7 h-7 text-emerald-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M9 12l2 2 4-4M7.835 4.697a3.42 3.42 0 001.946-.806 3.42 3.42 0 014.438 0 3.42 3.42 0 001.946.806 3.42 3.42 0 013.138 3.138 3.42 3.42 0 00.806 1.946 3.42 3.42 0 010 4.438 3.42 3.42 0 00-.806 1.946 3.42 3.42 0 01-3.138 3.138 3.42 3.42 0 00-1.946.806 3.42 3.42 0 01-4.438 0 3.42 3.42 0 00-1.946-.806 3.42 3.42 0 01-3.138-3.138 3.42 3.42 0 00-.806-1.946 3.42 3.42 0 010-4.438 3.42 3.42 0 00.806-1.946 3.42 3.42 0 013.138-3.138z" /></svg>'
  }
]

const roles = [
  {
    title: 'For Patients',
    desc: 'Get expert skin care without the waiting room.',
    accent: '#2563eb',
    icon: '<svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z" /></svg>',
    items: ['Easy appointment booking', 'Chat consultations with dermatologists', 'Browse & order skincare products', 'Digital medical records'],
    cta: 'Start as Patient'
  },
  {
    title: 'For Clinic Owners',
    desc: 'Run your clinic and practice dermatology — all in one platform.',
    accent: '#059669',
    icon: '<svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" /></svg>',
    items: ['Full clinic management suite', 'Consultation & diagnosis tools', 'HR, payroll & staff scheduling', 'Product marketplace & orders', 'Analytics & revenue tracking'],
    cta: 'Register Your Clinic'
  }
]

const stats = [
  { value: '15,000+', label: 'Consultations Completed' },
  { value: '200+', label: 'Partner Clinics' },
  { value: '2,000+', label: 'Skincare Products' },
  { value: '98%', label: 'Patient Satisfaction' }
]

const testimonials = [
  {
    quote: 'DermaApp made it so easy to consult with a specialist. I got diagnosed and had the right products delivered to my door within a week. Absolute game-changer for my skin.',
    name: 'Maria Santos',
    role: 'Patient, Manila',
    initials: 'MS',
    color: '#93c5fd'
  },
  {
    quote: 'As a clinic owner and practicing dermatologist, DermaApp lets me manage my business and see patients all in one place. The consultation tools are excellent and intuitive.',
    name: 'Dr. James Rivera',
    role: 'Clinic Owner & Dermatologist, Cebu',
    initials: 'JR',
    color: '#c4b5fd'
  },
  {
    quote: 'Managing our clinic used to take multiple systems. DermaApp consolidated everything — appointments, HR, inventory, analytics. Our efficiency improved dramatically.',
    name: 'Angela Cruz',
    role: 'Clinic Owner, Davao',
    initials: 'AC',
    color: '#6ee7b7'
  }
]
</script>

<style scoped>
@import url('https://fonts.googleapis.com/css2?family=Outfit:wght@400;500;600;700;800&family=DM+Sans:ital,opsz,wght@0,9..40,400;0,9..40,500;0,9..40,600;1,9..40,400&display=swap');

/* ═══════ BASE ═══════ */
.landing {
  font-family: 'DM Sans', sans-serif;
  color: #334155;
  overflow-x: hidden;
  background: #f8fafc;
}

/* ═══════ ANIMATION BASE ═══════ */
@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(24px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}
.fade-in {
  animation: fadeInUp 0.7s cubic-bezier(0.16, 1, 0.3, 1) both;
}

/* ═══════ NAVBAR ═══════ */
.nav {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  z-index: 100;
  padding: 1rem 0;
  transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
}
.nav--scrolled {
  background: rgba(255, 255, 255, 0.88);
  backdrop-filter: blur(20px) saturate(1.4);
  -webkit-backdrop-filter: blur(20px) saturate(1.4);
  box-shadow: 0 1px 3px rgba(0,0,0,0.06), 0 8px 24px rgba(0,0,0,0.04);
  padding: 0.65rem 0;
}
.nav__inner {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
}
.nav__brand {
  display: flex;
  align-items: center;
  gap: 0.625rem;
  text-decoration: none;
}
.nav__logo {
  width: 40px;
  height: 40px;
  border-radius: 12px;
  background: #2563eb;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 2px 8px rgba(37, 99, 235, 0.3);
}
.nav__logo--footer {
  background: rgba(255,255,255,0.15);
  box-shadow: none;
}
.nav__logo-icon {
  width: 22px;
  height: 22px;
  color: white;
}
.nav__brand-text {
  font-family: 'Outfit', sans-serif;
  font-weight: 700;
  font-size: 1.25rem;
  color: #0f172a;
  letter-spacing: -0.02em;
}

/* Nav links - desktop */
.nav__links {
  display: none;
  align-items: center;
  gap: 2rem;
}
@media (min-width: 1024px) {
  .nav__links {
    display: flex;
  }
}
.nav__link {
  font-family: 'DM Sans', sans-serif;
  font-size: 0.9rem;
  font-weight: 500;
  color: #64748b;
  text-decoration: none;
  transition: color 0.2s;
  position: relative;
}
.nav__link::after {
  content: '';
  position: absolute;
  bottom: -4px;
  left: 0;
  width: 0;
  height: 2px;
  background: #2563eb;
  border-radius: 1px;
  transition: width 0.25s cubic-bezier(0.16, 1, 0.3, 1);
}
.nav__link:hover {
  color: #0f172a;
}
.nav__link:hover::after {
  width: 100%;
}

.nav__links-cta {
  display: flex;
  gap: 0.75rem;
}
@media (min-width: 1024px) {
  .nav__links-cta { display: none; }
}

/* Nav buttons */
.nav__actions {
  display: flex;
  align-items: center;
  gap: 0.75rem;
}
.nav__btn {
  font-family: 'DM Sans', sans-serif;
  font-size: 0.875rem;
  font-weight: 600;
  text-decoration: none;
  padding: 0.5rem 1.25rem;
  border-radius: 10px;
  transition: all 0.2s;
  display: inline-flex;
  align-items: center;
  white-space: nowrap;
}
.nav__btn--ghost {
  color: #334155;
  background: transparent;
}
.nav__btn--ghost:hover {
  color: #2563eb;
  background: #eff6ff;
}
.nav__btn--primary {
  color: white;
  background: #2563eb;
  box-shadow: 0 1px 3px rgba(37, 99, 235, 0.3);
}
.nav__btn--primary:hover {
  background: #1d4ed8;
  box-shadow: 0 4px 12px rgba(37, 99, 235, 0.35);
  transform: translateY(-1px);
}
.nav__btn--desktop {
  display: none;
}
@media (min-width: 1024px) {
  .nav__btn--desktop { display: inline-flex; }
}

/* Hamburger */
.nav__hamburger {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 40px;
  height: 40px;
  border-radius: 10px;
  border: none;
  background: transparent;
  color: #334155;
  cursor: pointer;
}
.nav__hamburger:hover {
  background: #f1f5f9;
}
@media (min-width: 1024px) {
  .nav__hamburger { display: none; }
}

/* Mobile menu */
.nav__links--open {
  display: flex !important;
  flex-direction: column;
  position: absolute;
  top: 100%;
  left: 1rem;
  right: 1rem;
  background: white;
  border-radius: 16px;
  padding: 1.5rem;
  gap: 1rem;
  box-shadow: 0 20px 60px rgba(0,0,0,0.12);
  border: 1px solid #e2e8f0;
  animation: slideDown 0.3s cubic-bezier(0.16, 1, 0.3, 1);
}
@keyframes slideDown {
  from { opacity: 0; transform: translateY(-8px); }
  to { opacity: 1; transform: translateY(0); }
}
.nav__links--open .nav__links-cta {
  display: flex;
  flex-direction: column;
  padding-top: 0.75rem;
  border-top: 1px solid #f1f5f9;
}

/* ═══════ HERO ═══════ */
.hero {
  position: relative;
  min-height: 100vh;
  display: flex;
  align-items: center;
  padding: 7rem 1.5rem 4rem;
  max-width: 1200px;
  margin: 0 auto;
  gap: 3rem;
}
@media (max-width: 1023px) {
  .hero { flex-direction: column; text-align: center; padding-top: 8rem; min-height: auto; }
}
.hero__bg {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 100vh;
  pointer-events: none;
  z-index: -1;
  overflow: hidden;
}
.hero__blob {
  position: absolute;
  border-radius: 50%;
  filter: blur(80px);
  opacity: 0.5;
}
.hero__blob--1 {
  width: 600px;
  height: 600px;
  background: radial-gradient(circle, #dbeafe 0%, transparent 70%);
  top: -150px;
  right: -100px;
  animation: blobFloat1 20s ease-in-out infinite;
}
.hero__blob--2 {
  width: 500px;
  height: 500px;
  background: radial-gradient(circle, #ede9fe 0%, transparent 70%);
  bottom: -100px;
  left: -150px;
  animation: blobFloat2 25s ease-in-out infinite;
}
.hero__blob--3 {
  width: 300px;
  height: 300px;
  background: radial-gradient(circle, #fef3c7 0%, transparent 70%);
  top: 40%;
  left: 50%;
  animation: blobFloat3 18s ease-in-out infinite;
}
@keyframes blobFloat1 { 0%, 100% { transform: translate(0, 0); } 50% { transform: translate(-40px, 30px); } }
@keyframes blobFloat2 { 0%, 100% { transform: translate(0, 0); } 50% { transform: translate(30px, -40px); } }
@keyframes blobFloat3 { 0%, 100% { transform: translate(0, 0); } 50% { transform: translate(-20px, -30px); } }

.hero__grid-pattern {
  position: absolute;
  inset: 0;
  background-image: radial-gradient(circle at 1px 1px, rgba(148, 163, 184, 0.08) 1px, transparent 0);
  background-size: 40px 40px;
}

.hero__content {
  flex: 1;
  max-width: 580px;
}
.hero__badge {
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.375rem 1rem;
  background: white;
  border: 1px solid #e2e8f0;
  border-radius: 100px;
  font-size: 0.8rem;
  font-weight: 500;
  color: #64748b;
  margin-bottom: 1.75rem;
  box-shadow: 0 1px 3px rgba(0,0,0,0.04);
}
.hero__badge-dot {
  width: 6px;
  height: 6px;
  border-radius: 50%;
  background: #22c55e;
  box-shadow: 0 0 0 3px rgba(34, 197, 94, 0.2);
  animation: pulse 2s infinite;
}
@keyframes pulse {
  0%, 100% { box-shadow: 0 0 0 3px rgba(34, 197, 94, 0.2); }
  50% { box-shadow: 0 0 0 6px rgba(34, 197, 94, 0.1); }
}

.hero__title {
  font-family: 'Outfit', sans-serif;
  font-size: clamp(2.25rem, 5vw, 3.75rem);
  font-weight: 800;
  line-height: 1.08;
  letter-spacing: -0.035em;
  color: #0f172a;
  margin-bottom: 1.5rem;
}
.hero__title-accent {
  background: linear-gradient(135deg, #2563eb, #7c3aed);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}
.hero__subtitle {
  font-size: 1.125rem;
  line-height: 1.7;
  color: #64748b;
  margin-bottom: 2rem;
  max-width: 480px;
}
@media (max-width: 1023px) {
  .hero__subtitle { margin-left: auto; margin-right: auto; }
}

.hero__ctas {
  display: flex;
  gap: 1rem;
  margin-bottom: 2.5rem;
  flex-wrap: wrap;
}
@media (max-width: 1023px) {
  .hero__ctas { justify-content: center; }
}

.hero__btn {
  font-family: 'DM Sans', sans-serif;
  font-size: 0.95rem;
  font-weight: 600;
  padding: 0.8rem 1.75rem;
  border-radius: 12px;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
}
.hero__btn--primary {
  background: #2563eb;
  color: white;
  box-shadow: 0 2px 8px rgba(37, 99, 235, 0.3), 0 0 0 0 rgba(37, 99, 235, 0);
}
.hero__btn--primary:hover {
  background: #1d4ed8;
  box-shadow: 0 8px 24px rgba(37, 99, 235, 0.3), 0 0 0 3px rgba(37, 99, 235, 0.1);
  transform: translateY(-2px);
}
.hero__btn--outline {
  background: white;
  color: #334155;
  border: 1.5px solid #e2e8f0;
  box-shadow: 0 1px 3px rgba(0,0,0,0.04);
}
.hero__btn--outline:hover {
  border-color: #2563eb;
  color: #2563eb;
  box-shadow: 0 4px 12px rgba(0,0,0,0.06);
  transform: translateY(-2px);
}

.hero__proof {
  display: flex;
  align-items: center;
  gap: 0.75rem;
}
@media (max-width: 1023px) {
  .hero__proof { justify-content: center; }
}
.hero__avatars {
  display: flex;
}
.hero__avatar {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  border: 2px solid white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 0.7rem;
  font-weight: 700;
  color: white;
  margin-left: -8px;
}
.hero__avatar:first-child { margin-left: 0; }
.hero__proof-text {
  font-size: 0.85rem;
  color: #64748b;
}
.hero__proof-text strong {
  color: #0f172a;
}

/* Hero visual */
.hero__visual {
  flex: 1;
  position: relative;
  max-width: 480px;
  min-height: 320px;
}
@media (max-width: 1023px) {
  .hero__visual { width: 100%; max-width: 400px; margin: 0 auto; }
}
.hero__card {
  background: white;
  border-radius: 20px;
  border: 1px solid #e2e8f0;
  box-shadow: 0 4px 24px rgba(0,0,0,0.06);
}
.hero__card--main {
  padding: 1.5rem;
}
.hero__card-header {
  display: flex;
  align-items: center;
  gap: 0.875rem;
  margin-bottom: 1rem;
}
.hero__card-avatar {
  width: 44px;
  height: 44px;
  border-radius: 14px;
  background: #eff6ff;
  display: flex;
  align-items: center;
  justify-content: center;
}
.hero__card-name {
  font-family: 'Outfit', sans-serif;
  font-weight: 700;
  font-size: 1rem;
  color: #0f172a;
}
.hero__card-role {
  font-size: 0.8rem;
  color: #64748b;
}
.hero__card-body {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}
.hero__card-status {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  font-size: 0.85rem;
  color: #059669;
  font-weight: 500;
}
.hero__card-status-dot {
  width: 8px;
  height: 8px;
  background: #22c55e;
  border-radius: 50%;
  animation: pulse 2s infinite;
}
.hero__card-rating {
  display: flex;
  align-items: center;
  gap: 0.5rem;
}
.hero__stars {
  display: flex;
  gap: 1px;
}

.hero__card--floating {
  position: absolute;
  display: flex;
  align-items: center;
  gap: 0.625rem;
  padding: 0.75rem 1.125rem;
  font-size: 0.825rem;
  font-weight: 500;
  white-space: nowrap;
  animation: float 6s ease-in-out infinite;
}
.hero__card--notif {
  top: -10px;
  right: -20px;
  color: #059669;
  animation-delay: 0s;
}
.hero__card--symptom {
  bottom: 30px;
  left: -30px;
  color: #7c3aed;
  animation-delay: -3s;
}
@keyframes float {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-8px); }
}

/* ═══════ TRUST BAR ═══════ */
.trust {
  padding: 2rem 1.5rem;
  background: white;
  border-top: 1px solid #f1f5f9;
  border-bottom: 1px solid #f1f5f9;
}
.trust__inner {
  max-width: 1000px;
  margin: 0 auto;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 2rem;
  flex-wrap: wrap;
}
.trust__item {
  display: flex;
  align-items: center;
  gap: 0.625rem;
  font-size: 0.85rem;
  font-weight: 500;
  color: #64748b;
  white-space: nowrap;
}
.trust__icon {
  width: 20px;
  height: 20px;
  color: #2563eb;
  flex-shrink: 0;
}
.trust__divider {
  width: 1px;
  height: 24px;
  background: #e2e8f0;
}
@media (max-width: 640px) {
  .trust__divider { display: none; }
  .trust__inner { gap: 1rem; }
}

/* ═══════ SECTION COMMONS ═══════ */
.section-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 1.5rem;
}
.section-header {
  text-align: center;
  margin-bottom: 3.5rem;
}
.section-tag {
  display: inline-block;
  font-family: 'Outfit', sans-serif;
  font-size: 0.8rem;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  color: #2563eb;
  background: #eff6ff;
  padding: 0.35rem 1rem;
  border-radius: 100px;
  margin-bottom: 1.25rem;
}
.section-tag--light {
  background: rgba(255,255,255,0.15);
  color: rgba(255,255,255,0.9);
}
.section-title {
  font-family: 'Outfit', sans-serif;
  font-size: clamp(1.75rem, 3.5vw, 2.75rem);
  font-weight: 800;
  letter-spacing: -0.03em;
  line-height: 1.15;
  color: #0f172a;
  margin-bottom: 1rem;
}
.section-title--light {
  color: white;
}
.section-desc {
  font-size: 1.05rem;
  color: #64748b;
  max-width: 560px;
  margin: 0 auto;
  line-height: 1.65;
}

/* ═══════ FEATURES ═══════ */
.features {
  padding: 6rem 0;
  background: white;
}
.features__grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 1.5rem;
}
@media (max-width: 768px) {
  .features__grid { grid-template-columns: 1fr; }
}
.feature-card {
  padding: 2rem;
  border-radius: 20px;
  border: 1px solid #f1f5f9;
  background: #f8fafc;
  transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
}
.feature-card:hover {
  border-color: #e2e8f0;
  box-shadow: 0 8px 32px rgba(0,0,0,0.06);
  transform: translateY(-4px);
}
.feature-card__icon {
  width: 56px;
  height: 56px;
  border-radius: 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 1.25rem;
}
.feature-card__title {
  font-family: 'Outfit', sans-serif;
  font-size: 1.2rem;
  font-weight: 700;
  color: #0f172a;
  margin-bottom: 0.6rem;
  letter-spacing: -0.01em;
}
.feature-card__desc {
  font-size: 0.925rem;
  color: #64748b;
  line-height: 1.6;
  margin-bottom: 1rem;
}
.feature-card__link {
  display: inline-flex;
  align-items: center;
  gap: 0.375rem;
  font-size: 0.875rem;
  font-weight: 600;
  color: #2563eb;
  text-decoration: none;
  transition: gap 0.2s;
}
.feature-card__link:hover {
  gap: 0.625rem;
}

/* ═══════ HOW IT WORKS ═══════ */
.how-it-works {
  padding: 6rem 0;
  background: linear-gradient(180deg, #f8fafc, white);
}
.steps {
  display: flex;
  gap: 1rem;
  align-items: flex-start;
}
@media (max-width: 768px) {
  .steps { flex-direction: column; }
}
.step {
  flex: 1;
  text-align: center;
  position: relative;
}
.step__number {
  font-family: 'Outfit', sans-serif;
  font-size: 4rem;
  font-weight: 800;
  color: #f1f5f9;
  line-height: 1;
  margin-bottom: -0.75rem;
  position: relative;
  z-index: 0;
}
.step__content {
  position: relative;
  z-index: 1;
}
.step__icon-wrap {
  width: 56px;
  height: 56px;
  border-radius: 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto 1.25rem;
}
.step__title {
  font-family: 'Outfit', sans-serif;
  font-size: 1.15rem;
  font-weight: 700;
  color: #0f172a;
  margin-bottom: 0.5rem;
  letter-spacing: -0.01em;
}
.step__desc {
  font-size: 0.9rem;
  color: #64748b;
  line-height: 1.6;
  max-width: 280px;
  margin: 0 auto;
}
.step__connector {
  position: absolute;
  right: -1.25rem;
  top: 50%;
  transform: translateY(-50%);
}
@media (max-width: 768px) {
  .step__connector {
    position: static;
    transform: rotate(90deg);
    margin: 0.5rem auto;
  }
}

/* ═══════ FOR DIFFERENT USERS ═══════ */
.for-you {
  padding: 6rem 0;
  background: white;
}
.roles {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 1.5rem;
  max-width: 800px;
  margin: 0 auto;
}
@media (max-width: 768px) {
  .roles { grid-template-columns: 1fr; }
}
.role-card {
  position: relative;
  padding: 2rem;
  border-radius: 20px;
  border: 1px solid #f1f5f9;
  background: #f8fafc;
  overflow: hidden;
  transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
}
.role-card:hover,
.role-card--active {
  border-color: #e2e8f0;
  box-shadow: 0 8px 32px rgba(0,0,0,0.06);
  transform: translateY(-4px);
}
.role-card__accent {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 3px;
  opacity: 0;
  transition: opacity 0.3s;
}
.role-card:hover .role-card__accent,
.role-card--active .role-card__accent {
  opacity: 1;
}
.role-card__icon {
  margin-bottom: 1rem;
}
.role-card__title {
  font-family: 'Outfit', sans-serif;
  font-size: 1.25rem;
  font-weight: 700;
  color: #0f172a;
  margin-bottom: 0.4rem;
  letter-spacing: -0.01em;
}
.role-card__desc {
  font-size: 0.9rem;
  color: #64748b;
  margin-bottom: 1.25rem;
  line-height: 1.5;
}
.role-card__list {
  list-style: none;
  padding: 0;
  margin: 0 0 1.5rem;
  display: flex;
  flex-direction: column;
  gap: 0.625rem;
}
.role-card__list li {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  font-size: 0.875rem;
  color: #334155;
}
.role-card__btn {
  display: inline-flex;
  align-items: center;
  gap: 0.375rem;
  font-size: 0.875rem;
  font-weight: 600;
  color: var(--btn-color, #2563eb);
  text-decoration: none;
  transition: gap 0.2s;
}
.role-card__btn:hover {
  gap: 0.625rem;
}

/* ═══════ STATISTICS ═══════ */
.stats {
  padding: 6rem 0;
  position: relative;
  background: linear-gradient(135deg, #0f172a, #1e293b);
  overflow: hidden;
}
.stats__bg {
  position: absolute;
  inset: 0;
  overflow: hidden;
}
.stats__blob {
  position: absolute;
  border-radius: 50%;
  filter: blur(100px);
}
.stats__blob--1 {
  width: 400px;
  height: 400px;
  background: rgba(37, 99, 235, 0.15);
  top: -100px;
  right: -100px;
}
.stats__blob--2 {
  width: 350px;
  height: 350px;
  background: rgba(124, 58, 237, 0.1);
  bottom: -100px;
  left: -100px;
}
.stats__inner {
  position: relative;
  z-index: 1;
}
.stats__grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 2rem;
}
@media (max-width: 768px) {
  .stats__grid { grid-template-columns: repeat(2, 1fr); }
}
.stat {
  text-align: center;
}
.stat__number {
  display: block;
  font-family: 'Outfit', sans-serif;
  font-size: clamp(2rem, 4vw, 3rem);
  font-weight: 800;
  color: white;
  letter-spacing: -0.03em;
  margin-bottom: 0.25rem;
}
.stat__label {
  font-size: 0.9rem;
  color: rgba(255,255,255,0.5);
  font-weight: 500;
}

/* ═══════ TESTIMONIALS ═══════ */
.testimonials {
  padding: 6rem 0;
  background: linear-gradient(180deg, white, #f8fafc);
}
.testimonials__grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 1.5rem;
}
@media (max-width: 768px) {
  .testimonials__grid { grid-template-columns: 1fr; }
}
.testimonial {
  padding: 2rem;
  border-radius: 20px;
  background: white;
  border: 1px solid #f1f5f9;
  transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
}
.testimonial:hover {
  box-shadow: 0 8px 32px rgba(0,0,0,0.06);
  transform: translateY(-4px);
}
.testimonial__stars {
  display: flex;
  gap: 2px;
  margin-bottom: 1rem;
}
.testimonial__quote {
  font-size: 0.95rem;
  line-height: 1.7;
  color: #334155;
  margin-bottom: 1.5rem;
  font-style: italic;
}
.testimonial__author {
  display: flex;
  align-items: center;
  gap: 0.75rem;
}
.testimonial__avatar {
  width: 40px;
  height: 40px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 0.75rem;
  font-weight: 700;
  color: white;
}
.testimonial__name {
  font-family: 'Outfit', sans-serif;
  font-size: 0.9rem;
  font-weight: 700;
  color: #0f172a;
}
.testimonial__role {
  font-size: 0.8rem;
  color: #64748b;
}

/* ═══════ CTA SECTION ═══════ */
.cta-section {
  padding: 3rem 1.5rem 6rem;
}
.cta-section__inner {
  max-width: 800px;
  margin: 0 auto;
  text-align: center;
  padding: 4rem 2rem;
  border-radius: 28px;
  background: linear-gradient(135deg, #eff6ff, #ede9fe, #fef3c7);
  position: relative;
  overflow: hidden;
}
.cta-section__bg {
  position: absolute;
  inset: 0;
  pointer-events: none;
}
.cta-section__ring {
  position: absolute;
  border-radius: 50%;
  border: 1px solid rgba(37, 99, 235, 0.08);
}
.cta-section__ring--1 {
  width: 400px;
  height: 400px;
  top: -200px;
  right: -100px;
}
.cta-section__ring--2 {
  width: 300px;
  height: 300px;
  bottom: -150px;
  left: -80px;
}
.cta-section__title {
  font-family: 'Outfit', sans-serif;
  font-size: clamp(1.75rem, 3.5vw, 2.5rem);
  font-weight: 800;
  letter-spacing: -0.03em;
  line-height: 1.15;
  color: #0f172a;
  margin-bottom: 1rem;
  position: relative;
}
.cta-section__desc {
  font-size: 1.05rem;
  color: #64748b;
  margin-bottom: 2rem;
  max-width: 480px;
  margin-left: auto;
  margin-right: auto;
  line-height: 1.65;
  position: relative;
}
.cta-section__actions {
  display: flex;
  gap: 1rem;
  justify-content: center;
  flex-wrap: wrap;
  position: relative;
}

/* ═══════ FOOTER ═══════ */
.footer {
  background: #0f172a;
  color: rgba(255,255,255,0.6);
  padding: 4rem 0 2rem;
}
.footer__inner {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 1.5rem;
}
.footer__top {
  display: flex;
  gap: 4rem;
  padding-bottom: 3rem;
  border-bottom: 1px solid rgba(255,255,255,0.08);
}
@media (max-width: 768px) {
  .footer__top { flex-direction: column; gap: 2.5rem; }
}
.footer__brand {
  max-width: 280px;
}
.footer__brand .nav__brand-text {
  color: white;
}
.footer__tagline {
  margin-top: 1rem;
  font-size: 0.9rem;
  line-height: 1.6;
  color: rgba(255,255,255,0.4);
}
.footer__links-group {
  display: flex;
  flex: 1;
  gap: 2rem;
  flex-wrap: wrap;
}
.footer__col {
  display: flex;
  flex-direction: column;
  gap: 0.625rem;
  min-width: 120px;
  flex: 1;
}
.footer__col-title {
  font-family: 'Outfit', sans-serif;
  font-size: 0.85rem;
  font-weight: 600;
  color: white;
  margin-bottom: 0.25rem;
  text-transform: uppercase;
  letter-spacing: 0.05em;
}
.footer__col a {
  font-size: 0.875rem;
  color: rgba(255,255,255,0.4);
  text-decoration: none;
  transition: color 0.2s;
}
.footer__col a:hover {
  color: rgba(255,255,255,0.8);
}
.footer__bottom {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding-top: 2rem;
  flex-wrap: wrap;
  gap: 1rem;
}
.footer__bottom p {
  font-size: 0.8rem;
  color: rgba(255,255,255,0.3);
}
.footer__socials {
  display: flex;
  gap: 1rem;
}
.footer__socials a {
  color: rgba(255,255,255,0.3);
  transition: color 0.2s;
}
.footer__socials a:hover {
  color: rgba(255,255,255,0.7);
}

/* ═══════ UTILITY ═══════ */
.w-4 { width: 1rem; }
.h-4 { height: 1rem; }
.w-5 { width: 1.25rem; }
.h-5 { height: 1.25rem; }
.w-6 { width: 1.5rem; }
.h-6 { height: 1.5rem; }
.w-7 { width: 1.75rem; }
.h-7 { height: 1.75rem; }
.w-8 { width: 2rem; }
.h-8 { height: 2rem; }
.text-sm { font-size: 0.875rem; }
.text-blue-600 { color: #2563eb; }
.text-emerald-500 { color: #10b981; }
.text-violet-500 { color: #8b5cf6; }
.text-amber-400 { color: #fbbf24; }
.text-slate-500 { color: #64748b; }
.flex-shrink-0 { flex-shrink: 0; }
</style>
