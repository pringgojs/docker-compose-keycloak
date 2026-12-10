<#--
  login-update-profile.ftl — ubah nama, email, dan nomor HP warga.

  Dibuka aplikasi GO dari Data Diri lewat kc_action=UPDATE_PROFILE
  (AuthService.updateProfile), dan oleh Keycloak sendiri bila profil warga
  belum lengkap saat masuk.

  ⚠️ Kenapa ditulis ulang, bukan base Keycloak: base menaruh tombol "Kirim" dan
  "Batal" berdampingan selebar isinya saja. Di ponsel keduanya menjadi dua
  tombol mungil yang sulit diketuk (terlihat di perangkat 11 Des 2026). Di sini
  keduanya selebar layar dan ditumpuk — pola tombol aplikasi GO, sasaran
  sentuh ≥ 48 px.

  Kolom isian tetap dari user-profile-commons base: kolom mana yang tampil dan
  dapat diubah ditentukan User Profile realm ponorogo-citizen, BUKAN template
  ini. Nomor HP tidak muncul? Atributnya belum ada atau belum dapat diubah
  warga di konfigurasi User Profile.
-->
<#import "template.ftl" as layout>
<#import "user-profile-commons.ftl" as userProfileCommons>
<@layout.registrationLayout displayMessage=messagesPerField.exists('global') displayRequiredFields=true; section>
  <#if section = "header">
    ${msg("loginProfileTitle")}
  <#elseif section = "form">
    <p class="mb-4 text-[12px] leading-relaxed text-zinc-500">${msg("goProfileNote")}</p>

    <form id="kc-update-profile-form" class="${properties.kcFormClass!}" action="${url.loginAction}" method="post">
      <@userProfileCommons.userProfileFormFields/>

      <div id="kc-form-buttons" class="mt-6 flex flex-col gap-2.5">
        <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} w-full min-h-12" type="submit" value="${msg("goProfileSave")}" />
        <#-- Hanya pada aksi yang diminta aplikasi: membatalkan mengembalikan
             warga ke aplikasi tanpa mengubah apa pun. Saat Keycloak sendiri
             yang menuntut profil dilengkapi, tidak ada yang dapat dibatalkan. -->
        <#if isAppInitiatedAction??>
          <button class="${properties.kcButtonClass!} ${properties.kcButtonDefaultClass!} w-full min-h-12" type="submit" name="cancel-aia" value="true" formnovalidate>${msg("doCancel")}</button>
        </#if>
      </div>
    </form>
  </#if>
</@layout.registrationLayout>
