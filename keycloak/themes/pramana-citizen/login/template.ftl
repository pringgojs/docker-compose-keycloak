<#--
  template.ftl — chrome bersama SEMUA halaman theme pramana-citizen
  (halaman masuk & daftar WARGA · realm ponorogo-citizen · Keycloak 26.7).

  MEKANIK KEYCLOAK 26.7 — JANGAN DIUBAH:
  - signature macro registrationLayout + seluruh blok <#nested "..."> (header,
    show-username, form, socialProviders, info) supaya setiap base form page
    (login-reset-password, login-update-password, select-authenticator,
    webauthn-*, terms, page-expired, verify-email, register) ikut ter-render
    lewat chrome ini TANPA override per page.
  - <script type="importmap"> yang memetakan "rfc4648" — WAJIB untuk passkey;
    tanpa itu webauthnAuthenticate.js gagal resolve module.
  - authChecker.js dengan startSessionPolling + checkAuthSession (API KC26).
    JANGAN dikembalikan ke API KC24 yang lama — nama export-nya berbeda, dan
    salah nama membuat seluruh module gagal dimuat serta ikut mematikan passkey.

  VISUAL — dua pola, mengikuti mockup GO:
  - Halaman MASUK & DAFTAR: latar marun penuh bergradien, logo di tengah,
    tombol putih menonjol. Ditandai lewat `bodyClass` yang dikirim page.
  - Halaman lanjutan (OTP, reset, verify, error): latar putih, header ramping
    dengan judul. Latarnya HARUS putih — kotak catatan memakai bg-zinc-50, dan
    kalau latar layarnya ikut zinc-50 kotak itu melebur jadi putih polos.

  TANPA dark mode: mockup GO hanya punya mode terang, dan halaman masuk
  sudah gelap dengan sendirinya lewat latar marun.

  IKON: seluruhnya SVG Lucide inline (stroke=currentColor). Tidak ada
  FontAwesome, tidak ada emoji — emoji dirender OS sehingga berubah bentuk
  antar merek ponsel.
-->
<#macro registrationLayout bodyClass="" displayInfo=false displayMessage=true displayRequiredFields=false>
<#--
  marunPage: halaman berlatar marun penuh (masuk & daftar). Page lain memakai
  chrome putih. Dikenali dari bodyClass yang dikirim page — pola yang sama
  dipakai Keycloak sendiri untuk membedakan varian halaman.
-->
<#assign marunPage = bodyClass?contains("pramana-marun")>
<#--
  googlePage: halaman masuk KHUSUS GOOGLE (15 Nov 2026), latar putih bersih.
  Syarat dari pemilik produk: catatan privasi harus terlihat TANPA scroll.
  Karena itu tingginya dipatok ke 100dvh, bukan 100vh/min-h-screen. Di
  ponsel, 100vh ikut menghitung bilah alamat peramban yang sedang terlihat,
  sehingga kaki halaman terdorong keluar layar. Bagian identitas memakai
  flex-1 + min-h-0 supaya ia yang menyusut, bukan tombol dan catatan privasi.
  Layar pendek (max-height 640px, mis. iPhone SE atau ponsel yang dimiringkan)
  memakai logo dan jarak yang lebih kecil.
-->
<#assign googlePage = bodyClass?contains("pramana-google")>
<!DOCTYPE html>
<html class="${properties.kcHtmlClass!}"<#if realm.internationalizationEnabled> lang="${locale.currentLanguageTag}"</#if>>
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="robots" content="noindex, nofollow" />
    <title>${msg("loginTitle",(realm.displayName!'GO'))}</title>

    <#--
      ?v=assetVersion WAJIB. Segmen versi di url.resourcesPath (mis.
      /resources/nqbt5/) TIDAK berubah saat image di-rebuild, sementara
      Cloudflare menyimpan berkas ini 30 hari. Tanpa penanda ini, deploy
      15 Nov 2026 menyajikan HTML baru dengan CSS lama — tata letak runtuh di
      ponsel warga. Naikkan assetVersion di theme.properties setiap kali
      styles.css berubah.
    -->
    <#if properties.styles?has_content>
      <#list properties.styles?split(' ') as style>
        <link href="${url.resourcesPath}/${style}?v=${properties.assetVersion!'1'}" rel="stylesheet" />
      </#list>
    </#if>

    <#-- Import map WAJIB di KC 26 utk passkey (webauthnAuthenticate.js import "rfc4648"). -->
    <script type="importmap">
        {
            "imports": {
                "rfc4648": "${url.resourcesCommonPath}/vendor/rfc4648/rfc4648.js"
            }
        }
    </script>

    <#-- KC 26.7 authChecker API: startSessionPolling + checkAuthSession. -->
    <script type="module">
        <#outputformat "JavaScript">
        import { startSessionPolling } from ${(url.resourcesPath + "/js/authChecker.js")?c};
        startSessionPolling(
            ${url.ssoLoginInOtherTabsUrl?c}
        );
        </#outputformat>
    </script>
    <#if authenticationSession??>
      <script type="module">
        <#outputformat "JavaScript">
        import { checkAuthSession } from ${(url.resourcesPath + "/js/authChecker.js")?c};
        checkAuthSession(
            ${authenticationSession.authSessionIdHash?c}
        );
        </#outputformat>
      </script>
    </#if>
  </head>

  <#-- Kelas `pramana-marun` sengaja ikut dipasang ke <body>: input.css memakainya
       untuk menyesuaikan label & ring field yang dirender base Keycloak (User
       Profile) agar terbaca di atas latar marun. Menghapusnya membuat label
       halaman daftar nyaris tak terlihat. -->
  <#if googlePage>
  <body class="pramana-google h-dvh overflow-hidden bg-white font-sans text-zinc-800">
    <main class="mx-auto flex h-dvh w-full max-w-[430px] flex-col px-6 pb-[max(1.25rem,env(safe-area-inset-bottom))] pt-[max(1.5rem,env(safe-area-inset-top))] [@media(max-height:640px)]:px-5">

      <#-- Identitas: satu-satunya bagian yang boleh menyusut. -->
      <div class="flex min-h-0 flex-1 flex-col items-center justify-center text-center">
        <div class="flex h-20 w-20 shrink-0 items-center justify-center rounded-3xl bg-marun-700 shadow-lg shadow-marun-700/25 [@media(max-height:640px)]:h-14 [@media(max-height:640px)]:w-14 [@media(max-height:640px)]:rounded-2xl">
          <@pramanaLogo size=30 cls="text-white h-auto w-[50px] [@media(max-height:640px)]:w-[36px]" />
        </div>
        <h1 id="kc-page-title" class="mt-5 text-2xl font-extrabold tracking-tight text-zinc-900 [@media(max-height:640px)]:mt-3 [@media(max-height:640px)]:text-xl">${msg("goAppName")}</h1>
        <p class="mt-1 text-[11px] font-semibold text-marun-700">${msg("goTagline")}</p>
        <#--
          Membuktikan ulang akun (mis. ubah profil dari aplikasi): Keycloak
          sudah tahu siapa warganya. Kalimat sambutan diganti keterangan akun
          yang dikonfirmasi, beserta jalan keluar bila itu bukan akunnya —
          sama dengan header halaman lanjutan, hanya dalam palet putih.
        -->
        <#if auth?has_content && auth.showUsername() && !auth.showResetCredentials()>
          <p class="mt-5 max-w-64 text-[11px] leading-relaxed text-zinc-500 [@media(max-height:640px)]:mt-2">${msg("goReauthNote")}</p>
          <div id="kc-username" class="mt-2 flex items-center gap-1.5 text-[11px] font-semibold text-zinc-700">
            <label id="kc-attempted-username">${auth.attemptedUsername}</label>
            <a id="reset-login" href="${url.loginRestartFlowUrl}" aria-label="${msg('restartLoginTooltip')}"
               title="${msg('restartLoginTooltip')}" class="inline-flex text-zinc-400 transition hover:text-marun-700">
              <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 12a9 9 0 1 0 9-9 9.75 9.75 0 0 0-6.74 2.74L3 8"/><path d="M3 3v5h5"/></svg>
            </a>
          </div>
        <#else>
          <p class="mt-5 max-w-60 text-[11px] leading-relaxed text-zinc-500 [@media(max-height:640px)]:mt-2">${msg("goSubtitle")}</p>
        </#if>
      </div>

      <#-- Aksi + catatan privasi: selalu di dalam layar. -->
      <div class="shrink-0">
        <@feedbackAlert displayMessage=displayMessage marun=false />
        <#nested "socialProviders">

        <div class="mt-5 flex gap-2 rounded-xl bg-zinc-50 p-3 ring-1 ring-zinc-200 [@media(max-height:640px)]:mt-3">
          <span class="mt-0.5 shrink-0 text-zinc-500">
            <#-- lucide: shield-check -->
            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M20 13c0 5-3.5 7.5-7.66 8.95a1 1 0 0 1-.67-.01C7.5 20.5 4 18 4 13V6a1 1 0 0 1 1-1c2 0 4.5-1.2 6.24-2.72a1.17 1.17 0 0 1 1.52 0C14.51 3.81 17 5 19 5a1 1 0 0 1 1 1z"/><path d="m9 12 2 2 4-4"/></svg>
          </span>
          <p class="text-[9.5px] leading-relaxed text-zinc-500 [&_b]:text-zinc-700">
            ${kcSanitize(msg("goPrivacyNote"))?no_esc}
          </p>
        </div>
      </div>
    </main>
  </body>
  <#else>
  <body class="<#if marunPage>pramana-marun min-h-screen font-sans bg-gradient-to-b from-marun-900 via-marun-800 to-marun-900 text-white<#else>${properties.kcBodyClass!}</#if>">
    <div class="${properties.kcLoginClass!}">
      <div class="<#if marunPage>flex min-h-screen w-full flex-col<#else>${properties.kcFormCardClass!}</#if>">

        <#if marunPage>
          <#-- ===== Halaman marun: logo + judul di tengah atas ===== -->
          <div class="flex flex-1 flex-col px-6 pb-8 pt-16">
            <div class="flex flex-col items-center text-center">
              <div class="flex h-16 w-16 items-center justify-center rounded-3xl bg-white/10 ring-1 ring-white/20">
                <@pramanaLogo size=42 cls="text-white" />
              </div>
              <h1 id="kc-page-title" class="mt-4 text-xl font-extrabold tracking-tight text-white"><#nested "header"></h1>
              <p class="mt-1.5 text-[11px] leading-relaxed text-marun-200">
                Layanan Pemerintah Kabupaten Ponorogo
              </p>
              <#if !(auth?has_content && auth.showUsername() && !auth.showResetCredentials())>
                <#if displayRequiredFields>
                  <p class="mt-2 text-[10px] text-marun-300"><span class="font-bold text-emas-300">*</span> ${msg("requiredFields")}</p>
                </#if>
              <#else>
                <#nested "show-username">
                <div id="kc-username" class="mt-2 flex items-center gap-2 text-[11px] text-marun-200">
                  <label id="kc-attempted-username">${auth.attemptedUsername}</label>
                  <a id="reset-login" href="${url.loginRestartFlowUrl}" aria-label="${msg('restartLoginTooltip')}"
                     title="${msg('restartLoginTooltip')}" class="inline-flex text-marun-300 transition hover:text-emas-300">
                    <#-- lucide: rotate-ccw -->
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 12a9 9 0 1 0 9-9 9.75 9.75 0 0 0-6.74 2.74L3 8"/><path d="M3 3v5h5"/></svg>
                  </a>
                </div>
              </#if>
            </div>

            <div class="mt-8 flex-1">
              <@feedbackAlert displayMessage=displayMessage marun=true />
              <#nested "form">
              <#nested "socialProviders">
              <#if displayInfo>
                <div id="kc-info" class="mt-5 text-center text-[11px] text-marun-200">
                  <div id="kc-info-wrapper"><#nested "info"></div>
                </div>
              </#if>
            </div>

            <#-- Catatan privasi UU 27/2022 — ada di mockup, jangan dihilangkan. -->
            <div class="mt-6 flex gap-2 rounded-xl bg-white/8 p-3 ring-1 ring-white/12">
              <span class="mt-0.5 shrink-0 text-emas-300">
                <#-- lucide: shield-check -->
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M20 13c0 5-3.5 7.5-7.66 8.95a1 1 0 0 1-.67-.01C7.5 20.5 4 18 4 13V6a1 1 0 0 1 1-1c2 0 4.5-1.2 6.24-2.72a1.17 1.17 0 0 1 1.52 0C14.51 3.81 17 5 19 5a1 1 0 0 1 1 1z"/><path d="m9 12 2 2 4-4"/></svg>
              </span>
              <#-- kcSanitize + ?no_esc: pesannya memuat <b> untuk menegaskan
                   nama undang-undangnya. Disanitasi lebih dulu, sesuai cara
                   base Keycloak menangani pesan ber-markup. -->
              <p class="text-[9px] leading-relaxed text-marun-200">
                ${kcSanitize(msg("pramanaPrivacyNote"))?no_esc}
              </p>
            </div>
          </div>

        <#else>
          <#-- ===== Halaman lanjutan: header ramping + isi putih ===== -->
          <header class="${properties.kcFormHeaderClass!}">
            <div class="flex items-center gap-3">
              <div>
                <h1 id="kc-page-title" class="${properties.kcHeaderClass!}"><#nested "header"></h1>
                <#if auth?has_content && auth.showUsername() && !auth.showResetCredentials()>
                  <#nested "show-username">
                  <div id="kc-username" class="flex items-center gap-1.5 text-[10px] text-zinc-400">
                    <label id="kc-attempted-username">${auth.attemptedUsername}</label>
                    <a id="reset-login" href="${url.loginRestartFlowUrl}" aria-label="${msg('restartLoginTooltip')}"
                       title="${msg('restartLoginTooltip')}" class="inline-flex text-zinc-400 transition hover:text-marun-700">
                      <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 12a9 9 0 1 0 9-9 9.75 9.75 0 0 0-6.74 2.74L3 8"/><path d="M3 3v5h5"/></svg>
                    </a>
                  </div>
                <#elseif displayRequiredFields>
                  <p class="text-[10px] text-zinc-400"><span class="font-bold text-rose-600">*</span> ${msg("requiredFields")}</p>
                </#if>
              </div>
            </div>
          </header>

          <div class="${properties.kcContentWrapperClass!}">
            <@feedbackAlert displayMessage=displayMessage marun=false />
            <#nested "form">
            <#nested "socialProviders">
            <#if displayInfo>
              <div id="kc-info" class="${properties.kcSignUpClass!}">
                <div id="kc-info-wrapper" class="${properties.kcInfoAreaWrapperClass!}"><#nested "info"></div>
              </div>
            </#if>
          </div>
        </#if>

      </div>
    </div>
  </body>
  </#if>
</html>
</#macro>

<#--
  Alert umpan balik. Dipakai kedua pola halaman; `marun` menentukan paletnya
  karena di atas latar marun kotak berwarna terang tidak terbaca.

  Kondisi (message.type != 'warning' || !isAppInitiatedAction??) disalin dari
  base Keycloak: pada app-initiated action, peringatan "selesaikan aksi" hanya
  membingungkan warga yang memang sedang menjalankan aksi itu.
-->
<#macro feedbackAlert displayMessage=true marun=false>
  <#if displayMessage && message?has_content && (message.type != 'warning' || !isAppInitiatedAction??)>
    <#if marun>
      <div class="mb-4 flex items-start gap-2.5 rounded-xl p-3 text-[11px] leading-relaxed <#if message.type = 'error'>bg-rose-500/15 text-rose-100 ring-1 ring-rose-300/30<#elseif message.type = 'success'>bg-emerald-500/15 text-emerald-100 ring-1 ring-emerald-300/30<#elseif message.type = 'warning'>bg-amber-500/15 text-amber-100 ring-1 ring-amber-300/30<#else>bg-white/10 text-marun-100 ring-1 ring-white/20</#if>"
           role="alert" aria-live="polite">
        <span class="mt-px shrink-0"><@alertIcon type=message.type /></span>
        <span class="${properties.kcAlertTitleClass!}">${kcSanitize(message.summary)?no_esc}</span>
      </div>
    <#else>
      <div class="mb-4 flex gap-2.5 rounded-xl p-3.5 text-[10px] leading-relaxed ring-1 <#if message.type = 'error'>bg-rose-50 text-rose-800 ring-rose-100<#elseif message.type = 'success'>bg-emerald-50 text-emerald-800 ring-emerald-100<#elseif message.type = 'warning'>bg-amber-50 text-amber-800 ring-amber-100<#else>bg-sky-50 text-sky-800 ring-sky-100</#if>"
           role="alert" aria-live="polite">
        <span class="mt-0.5 shrink-0 <#if message.type = 'error'>text-rose-600<#elseif message.type = 'success'>text-emerald-600<#elseif message.type = 'warning'>text-amber-600<#else>text-sky-600</#if>"><@alertIcon type=message.type /></span>
        <span class="${properties.kcAlertTitleClass!}">${kcSanitize(message.summary)?no_esc}</span>
      </div>
    </#if>
  </#if>
</#macro>

<#-- Ikon alert — Lucide inline, satu ukuran untuk semua tipe. -->
<#macro alertIcon type="info">
  <#if type = 'success'>
    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"/><path d="m9 12 2 2 4-4"/></svg>
  <#elseif type = 'warning'>
    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3"/><path d="M12 9v4"/><path d="M12 17h.01"/></svg>
  <#elseif type = 'error'>
    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"/><path d="m15 9-6 6"/><path d="m9 9 6 6"/></svg>
  <#else>
    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"/><path d="M12 16v-4"/><path d="M12 8h.01"/></svg>
  </#if>
</#macro>

<#--
  Logo GO — path resmi dari `aset/logo/go-logo.svg` di repo GO.
  Huruf G dan O menyatu jadi satu goresan tak terputus, terbaca ganda
  sebagai simbol infinity.

  Bila logo diperbarui, SALIN ULANG path dari berkas itu — jangan
  menggambar ulang. Warna mengikuti `currentColor`, jadi kelas teks
  pemanggil yang menentukan (halaman marun -> text-white).

  Nama makro dipertahankan `pramanaLogo` supaya pemanggil tidak berubah;
  namanya tidak tampil ke warga.
-->
<#macro pramanaLogo size=42 cls="">
<svg<#if cls?has_content> class="${cls}"</#if> width="${(size * 591 / 358)?round}" height="${size}" viewBox="0 0 591 358" role="img" aria-label="Logo GO">
  <g transform="translate(0,358) scale(0.1,-0.1)" fill="currentColor" stroke="none">
    <path d="M4145 3190 c-491 -59 -921 -353 -1157 -790 -59 -110 -72 -152 -58 -195 14 -42 60 -75 105 -75 53 0 82 29 136 134 130 257 314 442 564 569 184 94 365 137 569 137 144 0 221 -11 339 -45 170 -49 331 -142 460 -265 152 -145 251 -297 310 -478 50 -153 60 -233 55 -419 -6 -190 -32 -302 -108 -461 -169 -355 -476 -594 -842 -658 -125 -22 -341 -14 -450 15 -263 72 -509 248 -664 476 -66 97 -83 127 -194 340 -41 77 -90 163 -110 190 -90 122 -226 215 -365 250 -63 15 -133 17 -672 17 l-603 -1 -59 -26 c-67 -30 -109 -70 -143 -135 -20 -38 -23 -60 -23 -145 0 -89 3 -106 27 -150 33 -64 81 -112 138 -139 44 -20 61 -21 555 -26 480 -5 512 -6 538 -24 42 -29 61 -72 61 -141 -2 -192 -253 -425 -535 -496 -106 -26 -452 -38 -605 -20 -296 35 -539 173 -735 419 -194 243 -281 576 -235 899 71 505 464 903 960 972 48 7 291 11 629 11 534 0 553 1 585 20 61 37 68 122 14 171 l-30 27 -363 6 c-200 4 -483 3 -629 -2 -237 -9 -276 -13 -370 -37 -402 -104 -717 -370 -901 -760 -89 -190 -123 -349 -123 -580 -1 -173 17 -282 71 -443 72 -214 219 -447 364 -575 190 -167 349 -257 546 -309 117 -31 120 -31 423 -35 282 -4 313 -3 410 17 127 26 277 87 379 153 245 160 407 451 361 649 -34 144 -122 244 -250 282 -46 14 -122 16 -532 16 -491 0 -506 1 -535 39 -22 29 -16 89 12 117 l25 25 602 -3 603 -3 66 -31 c124 -59 177 -123 299 -365 96 -190 139 -263 211 -358 153 -204 362 -365 590 -456 144 -58 241 -76 439 -82 153 -4 188 -2 279 17 562 115 956 521 1083 1115 29 133 31 387 5 518 -86 427 -367 802 -743 990 -95 48 -256 103 -356 122 -99 19 -325 27 -423 15z"/>
  </g>
</svg>
</#macro>
