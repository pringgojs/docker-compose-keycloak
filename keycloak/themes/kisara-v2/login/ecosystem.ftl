<#--
  ecosystem.ftl: panel kiri "Ekosistem Kisara" (hanya layar >= 1024 px).
  Disertakan oleh template.ftl, jadi tampil di semua halaman alur masuk.
  Murni tampilan: tidak ada formulir, tidak ada data pengguna. Perilakunya
  (kartu info, tur otomatis, fase animasi acak, muat ke tinggi layar) ada di
  resources/js/ecosystem.js; tanpa JavaScript panel tetap tampil utuh, hanya
  diam. Desain: preview/mockup-ekosistem.html (disetujui 28 Nov 2026).
-->
  <!-- Ikon layanan, gaya garis empat warna yang sama dengan logo Kisara. -->
  <svg width="0" height="0" class="absolute" aria-hidden="true">
    <defs>
      <symbol id="i-sso" viewBox="0 0 48 48"><g fill="none" stroke-width="6" stroke-linecap="round" stroke-linejoin="round"><path d="M10.84 19.21A14 14 0 0 1 28.79 10.84" stroke="#1f6fb2"/><path d="M28.79 10.84A14 14 0 0 1 37.16 28.79" stroke="#0f8b8d"/><path d="M37.16 28.79A14 14 0 0 1 19.21 37.16" stroke="#2f9e6b"/><path d="M19.21 37.16A14 14 0 0 1 10.84 19.21" stroke="#e0a82e"/><circle cx="24" cy="21" r="4.2" fill="#1f6fb2" stroke="none"/><line x1="24" y1="22" x2="24" y2="29" stroke="#1f6fb2"/></g></symbol>
      <symbol id="i-mail" viewBox="0 0 48 48"><g fill="none" stroke-width="6" stroke-linecap="round" stroke-linejoin="round"><line x1="11" y1="36" x2="11" y2="13" stroke="#1f6fb2"/><line x1="11" y1="13" x2="24" y2="26" stroke="#0f8b8d"/><line x1="24" y1="26" x2="37" y2="13" stroke="#2f9e6b"/><line x1="37" y1="13" x2="37" y2="36" stroke="#e0a82e"/></g></symbol>
      <symbol id="i-portal" viewBox="0 0 48 48"><g fill="none" stroke-width="6" stroke-linecap="round" stroke-linejoin="round"><line x1="10" y1="38" x2="24" y2="11" stroke="#1f6fb2"/><line x1="24" y1="11" x2="38" y2="38" stroke="#0f8b8d"/><line x1="16" y1="29" x2="32" y2="29" stroke="#e0a82e"/></g></symbol>
      <symbol id="i-akun" viewBox="0 0 48 48"><g fill="none" stroke-width="6" stroke-linecap="round" stroke-linejoin="round"><circle cx="24" cy="16" r="7" fill="#1f6fb2" stroke="none"/><path d="M10.84 36.21A14 14 0 0 1 19.21 27.84" stroke="#0f8b8d"/><path d="M19.21 27.84A14 14 0 0 1 28.79 27.84" stroke="#2f9e6b"/><path d="M28.79 27.84A14 14 0 0 1 37.16 36.21" stroke="#e0a82e"/></g></symbol>
      <symbol id="i-workspace" viewBox="0 0 48 48"><g fill="none" stroke-width="6" stroke-linecap="round"><line x1="11" y1="13" x2="37" y2="13" stroke="#1f6fb2"/><line x1="11" y1="24" x2="37" y2="24" stroke="#0f8b8d"/><line x1="11" y1="35" x2="25" y2="35" stroke="#2f9e6b"/><circle cx="35" cy="35" r="4" fill="#e0a82e" stroke="none"/></g></symbol>
      <symbol id="i-pdf" viewBox="0 0 48 48"><g fill="none" stroke-width="5" stroke-linecap="round" stroke-linejoin="round"><path d="M28 7H11v34h26V16z" stroke="#1f6fb2"/><path d="M28 7v9h9" stroke="#0f8b8d"/><line x1="17" y1="25" x2="31" y2="25" stroke="#2f9e6b"/><line x1="17" y1="33" x2="23" y2="33" stroke="#0f8b8d"/><circle cx="31" cy="33" r="3.5" fill="#e0a82e" stroke="none"/></g></symbol>
    </defs>
  </svg>

    <!-- ===== Panel ekosistem: hanya layar lebar (lg ke atas) ===== -->
    <aside class="eco-panel relative hidden w-[52%] overflow-hidden lg:flex lg:items-center lg:justify-center" aria-label="Ekosistem Kisara">
      <div class="eco-grid pointer-events-none absolute inset-0"></div>

      <div class="eco-fit relative z-10 w-full max-w-[620px] px-12 py-10 text-white">
        <p class="inline-flex items-center gap-2 rounded-full border border-white/15 bg-white/5 px-3 py-1 text-[11px] font-semibold uppercase tracking-[0.18em] text-teal-200 backdrop-blur">
          <span class="h-1.5 w-1.5 rounded-full bg-teal-300 shadow-[0_0_10px_2px_rgba(94,234,212,.7)]"></span>
          Ekosistem Kisara
        </p>
        <h2 class="mt-4 text-[2.4rem] font-extrabold leading-[1.1] tracking-tight">
          <span class="eco-title-grad">Satu akun</span> untuk seluruh layanan digital ASN.
        </h2>
        <p class="mt-3 max-w-lg text-[15px] leading-relaxed text-slate-300">Masuk sekali dengan NIP, lalu berpindah antarlayanan tanpa masuk ulang.</p>

        <!-- Ilustrasi + kartu info. Layar tinggi: bertumpuk. Layar pendek:
             berdampingan, supaya diagram tetap besar dan terbaca. -->
        <div class="eco-stage mt-4">
        <svg viewBox="0 0 600 520" class="eco-diagram mx-auto block" role="img" aria-labelledby="eco-title">
          <title id="eco-title">Kisara SSO menghubungkan Kisara Mail, Portal ASN, Akun Kisara, Kisara Workspace, dan Kisara PDF</title>
          <defs>
            <radialGradient id="g-hub-glow">
              <stop offset="0" stop-color="#3fd0c9" stop-opacity=".55" />
              <stop offset=".5" stop-color="#1f6fb2" stop-opacity=".18" />
              <stop offset="1" stop-color="#1f6fb2" stop-opacity="0" />
            </radialGradient>
            <linearGradient id="g-ring" x1="0" y1="0" x2="1" y2="1">
              <stop offset="0" stop-color="#5cb4ff" /><stop offset=".35" stop-color="#3fd0c9" /><stop offset=".7" stop-color="#63d38f" /><stop offset="1" stop-color="#f3c45a" />
            </linearGradient>
            <linearGradient id="g-beam" x1="0" y1="0" x2="1" y2="0">
              <stop offset="0" stop-color="#3fd0c9" stop-opacity=".05" /><stop offset=".5" stop-color="#3fd0c9" stop-opacity=".55" /><stop offset="1" stop-color="#5cb4ff" stop-opacity=".1" />
            </linearGradient>
            <filter id="f-glow" x="-50%" y="-50%" width="200%" height="200%"><feGaussianBlur stdDeviation="4" result="b" /><feMerge><feMergeNode in="b" /><feMergeNode in="SourceGraphic" /></feMerge></filter>
            <!-- jalur partikel: pusat (300,270) ke tiap layanan -->
            <path id="p-mail" d="M300 270 Q300 170 300 78" />
            <path id="p-portal" d="M300 270 Q390 215 482 211" />
            <path id="p-akun" d="M300 270 Q360 350 413 425" />
            <path id="p-ws" d="M300 270 Q240 350 187 425" />
            <path id="p-pdf" d="M300 270 Q210 215 118 211" />
          </defs>

          <!-- bintang -->
          <g fill="#fff">
            <circle class="eco-twinkle" cx="62" cy="58" r="1.4" opacity=".6" />
            <circle class="eco-twinkle" cx="540" cy="92" r="1.2" opacity=".5" style="animation-delay:-1s" />
            <circle class="eco-twinkle" cx="510" cy="470" r="1.6" opacity=".55" style="animation-delay:-2s" />
            <circle class="eco-twinkle" cx="80" cy="452" r="1.1" opacity=".5" style="animation-delay:-3s" />
            <circle class="eco-twinkle" cx="168" cy="34" r="1" opacity=".45" style="animation-delay:-1.5s" />
            <circle class="eco-twinkle" cx="575" cy="300" r="1.2" opacity=".45" style="animation-delay:-2.5s" />
            <circle class="eco-twinkle" cx="24" cy="300" r="1.3" opacity=".5" style="animation-delay:-.5s" />
          </g>

          <!-- orbit berputar -->
          <g class="eco-orbit">
            <circle cx="300" cy="270" r="195" fill="none" stroke="rgba(255,255,255,.10)" stroke-width="1.2" />
            <circle cx="300" cy="270" r="195" fill="none" stroke="url(#g-ring)" stroke-width="2" stroke-dasharray="90 1135" stroke-linecap="round" opacity=".8" />
            <circle cx="495" cy="270" r="3.5" fill="#f3c45a" filter="url(#f-glow)" />
          </g>
          <g class="eco-orbit-rev">
            <circle cx="300" cy="270" r="120" fill="none" stroke="rgba(255,255,255,.08)" stroke-width="1" stroke-dasharray="2 8" />
            <circle cx="180" cy="270" r="2.5" fill="#5cb4ff" filter="url(#f-glow)" />
          </g>

          <!-- sinar penghubung -->
          <g fill="none" stroke="url(#g-beam)" stroke-width="2">
            <use href="#p-mail" /><use href="#p-portal" /><use href="#p-akun" /><use href="#p-ws" /><use href="#p-pdf" />
          </g>

          <!-- partikel cahaya mengalir dari pusat ke layanan -->
          <g fill="#7cf3ea" filter="url(#f-glow)">
            <circle r="3"><animateMotion dur="2.6s" repeatCount="indefinite"><mpath href="#p-mail" /></animateMotion></circle>
            <circle r="3"><animateMotion dur="2.6s" begin="-.5s" repeatCount="indefinite"><mpath href="#p-portal" /></animateMotion></circle>
            <circle r="3"><animateMotion dur="2.6s" begin="-1s" repeatCount="indefinite"><mpath href="#p-akun" /></animateMotion></circle>
            <circle r="3"><animateMotion dur="2.6s" begin="-1.5s" repeatCount="indefinite"><mpath href="#p-ws" /></animateMotion></circle>
            <circle r="3"><animateMotion dur="2.6s" begin="-2s" repeatCount="indefinite"><mpath href="#p-pdf" /></animateMotion></circle>
          </g>
          <g fill="#f3c45a" filter="url(#f-glow)" opacity=".85">
            <circle r="2"><animateMotion dur="3.4s" begin="-1.2s" repeatCount="indefinite"><mpath href="#p-portal" /></animateMotion></circle>
            <circle r="2"><animateMotion dur="3.4s" begin="-2.4s" repeatCount="indefinite"><mpath href="#p-ws" /></animateMotion></circle>
          </g>

          <!-- pusat: Kisara SSO, satu lencana bulat bercahaya + gelombang -->
          <circle cx="300" cy="270" r="130" fill="url(#g-hub-glow)" />
          <circle cx="300" cy="270" r="58" fill="none" stroke="#3fd0c9" stroke-width="2" opacity="0">
            <animate attributeName="r" values="58;118" dur="3s" repeatCount="indefinite" />
            <animate attributeName="opacity" values=".6;0" dur="3s" repeatCount="indefinite" />
          </circle>
          <circle cx="300" cy="270" r="58" fill="none" stroke="#5cb4ff" stroke-width="1.5" opacity="0">
            <animate attributeName="r" values="58;118" dur="3s" begin="1.5s" repeatCount="indefinite" />
            <animate attributeName="opacity" values=".5;0" dur="3s" begin="1.5s" repeatCount="indefinite" />
          </circle>
          <circle cx="300" cy="270" r="58" fill="#0b2340" />
          <circle cx="300" cy="270" r="58" fill="none" stroke="url(#g-ring)" stroke-width="4" filter="url(#f-glow)" />
          <circle cx="300" cy="270" r="47" fill="#ffffff" />
          <use href="#i-sso" x="268" y="238" width="64" height="64" />

          <!-- layanan: ubin aplikasi + nama + kegunaan -->
          <g class="eco-float eco-svc" data-svc="mail" tabindex="0" role="button" aria-label="Tentang Kisara Mail">
            <rect class="eco-sel" x="258" y="36" width="84" height="84" rx="25" fill="none" stroke="url(#g-ring)" stroke-width="3" filter="url(#f-glow)" />
            <rect x="264" y="42" width="72" height="72" rx="21" fill="#ffffff" />
            <use href="#i-mail" x="277" y="55" width="46" height="46" />
            <text x="300" y="138" text-anchor="middle" fill="#fff" font-size="16" font-weight="700">Kisara Mail</text>
          </g>
          <g class="eco-float eco-svc" data-svc="portal" tabindex="0" role="button" aria-label="Tentang Portal ASN" style="animation-delay:-1.2s">
            <rect class="eco-sel" x="440" y="169" width="84" height="84" rx="25" fill="none" stroke="url(#g-ring)" stroke-width="3" filter="url(#f-glow)" />
            <rect x="446" y="175" width="72" height="72" rx="21" fill="#ffffff" />
            <use href="#i-portal" x="459" y="188" width="46" height="46" />
            <text x="482" y="268" text-anchor="middle" fill="#fff" font-size="16" font-weight="700">Portal ASN</text>
          </g>
          <g class="eco-float eco-svc" data-svc="akun" tabindex="0" role="button" aria-label="Tentang Akun Kisara" style="animation-delay:-2.4s">
            <rect class="eco-sel" x="371" y="383" width="84" height="84" rx="25" fill="none" stroke="url(#g-ring)" stroke-width="3" filter="url(#f-glow)" />
            <rect x="377" y="389" width="72" height="72" rx="21" fill="#ffffff" />
            <use href="#i-akun" x="390" y="402" width="46" height="46" />
            <text x="413" y="482" text-anchor="middle" fill="#fff" font-size="16" font-weight="700">Akun Kisara</text>
          </g>
          <g class="eco-float eco-svc" data-svc="ws" tabindex="0" role="button" aria-label="Tentang Kisara Workspace" style="animation-delay:-3.6s">
            <rect class="eco-sel" x="145" y="383" width="84" height="84" rx="25" fill="none" stroke="url(#g-ring)" stroke-width="3" filter="url(#f-glow)" />
            <rect x="151" y="389" width="72" height="72" rx="21" fill="#ffffff" />
            <use href="#i-workspace" x="164" y="402" width="46" height="46" />
            <text x="187" y="482" text-anchor="middle" fill="#fff" font-size="16" font-weight="700">Kisara Workspace</text>
          </g>
          <g class="eco-float eco-svc" data-svc="pdf" tabindex="0" role="button" aria-label="Tentang Kisara PDF" style="animation-delay:-4.8s">
            <rect class="eco-sel" x="76" y="169" width="84" height="84" rx="25" fill="none" stroke="url(#g-ring)" stroke-width="3" filter="url(#f-glow)" />
            <rect x="82" y="175" width="72" height="72" rx="21" fill="#ffffff" />
            <use href="#i-pdf" x="95" y="188" width="46" height="46" />
            <text x="118" y="268" text-anchor="middle" fill="#fff" font-size="16" font-weight="700">Kisara PDF</text>
          </g>
        </svg>

        <!-- Kartu info layanan: berganti sendiri, atau mengikuti layanan yang
             ditunjuk / diklik / dipilih dengan Tab. -->
        <section id="eco-info" class="mt-2 rounded-3xl border border-white/10 bg-white/[.05] p-5 backdrop-blur-md" aria-label="Tentang layanan Kisara">
          <div id="eco-info-body" class="eco-info-body flex min-h-[148px] gap-4">
            <span class="grid h-14 w-14 shrink-0 place-items-center rounded-2xl bg-white"><svg id="eco-info-icon" class="h-9 w-9" aria-hidden="true"><use href="#i-mail" /></svg></span>
            <div class="min-w-0 flex-1">
              <div class="flex flex-wrap items-center gap-x-2 gap-y-1">
                <h3 id="eco-info-name" class="text-lg font-bold leading-tight text-white">Kisara Mail</h3>
                <span id="eco-info-status" class="rounded-full border px-2 py-0.5 text-[11px] font-semibold"></span>
              </div>
              <p id="eco-info-host" class="mt-0.5 font-mono text-xs text-teal-200"></p>
              <p id="eco-info-tagline" class="mt-2 text-sm leading-relaxed text-slate-200"></p>
              <ul id="eco-info-points" class="mt-2 space-y-1 text-[13px] text-slate-200"></ul>
            </div>
          </div>
          <div id="eco-info-foot" class="mt-4 flex items-center justify-between">
            <div id="eco-dots" class="flex items-center" role="tablist" aria-label="Pilih layanan"></div>
            <span class="text-xs text-slate-300">Arahkan atau klik layanan</span>
          </div>
        </section>
        </div>
        <p class="mt-3 flex items-center gap-2 text-[13px] text-amber-200">
          <svg viewBox="0 0 24 24" class="h-4 w-4 shrink-0" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="11" width="18" height="10" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
          Di komputer bersama, selalu tekan <b class="font-semibold text-amber-100">Keluar</b> setelah selesai.
        </p>
      </div>
    </aside>
