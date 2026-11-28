/*
 * ecosystem.js: perilaku panel "Ekosistem Kisara" (ecosystem.ftl).
 *
 * 1. Muatkan kartu masuk (.ks-fit) dan panel (.eco-fit) ke tinggi layar tanpa
 *    menyembunyikan apa pun. Laptop dengan skala tampilan Windows 125-150%
 *    hanya menyisakan ~550-650 px. Gagal dimuat = kartu tampil ukuran penuh
 *    dan halaman bergulir, tidak pernah rusak.
 * 2. Kartu info layanan: berganti tiap 6 detik, atau mengikuti layanan yang
 *    ditunjuk, diklik, atau dipilih dengan Tab.
 * 3. Fase animasi acak supaya tiap muat ulang tidak terlihat statis.
 * 4. "Kurangi gerakan": semua animasi dan tur otomatis berhenti.
 *
 * Dimuat dengan defer; tidak menyentuh formulir masuk sama sekali.
 */
// Muatkan kartu masuk dan panel ekosistem ke tinggi layar tanpa
// menyembunyikan apa pun: ukur tinggi aslinya, lalu perkecil secukupnya.
// Hanya >= 1024 px; di bawah itu halaman bergulir seperti biasa.
(function () {
  var boxes = document.querySelectorAll('.ks-fit, .eco-fit');
  function fit() {
    boxes.forEach(function (el) {
      el.style.zoom = '';
      if (innerWidth < 1024) return;
      var room = innerHeight - (el.classList.contains('ks-fit') ? 56 : 16);
      var need = el.scrollHeight;
      if (need > room) el.style.zoom = String(Math.max(el.classList.contains('eco-fit') ? 0.82 : 0.7, room / need));
    });
  }
  window.ecoFit = fit;
  fit();
  addEventListener('resize', fit);
  // Ukur ulang setelah font dan gambar selesai dimuat: font tebal Inter
  // dapat memecah satu baris jadi dua dan menambah tinggi panel.
  addEventListener('load', fit);
  if (document.fonts && document.fonts.ready) document.fonts.ready.then(fit);
})();

// Kartu info layanan. Isinya hanya yang sudah benar-benar tersedia;
// status ditulis jujur supaya ASN tidak kecewa saat mencoba.
(function () {
  var SVC = [
    { key: 'mail', icon: 'i-mail', name: 'Kisara Mail', host: 'patra.ponorogo.go.id', status: 'Dibuka bertahap',
      tagline: 'Surel dinas @ponorogo.go.id dalam satu kotak masuk.',
      points: ['Buka surel pribadi dan surel bersama OPD dengan satu akun', 'Bisa dipasang di HP seperti aplikasi', 'Tidak perlu mengingat kata sandi surel lagi'] },
    { key: 'portal', icon: 'i-portal', name: 'Portal ASN', host: 'asn.ponorogo.go.id', status: 'Tersedia',
      tagline: 'Pintu masuk ke aplikasi-aplikasi Pemkab untuk ASN.',
      points: ['Semua aplikasi dinas dalam satu halaman', 'Buka aplikasi tanpa masuk ulang', 'Tersambung lewat menu 9 titik di setiap layanan Kisara'] },
    { key: 'akun', icon: 'i-akun', name: 'Akun Kisara', host: 'asn-account.ponorogo.go.id', status: 'Tersedia',
      tagline: 'Kelola keamanan akun Anda sendiri.',
      points: ['Ganti kata sandi dan pasang passkey', 'Lihat perangkat yang masuk, keluarkan dari jarak jauh', 'Atur pemulihan akun bila lupa kata sandi'] },
    { key: 'ws', icon: 'i-workspace', name: 'Kisara Workspace', host: 'docs.ponorogo.go.id', status: 'Uji coba',
      tagline: 'Dokumen, lembar kerja, presentasi, dan Drive kantor.',
      points: ['Sunting dokumen bersama rekan secara langsung', 'Beri komentar dan tandai rekan dengan @', 'Berkas dinas tersimpan di server Pemkab, bukan Drive pribadi'] },
    { key: 'pdf', icon: 'i-pdf', name: 'Kisara PDF', host: 'pdf.ponorogo.go.id', status: 'Tersedia',
      tagline: 'Olah berkas PDF tanpa mengunggah ke situs luar.',
      points: ['Gabung, pisah, kompres, dan ubah PDF', 'Jadikan hasil pindaian dapat dicari (OCR)', 'Simpan hasil langsung ke Drive Kisara'] }
  ];
  var STATUS = {
    'Tersedia': 'border-emerald-300/40 bg-emerald-400/10 text-emerald-200',
    'Dibuka bertahap': 'border-amber-300/40 bg-amber-400/10 text-amber-200',
    'Uji coba': 'border-sky-300/40 bg-sky-400/10 text-sky-200'
  };
  var body = document.getElementById('eco-info-body');
  if (!body) return;
  var dots = document.getElementById('eco-dots');
  var tiles = document.querySelectorAll('.eco-svc');
  var current = -1, holdUntil = 0;
  var reduce = matchMedia('(prefers-reduced-motion: reduce)').matches;

  SVC.forEach(function (svc, i) {
    var b = document.createElement('button');
    b.type = 'button'; b.className = 'eco-dot'; b.setAttribute('role', 'tab');
    b.setAttribute('aria-label', svc.name);
    b.addEventListener('click', function () { show(i, true); });
    dots.appendChild(b);
  });

  function render(i) {
    var svc = SVC[i];
    document.getElementById('eco-info-icon').innerHTML = '<use href="#' + svc.icon + '" />';
    document.getElementById('eco-info-name').textContent = svc.name;
    document.getElementById('eco-info-host').textContent = svc.host;
    document.getElementById('eco-info-tagline').textContent = svc.tagline;
    var st = document.getElementById('eco-info-status');
    st.textContent = svc.status;
    st.className = 'rounded-full border px-2 py-0.5 text-[11px] font-semibold ' + STATUS[svc.status];
    var ul = document.getElementById('eco-info-points');
    ul.innerHTML = '';
    svc.points.forEach(function (t) {
      var li = document.createElement('li');
      li.className = 'flex gap-2';
      var dot = document.createElement('span');
      dot.setAttribute('aria-hidden', 'true');
      dot.className = 'mt-[7px] h-1.5 w-1.5 shrink-0 rounded-full bg-teal-300';
      var txt = document.createElement('span');
      txt.textContent = t;
      li.appendChild(dot); li.appendChild(txt);
      ul.appendChild(li);
    });
  }

  function show(i, byUser) {
    if (byUser) holdUntil = Date.now() + 15000;
    if (i === current) return;
    current = i;
    tiles.forEach(function (t) { t.classList.toggle('is-active', t.dataset.svc === SVC[i].key); });
    dots.querySelectorAll('.eco-dot').forEach(function (d, j) {
      d.classList.toggle('is-active', j === i);
      d.setAttribute('aria-selected', j === i ? 'true' : 'false');
    });
    if (reduce) { render(i); return; }
    body.classList.add('is-swapping');
    setTimeout(function () { render(i); body.classList.remove('is-swapping'); }, 180);
  }

  tiles.forEach(function (t) {
    var i = SVC.findIndex(function (s) { return s.key === t.dataset.svc; });
    t.addEventListener('mouseenter', function () { show(i, true); });
    t.addEventListener('focus', function () { show(i, true); });
    t.addEventListener('click', function () { show(i, true); });
    t.addEventListener('keydown', function (e) { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); show(i, true); } });
  });

  // Tur otomatis: ganti tiap 6 detik, berhenti 15 detik setelah pengguna
  // memilih sendiri, dan tidak berjalan sama sekali bila "kurangi gerakan".
  show(Math.floor(Math.random() * SVC.length), false);
  render(current); body.classList.remove('is-swapping');
  if (window.ecoFit) window.ecoFit();
  if (!reduce) {
    setInterval(function () {
      if (Date.now() < holdUntil || document.hidden) return;
      show((current + 1) % SVC.length, false);
    }, 6000);
  }
})();

// Animasi SMIL (partikel, gelombang) tidak ikut berhenti oleh CSS
// prefers-reduced-motion, jadi dihentikan di sini.
if (matchMedia('(prefers-reduced-motion: reduce)').matches) {
  document.querySelectorAll('svg').forEach(function (s) { if (s.pauseAnimations) s.pauseAnimations(); });
} else {
  // Mulai dari titik acak, supaya tiap kali dibuka atau dimuat ulang
  // orbit, partikel, dan ubin berada di posisi berbeda, bukan selalu
  // dari keadaan awal yang sama.
  var spin = { 'eco-orbit': 60, 'eco-orbit-rev': 90, 'eco-float': 6, 'eco-twinkle': 4 };
  Object.keys(spin).forEach(function (cls) {
    document.querySelectorAll('.' + cls).forEach(function (el) {
      el.style.animationDelay = (-Math.random() * spin[cls]).toFixed(2) + 's';
    });
  });
  var eco = document.querySelector('aside svg[role="img"]');
  if (eco && eco.setCurrentTime) eco.setCurrentTime(Math.random() * 30);
}
