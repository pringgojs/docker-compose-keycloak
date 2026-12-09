<#--
  login-approval.ftl: persetujuan masuk lewat aplikasi Kisara (FR-27, Alur H),
  dirender authenticator "kisara-login-approval" (simashebat-authenticator 2.6.0).
  Tampilan mengikuti mockup layar 35 sampai 35c (T-61).

  loginApproval.state:
    waiting  angka 2 digit + menunggu; memeriksa status tiap 2 detik lewat
             fetch(pollUrl) lalu memuat ulang refreshUrl bila ada hasil.
             Tanpa JavaScript: meta refresh tiap 3 detik ke refreshUrl.
    expired  kirim ulang atau pakai kode authenticator.
    denied   hanya kembali ke awal masuk (FSD FR-27).
  Tombol mengirim login_approval_action=cancel|otp|resend ke url.loginAction.
  ID permintaan TIDAK pernah ada di halaman: hanya di sesi Keycloak.

  Isi blok <#assign> di bawah adalah satu-satunya bagian yang berbeda antar
  theme; sisanya sama di semua theme (kisara, kisara-v2, asn-v2, tema acara).
-->
<#assign laNumberBoxClass = "rounded-2xl border border-slate-200 bg-slate-50 text-slate-900 dark:border-slate-700 dark:bg-slate-950 dark:text-white">
<#assign laTextClass = "text-sm text-slate-600 dark:text-slate-300">
<#assign laMutedClass = "text-sm text-slate-500 dark:text-slate-400">
<#assign laLinkClass = "font-semibold text-ks-accent hover:underline dark:text-teal-300">
<#assign laDeniedClass = "border-red-200 bg-red-50 text-red-700 dark:border-red-900/60 dark:bg-red-950/40 dark:text-red-300">
<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=false; section>
  <#if section = "header">
    <#if loginApproval.state == "expired">${msg("loginApprovalExpiredTitle")}<#elseif loginApproval.state == "denied">${msg("loginApprovalDeniedTitle")}<#else>${msg("loginApprovalWaitingTitle")}</#if>
  <#elseif section = "form">
    <#if loginApproval.state == "waiting">
      <p class="mt-1.5 ${laTextClass}">${msg("loginApprovalWaitingHint")}</p>
      <div class="mt-6 grid h-32 place-items-center ${laNumberBoxClass} font-mono text-7xl font-bold leading-none tracking-wider"
           role="img" aria-label="${msg("loginApprovalNumberLabel", loginApproval.number)}">${loginApproval.number}</div>
      <p class="mt-5 flex items-center justify-center gap-2 ${laMutedClass}" aria-live="polite">
        <svg class="h-4 w-4 animate-spin" viewBox="0 0 24 24" fill="none" aria-hidden="true"><circle cx="12" cy="12" r="9" stroke="currentColor" stroke-opacity=".25" stroke-width="3"/><path d="M21 12a9 9 0 0 0-9-9" stroke="currentColor" stroke-width="3" stroke-linecap="round"/></svg>
        ${msg("loginApprovalWaiting")}
      </p>
      <form action="${url.loginAction}" method="post" class="mt-8 text-center">
        <button type="submit" name="${loginApproval.actionField}" value="cancel" class="cursor-pointer border-0 bg-transparent p-0 text-sm ${laLinkClass}">${msg("loginApprovalTryAnotherWay")}</button>
      </form>
      <div id="ks-login-approval" data-poll-url="${loginApproval.pollUrl}" data-refresh-url="${loginApproval.refreshUrl}" hidden></div>
      <noscript><meta http-equiv="refresh" content="3;url=${loginApproval.refreshUrl}" /></noscript>
      <script>
        (function () {
          var el = document.getElementById('ks-login-approval');
          if (!el) return;
          var pollUrl = el.getAttribute('data-poll-url');
          var refreshUrl = el.getAttribute('data-refresh-url');
          var startedAt = Date.now();
          var failures = 0;
          function reload() { window.location.replace(refreshUrl); }
          function check() {
            if (Date.now() - startedAt > 180000 || !window.fetch) { reload(); return; }
            fetch(pollUrl, { credentials: 'same-origin', cache: 'no-store', headers: { 'Accept': 'application/json' } })
              .then(function (res) { return res.ok ? res.json() : { state: 'done' }; })
              .then(function (data) {
                failures = 0;
                if (data && data.state === 'pending') { setTimeout(check, 2000); } else { reload(); }
              })
              .catch(function () {
                failures += 1;
                if (failures >= 3) { reload(); } else { setTimeout(check, 2000); }
              });
          }
          setTimeout(check, 2000);
        })();
      </script>
    <#elseif loginApproval.state == "expired">
      <p class="mt-1.5 ${laTextClass}">${msg("loginApprovalExpiredHint")}</p>
      <form action="${url.loginAction}" method="post" class="mt-8 flex flex-col gap-3">
        <button type="submit" name="${loginApproval.actionField}" value="resend"
                class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}">${msg("loginApprovalResend")}</button>
        <button type="submit" name="${loginApproval.actionField}" value="otp"
                class="${properties.kcButtonClass!} ${properties.kcButtonDefaultClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}">${msg("loginApprovalUseOtp")}</button>
      </form>
    <#else>
      <div class="${properties.kcAlertClass!} ${laDeniedClass}" role="alert">
        <span class="${properties.kcAlertTitleClass!}">${msg("loginApprovalDenied")}</span>
      </div>
      <p class="mt-4 ${laTextClass}">${msg("loginApprovalDeniedAdvice")}</p>
      <a href="${url.loginRestartFlowUrl}"
         class="mt-6 ${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}">${msg("loginApprovalBackToLogin")}</a>
    </#if>
  </#if>
</@layout.registrationLayout>
