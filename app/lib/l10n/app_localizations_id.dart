// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Homa VPN';

  @override
  String get slideToConnect => 'Geser untuk menyambung';

  @override
  String get slideToDisconnect => 'Geser untuk memutus';

  @override
  String get navOverview => 'Ringkasan';

  @override
  String get navAccounts => 'Akun';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get stateConnected => 'Terhubung';

  @override
  String get stateConnecting => 'Menghubungkan…';

  @override
  String get stateWaiting => 'Menunggu';

  @override
  String get waitingForAccount =>
      'Tambahkan Firefox Account di halaman Akun untuk terhubung.';

  @override
  String get waitingForEnabledAccount =>
      'Semua akun dinonaktifkan. Aktifkan salah satu di halaman Akun.';

  @override
  String get stateError => 'Error';

  @override
  String get stateUnknown => 'Tidak diketahui';

  @override
  String get restartProxy => 'Mulai ulang proxy';

  @override
  String copied(String value) {
    return '$value disalin';
  }

  @override
  String get activeAccount => 'Akun aktif';

  @override
  String get noActiveAccount => 'Tidak ada akun aktif';

  @override
  String get quotaNotRead => 'Kuota belum dicek';

  @override
  String get unlimited => 'Tanpa batas';

  @override
  String usedOf(String used, String limit) {
    return '$used dari $limit terpakai';
  }

  @override
  String resets(String date) {
    return 'reset $date';
  }

  @override
  String switchAt(int percent) {
    return 'Ganti akun pada $percent%';
  }

  @override
  String get publicIp => 'IP publik';

  @override
  String get testConnection => 'Uji koneksi';

  @override
  String get testing => 'Menguji…';

  @override
  String get testFailed => 'Gagal';

  @override
  String milliseconds(int value) {
    return '$value ms';
  }

  @override
  String get justNow => 'baru saja';

  @override
  String minutesAgo(int n) {
    return '$n menit lalu';
  }

  @override
  String hoursAgo(int n) {
    return '$n jam lalu';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari lalu',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return 'pukul $time';
  }

  @override
  String durationDays(int d, int h) {
    return '${d}h ${h}j';
  }

  @override
  String durationHours(int h, int m) {
    return '${h}j ${m}m';
  }

  @override
  String durationMinutes(int m, int s) {
    return '${m}m ${s}d';
  }

  @override
  String durationSeconds(int s) {
    return '${s}d';
  }

  @override
  String accountsGuide(String size) {
    return 'Setiap Firefox Account punya kuota $size per bulan. Anda bisa menambahkan beberapa akun: saat satu habis, aplikasi otomatis pindah ke akun berikutnya.';
  }

  @override
  String accountsOrderNote(int percent) {
    return 'Sesuai urutan daftar ini: masing-masing sampai $percent%, yang terakhir sampai datanya habis.';
  }

  @override
  String get addAccount => 'Tambah akun';

  @override
  String lowQuotaNotice(String size) {
    return 'Kuota akun ini hampir habis. Tambahkan akun lain untuk mendapat $size lagi.';
  }

  @override
  String get noAccounts => 'Belum ada akun';

  @override
  String get noAccountsHint => 'Tambahkan Firefox Account untuk terhubung.';

  @override
  String get delayTestFailed =>
      'Tidak dapat mengukur jeda server. Periksa internet Anda.';

  @override
  String get createAccountTitle => 'Belum punya Firefox Account?';

  @override
  String get createAccountHint =>
      'Buat gratis di accounts.firefox.com, lalu kembali dan tekan Tambah akun.';

  @override
  String get moveUp => 'Naikkan';

  @override
  String get moveDown => 'Turunkan';

  @override
  String get statusActive => 'Aktif';

  @override
  String get statusReady => 'Siap';

  @override
  String get statusNeedsSignIn => 'Perlu masuk';

  @override
  String get statusReserved => 'Cadangan';

  @override
  String get statusUnavailable => 'Tidak tersedia';

  @override
  String statusUnavailableUntil(String date) {
    return 'Tidak tersedia hingga $date';
  }

  @override
  String get statusDisabled => 'Nonaktif';

  @override
  String get statusEnabled => 'Aktif';

  @override
  String get useNow => 'Gunakan sekarang';

  @override
  String get signInAgain => 'Masuk lagi';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'Akun ini telah memakai $percent% datanya, jadi akun berikutnya mengambil alih.';
  }

  @override
  String get reasonQuotaExhausted =>
      'Kuota bulan ini habis; dipakai lagi setelah reset bulanan.';

  @override
  String get reasonSignInRequired => 'Masuk lagi untuk memakai akun ini.';

  @override
  String get reasonSignInConfirm =>
      'Mozilla meminta konfirmasi masuk: tekan Masuk lagi (hanya perlu kode).';

  @override
  String reasonSignInFailed(String detail) {
    return 'Masuk otomatis gagal ($detail). Masuk lagi.';
  }

  @override
  String reasonSignInWait(String time) {
    return 'Masuk otomatis terakhir segera berhenti berfungsi; percobaan berikutnya pukul $time.';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'Masuk otomatis tidak selesai ($detail); dicoba lagi pukul $time.';
  }

  @override
  String get reasonNotEntitled =>
      'Mozilla menolak akun ini; akan dicoba lagi nanti.';

  @override
  String get more => 'Lainnya';

  @override
  String get refreshQuota => 'Perbarui kuota';

  @override
  String get remove => 'Hapus';

  @override
  String get removeTitle => 'Hapus akun?';

  @override
  String removeBody(String name) {
    return '$name dan data login yang tersimpan akan dihapus dari komputer ini. Anda bisa menambahkannya lagi nanti.';
  }

  @override
  String get unlimitedQuota => 'Kuota tanpa batas';

  @override
  String get signInTitle => 'Masuk';

  @override
  String get signInIntro => 'Masuk dengan Firefox Account.';

  @override
  String get email => 'Email';

  @override
  String get emailInvalid => 'Masukkan email akun';

  @override
  String get password => 'Kata sandi';

  @override
  String get passwordEmpty => 'Masukkan kata sandi';

  @override
  String get show => 'Tampilkan';

  @override
  String get hide => 'Sembunyikan';

  @override
  String get signIn => 'Masuk';

  @override
  String get continueLabel => 'Lanjutkan';

  @override
  String get done => 'Selesai';

  @override
  String get close => 'Tutup';

  @override
  String get noBrowserTitle => 'Tidak ada browser di perangkat ini';

  @override
  String get noBrowserText => 'Buka alamat ini di ponsel atau komputer Anda:';

  @override
  String get cancel => 'Batal';

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String get signingIn => 'Sedang masuk…';

  @override
  String get accountReady => 'Akun siap';

  @override
  String get accountReadyHint => 'Akun ditambahkan di urutan terakhir.';

  @override
  String get captchaLabel => 'Teks pada gambar';

  @override
  String get codeLabel => 'Kode';

  @override
  String get captchaBroken => 'Gambar CAPTCHA tidak dapat ditampilkan.';

  @override
  String stepEmailCode(String email) {
    return 'Mozilla mengirim kode ke $email. Masukkan di sini.';
  }

  @override
  String get stepTotp => 'Masukkan kode dari aplikasi autentikator Anda.';

  @override
  String stepUnblockCode(String email) {
    return 'Mozilla menganggap upaya masuk ini tidak biasa dan mengirim kode buka blokir ke $email. Masukkan di sini.';
  }

  @override
  String get stepCaptcha => 'Ketik teks pada gambar.';

  @override
  String stepEmailLink(String email) {
    return 'Buka tautan konfirmasi yang dikirim Mozilla ke $email. Proses akan berlanjut otomatis.';
  }

  @override
  String get signInFailed => 'Akun tidak ditambahkan.';

  @override
  String get signInCancelled => 'Masuk dibatalkan.';

  @override
  String get signInNoAccount => 'Tidak ada Firefox Account dengan email ini.';

  @override
  String get signInNoAccountHint =>
      'Periksa emailnya, atau buat Firefox Account gratis dengan email ini di situs Mozilla, konfirmasi dari kotak masuk Anda, lalu tambahkan di sini.';

  @override
  String get createAccountButton => 'Buat Firefox Account';

  @override
  String get signInWrongPassword => 'Kata sandi salah.';

  @override
  String get signInNoPassword =>
      'Akun ini tidak punya kata sandi: dibuat dengan masuk lewat Google atau Apple. Atur kata sandi, lalu masuk di sini dengannya.';

  @override
  String get setPasswordButton => 'Atur kata sandi';

  @override
  String get signInTooManyAttempts =>
      'Terlalu banyak percobaan. Tunggu sebentar lalu coba lagi.';

  @override
  String get signInUnblockRejected =>
      'Kode pembuka blokir tidak diterima. Gunakan kode dari email terbaru Mozilla.';

  @override
  String get signInWrongCode =>
      'Kode salah atau kedaluwarsa. Gunakan kode dari email terbaru Mozilla; kode lama tidak berlaku lagi saat kode baru dikirim.';

  @override
  String get signInWrongTotp =>
      'Kode salah. Masukkan kode yang ditampilkan aplikasi autentikator sekarang.';

  @override
  String get signInTooManyCodes =>
      'Terlalu banyak kode salah. Mulai masuk dari awal.';

  @override
  String get signInTimedOut => 'Proses masuk terlalu lama. Mulai lagi.';

  @override
  String get signInNetwork =>
      'Mozilla tidak dapat dihubungi. Periksa internet Anda lalu coba lagi.';

  @override
  String get coreConnecting => 'Menghubungkan ke core…';

  @override
  String get coreLost => 'Koneksi ke core terputus. Mencoba lagi…';

  @override
  String get cantReachCore => 'Tidak dapat terhubung ke core';

  @override
  String get startingCore => 'Memulai core…';

  @override
  String get retry => 'Coba lagi';

  @override
  String errNoCore(String path) {
    return 'Program core tidak ditemukan di samping aplikasi ($path).';
  }

  @override
  String errCoreExited(String detail) {
    return 'Core berhenti: $detail';
  }

  @override
  String get errNotAnswering => 'Core tidak merespons.';

  @override
  String get errRefused =>
      'Core menolak aplikasi; mungkin core ini milik salinan aplikasi lain.';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get sectionGeneral => 'Umum';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSystem => 'Bawaan sistem';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get closeBehavior => 'Saat menutup jendela';

  @override
  String get closeAsk => 'Selalu tanya';

  @override
  String get closeTray => 'Minimalkan ke tray';

  @override
  String get closeQuit => 'Keluar dari aplikasi';

  @override
  String get sectionConnection => 'Koneksi';

  @override
  String get localProxy => 'Proxy lokal';

  @override
  String get systemProxy => 'Proxy sistem';

  @override
  String get sectionRouting => 'Perutean';

  @override
  String get routingDirect => 'Koneksi langsung untuk situs lokal';

  @override
  String get routingDirectHint =>
      'Situs dan IP dari negara yang dipilih tidak lewat VPN, jadi lebih cepat dibuka dan hemat kuota.';

  @override
  String get region => 'Negara';

  @override
  String get regionIr => 'Iran';

  @override
  String get regionCn => 'Tiongkok';

  @override
  String get regionRu => 'Rusia';

  @override
  String get regionAf => 'Afganistan';

  @override
  String get regionTr => 'Turki';

  @override
  String get regionId => 'Indonesia';

  @override
  String get regionBr => 'Brasil';

  @override
  String get regionNone => 'Tidak ada';

  @override
  String get saved => 'Tersimpan';

  @override
  String get dataFolder => 'Folder data';

  @override
  String get openFolder => 'Buka folder';

  @override
  String get unofficialNote =>
      'Klien tidak resmi. Tidak berafiliasi dengan Mozilla.';

  @override
  String get closeTitle => 'Tutup jendela?';

  @override
  String get closeBody =>
      'Saat di tray, VPN tetap terhubung. Keluar akan memutus VPN.';

  @override
  String get rememberChoice => 'Ingat pilihan saya';

  @override
  String get minimizeToTray => 'Minimalkan ke tray';

  @override
  String get quit => 'Keluar';

  @override
  String get trayOpen => 'Buka';

  @override
  String get trayQuit => 'Keluar';

  @override
  String get trayProxyOnly => 'Hanya layanan proxy';

  @override
  String get traySetSystemProxy => 'Atur proxy sistem';

  @override
  String errPortInUse(String port) {
    return 'Port $port dipakai program lain, sehingga aplikasi tidak dapat terhubung ke core.';
  }

  @override
  String proxyPortInUse(String port) {
    return 'Port $port dipakai program lain, sehingga proxy tidak dapat dimulai.';
  }

  @override
  String get changePort => 'Ganti port';

  @override
  String get portDialogTitle => 'Pilih port';

  @override
  String portDialogBody(String port) {
    return 'Port $port sudah dipakai. Berikut port yang masih kosong; Anda juga bisa mengetik port lain.';
  }

  @override
  String get portChangeBody =>
      'Aplikasi terhubung ke port ini. Pilih antara 1024 dan 65535.';

  @override
  String get portLabel => 'Port';

  @override
  String get portInvalid => 'Masukkan port dari 1024 hingga 65535';

  @override
  String get portBusy => 'Port ini juga sedang dipakai';

  @override
  String get portInUse => 'Program lain memakai port ini';

  @override
  String get save => 'Simpan';

  @override
  String get proxyPort => 'Port proxy';

  @override
  String get appPort => 'Port aplikasi';

  @override
  String get welcomeTitle => 'Selamat datang';

  @override
  String get welcomeBody =>
      'Pilih bahasa dan negara Anda. Situs dari negara Anda dibuka langsung tanpa VPN, jadi lebih cepat dan hemat kuota.';

  @override
  String get start => 'Mulai';

  @override
  String routingSuggestTitle(String country) {
    return 'Buka situs $country secara langsung?';
  }

  @override
  String routingSuggestBody(String country) {
    return 'Situs dan IP $country akan dibuka langsung tanpa VPN. Anda bisa mengubahnya di Perutean.';
  }

  @override
  String get yes => 'Ya';

  @override
  String get notNow => 'Nanti saja';

  @override
  String get navServers => 'Server';

  @override
  String get navLogs => 'Log';

  @override
  String get realDelay => 'Ping asli';

  @override
  String get statElapsed => 'Durasi';

  @override
  String get statDown => 'Unduh';

  @override
  String get statUp => 'Unggah';

  @override
  String noticePort(String port) {
    return 'Proxy Mozilla tidak bisa terhubung ke port $port. Hanya port 80, 443, 8080, dan 8443 yang bisa lewat VPN.';
  }

  @override
  String get noticeCommand => 'Jenis koneksi ini tidak didukung oleh VPN.';

  @override
  String noticeTimes(int count, String time) {
    return '$count kali, terakhir $time';
  }

  @override
  String get dismiss => 'Tutup';

  @override
  String get modeRecommended => 'Disarankan';

  @override
  String get modeFastest => 'Tercepat';

  @override
  String get modeRecommendedHint => 'Mozilla memilihkan lokasi untuk Anda.';

  @override
  String get modeFastestHint =>
      'Lokasi dengan ping terendah, dipilih di setiap koneksi.';

  @override
  String get testDelay => 'Uji ping asli';

  @override
  String get testingDelay => 'Mengukur…';

  @override
  String get search => 'Cari';

  @override
  String get noAnswer => 'Tidak merespons';

  @override
  String testedAgo(String ago) {
    return 'Diuji $ago';
  }

  @override
  String delaySummary(int answered, int total) {
    return '$answered dari $total merespons';
  }

  @override
  String get noServers =>
      'Belum ada server. Server akan muncul setelah core terhubung ke Mozilla.';

  @override
  String get levelAll => 'Semua';

  @override
  String get filter => 'Filter';

  @override
  String get follow => 'Gulir otomatis';

  @override
  String get clear => 'Bersihkan';

  @override
  String get copyAll => 'Salin';

  @override
  String get logsCopied => 'Log disalin';

  @override
  String get noLogs => 'Belum ada baris log.';

  @override
  String get logsCoreOff =>
      'Inti tidak menjawab — lognya hanya hidup selama terowongan berdiri. Baris-baris terakhir sesi ditampilkan.';

  @override
  String get logsShare => 'Bagikan';

  @override
  String get sectionAccounts => 'Ganti akun otomatis';

  @override
  String get switchThreshold => 'Ganti akun pada';

  @override
  String get switchThresholdHint =>
      'Pindah ke akun berikutnya saat kuota sudah terpakai sebanyak ini.';

  @override
  String get signInMethod => 'Metode masuk';

  @override
  String get signInMethodBrowser => 'Masuk lewat peramban';

  @override
  String get signInMethodApi => 'Masuk langsung';

  @override
  String get browserSignInBroken => 'Halaman masuk tidak dapat dibuka.';

  @override
  String get browserSignInBlocked =>
      'Mozilla tidak menyelesaikan langkah terakhir untuk menambahkan akun (HTTP 406).';

  @override
  String get browserSignInFallback => 'Masuk dengan email dan kata sandi';

  @override
  String get backupExport => 'Simpan cadangan';

  @override
  String get backupImport => 'Impor cadangan';

  @override
  String backupSaved(String name) {
    return 'Tersimpan: $name';
  }

  @override
  String get backupImportTitle => 'Tambahkan akun-akun ini?';

  @override
  String get backupAccountExists =>
      'Sudah ada; info masuknya diambil dari file';

  @override
  String get backupImportAction => 'Tambah';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count akun ditambahkan',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'Server DNS';

  @override
  String get dnsSystem => 'Sistem';

  @override
  String get dnsAuto => 'Otomatis (Cloudflare, Google, Quad9)';

  @override
  String get dnsCustom => 'Kustom';

  @override
  String get dnsCustomHint =>
      'Satu per baris: https://…/dns-query, tls://…, atau alamat IP.';

  @override
  String get dnsFallback => 'Gunakan DNS sistem sebagai cadangan';

  @override
  String get testDns => 'Uji DNS';

  @override
  String get transport => 'Protokol';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'Versi IP';

  @override
  String get ipVersionAuto => 'Otomatis (IPv4 dulu, lalu IPv6)';

  @override
  String get ipVersionDual => 'Keduanya sekaligus (dual-stack)';

  @override
  String get ipVersionV6First => 'IPv6 dulu, lalu IPv4';

  @override
  String get ipVersionV4 => 'Hanya IPv4';

  @override
  String get ipVersionV6 => 'Hanya IPv6';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint =>
      'Ukuran paket antarmuka VPN, 1280 hingga 9000. Kosong: otomatis.';

  @override
  String get tunMtuInvalid => 'Angka dari 1280 hingga 9000, atau kosong';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'Langsung';

  @override
  String get directRulesHint =>
      'Situs dan alamat dalam daftar ini dibuka tanpa VPN, langsung lewat internet Anda sendiri. Aturan negara yang dipilih sudah ada di sini: tambah, ubah, atau hapus baris. Memilih negara lain menggantinya dengan aturan negara itu.';

  @override
  String get restoreRegionRules => 'Pulihkan aturan negara';

  @override
  String get blockRules => 'Blokir';

  @override
  String get blockRulesHint =>
      'Situs dan alamat dalam daftar ini tidak bisa dibuka sama sekali, baik langsung maupun lewat VPN: untuk iklan atau situs yang tidak pernah ingin Anda buka.';

  @override
  String get rulesTitle => 'Aturan';

  @override
  String get ruleSyntaxTitle => 'Cara menulis aturan';

  @override
  String get resolveDomains => 'Terapkan aturan IP ke domain';

  @override
  String get routingLists => 'File geo';

  @override
  String get listSource => 'Sumber daftar';

  @override
  String get listSourceCustom => 'Diatur manual';

  @override
  String listsUpdatedAgo(String ago) {
    return 'Diperbarui $ago';
  }

  @override
  String get updateLists => 'Perbarui file geo';

  @override
  String get listsUpdated => 'File geo telah diperbarui.';

  @override
  String get testDestination => 'Uji tujuan';

  @override
  String get destinationHint => 'Domain, alamat IP, atau URL';

  @override
  String get check => 'Periksa';

  @override
  String get routeDirect => 'Langsung';

  @override
  String get routeProxy => 'Melalui VPN';

  @override
  String get routeBlock => 'Diblokir';

  @override
  String ruleMatched(String rule) {
    return 'Aturan: $rule';
  }

  @override
  String get portRefusedNote =>
      'Proxy Mozilla tidak bisa terhubung ke port ini.';

  @override
  String get sectionAdvanced => 'Lanjutan';

  @override
  String get tlsFragment => 'Fragmentasi TLS';

  @override
  String get tlsFragmentOff => 'Nonaktif';

  @override
  String get tlsFragmentFirstByte => 'Byte pertama';

  @override
  String get tlsFragmentSni => 'Nama server (SNI)';

  @override
  String get tlsFragmentFirstByteHint =>
      'Memisahkan header TLS pada byte pertama (0x16)';

  @override
  String get tlsFragmentSniHint =>
      'Membagi nama server (SNI) ke beberapa paket TCP';

  @override
  String get tlsFragmentRecord => 'Rekaman TLS';

  @override
  String get tlsFragmentRecordHint =>
      'Membagi nama server (SNI) ke dua rekaman TLS';

  @override
  String get tlsFragmentOffHint => 'Koneksi TLS biasa';

  @override
  String get sectionBypass => 'Jika Mozilla diblokir';

  @override
  String get sharedRelay => 'Relai bersama';

  @override
  String get sharedRelayHint =>
      'Gunakan relai bersama aplikasi jika Mozilla memblokir wilayah Anda. Relai pribadi yang aktif diprioritaskan.';

  @override
  String get personalRelay => 'Relai pribadi';

  @override
  String get apiRelay => 'Server relay';

  @override
  String get apiRelayUse => 'Gunakan server relay';

  @override
  String get apiRelayHint =>
      'Cloudflare Worker milik Anda, atau relay.php di hosting Anda sendiri.\nHanya dipakai saat Mozilla tidak menjawab langsung: proses masuk, akun, dan daftar server melewatinya, bukan lalu lintas VPN.';

  @override
  String get upstreamProxy => 'Proxy upstream';

  @override
  String get upstreamProxyOn => 'Proxy upstream aktif';

  @override
  String get upstreamProxyAddress => 'Alamat proxy';

  @override
  String get upstreamProxyPort => 'Port';

  @override
  String get upstreamProxyHint =>
      'Koneksi ke Mozilla melewati proxy ini, untuk jaringan yang memblokir atau memperlambat Mozilla.\nJika proxy berjalan di perangkat ini, keluarkan dari VPN.';

  @override
  String get upstreamProxyInvalid =>
      'Masukkan alamat proxy, misalnya 127.0.0.1.';

  @override
  String get upstreamProxyInvalidPort => 'Masukkan port dari 1 sampai 65535.';

  @override
  String get upstreamProxyOwn =>
      'Itu proxy milik aplikasi ini. Masukkan yang lain.';

  @override
  String get apiRelayInvalid => 'Harus berupa alamat https://.';

  @override
  String get listenAddress => 'Akses proxy';

  @override
  String get listenLocal => '127.0.0.1 · hanya perangkat ini';

  @override
  String get listenAll => '0.0.0.0 · semua jaringan (LAN)';

  @override
  String get proxyUsername => 'Nama pengguna proxy';

  @override
  String get proxyPassword => 'Kata sandi proxy';

  @override
  String get proxyLoginHint =>
      'Aplikasi harus login dengan data ini. Kosongkan keduanya jika tidak perlu login.';

  @override
  String get loginBothOrNone => 'Isi keduanya, atau biarkan keduanya kosong.';

  @override
  String get proxyLogin => 'Login proxy';

  @override
  String get idleSleep => 'Tidur jika tidak aktif selama';

  @override
  String get sleepNever => 'Tidak pernah';

  @override
  String sleepMinutes(int count) {
    return '$count menit';
  }

  @override
  String get sleepHour => '1 jam';

  @override
  String get showPublicIp => 'Tampilkan IP publik';

  @override
  String get hapticFeedback => 'Getar saat koneksi berubah';

  @override
  String get keepScreenOn => 'Biarkan layar tetap menyala saat terhubung';

  @override
  String get showTraffic => 'Tampilkan lalu lintas langsung di halaman utama';

  @override
  String get speedInNotification => 'Tampilkan kecepatan di notifikasi';

  @override
  String get liveTraffic => 'Kecepatan saat ini';

  @override
  String get totalTraffic => 'Total lalu lintas';

  @override
  String get verboseLogs => 'Log terperinci';

  @override
  String get webDashboard => 'Dasbor web';

  @override
  String get webDashboardOpen => 'Buka';

  @override
  String get webDashboardHint => 'Pengaturan lanjutan dan alat lainnya';

  @override
  String numberInvalid(int min, int max) {
    return 'Masukkan angka dari $min hingga $max';
  }

  @override
  String get notifySwitchedTitle => 'Akun diganti';

  @override
  String notifySwitchedBody(String name) {
    return 'Sekarang menggunakan $name.';
  }

  @override
  String get notifySignInTitle => 'Perlu masuk';

  @override
  String get notifySignInBody =>
      'Sebuah akun harus masuk lagi di halaman Akun.';

  @override
  String get navAbout => 'Tentang';

  @override
  String get appVersionLabel => 'Versi aplikasi';

  @override
  String get coreVersionLabel => 'Versi core';

  @override
  String get checkUpdates => 'Periksa pembaruan';

  @override
  String get checkingUpdates => 'Memeriksa…';

  @override
  String get upToDate => 'Anda memiliki versi terbaru.';

  @override
  String updateAvailable(String version) {
    return 'Versi $version tersedia.';
  }

  @override
  String updateRequired(String version) {
    return 'Perbarui ke versi $version. Pembaruan ini diperlukan.';
  }

  @override
  String get download => 'Unduh';

  @override
  String updateCheckFailed(String error) {
    return 'Tidak dapat memeriksa pembaruan: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'Tidak dapat menghubungi GitHub. Periksa koneksi internet Anda lalu coba lagi.';

  @override
  String get updateNow => 'Perbarui';

  @override
  String updateDownloading(String version) {
    return 'Mengunduh versi $version…';
  }

  @override
  String updateReady(String version) {
    return 'Versi $version siap dipasang.';
  }

  @override
  String updateInstalling(String version) {
    return 'Memasang versi $version. Aplikasi akan tertutup lalu terbuka lagi.';
  }

  @override
  String updateFailed(String version) {
    return 'Gagal memperbarui ke versi $version.';
  }

  @override
  String updateDone(String version) {
    return 'Diperbarui ke versi $version.';
  }

  @override
  String updateRolledBack(String version) {
    return 'Pembaruan ke versi $version tidak selesai, jadi aplikasi kembali ke versi sebelumnya.';
  }

  @override
  String get repoNotSet => 'Repositori GitHub belum diatur.';

  @override
  String get sourceCode => 'Kode sumber';

  @override
  String get tapToConnect => 'Klik untuk terhubung';

  @override
  String get tapToDisconnect => 'Klik untuk memutus koneksi';

  @override
  String get startOnBoot => 'Mulai saat sistem menyala';

  @override
  String get connectOnStartup => 'Sambungkan saat sistem menyala';

  @override
  String get proxyServiceActive => 'Layanan proxy aktif';

  @override
  String get navHome => 'Beranda';

  @override
  String get groupApp => 'Aplikasi';

  @override
  String get groupNetwork => 'Jaringan';

  @override
  String get stateOff => 'Tidak terhubung';

  @override
  String get tapToConnectPhone => 'Ketuk untuk terhubung';

  @override
  String get tapToDisconnectPhone => 'Ketuk untuk memutus koneksi';

  @override
  String get tapToConnectTv => 'Tekan OK untuk terhubung';

  @override
  String get tapToDisconnectTv => 'Tekan OK untuk memutus koneksi';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => 'Lokasi yang disarankan';

  @override
  String dataLeftOf(String limit) {
    return 'dari $limit';
  }

  @override
  String get homeLocation => 'Lokasi';

  @override
  String get connectedTo => 'Terhubung ke';

  @override
  String get vpnNotAllowed =>
      'VPN memerlukan izin Anda. Ketuk tombol lagi dan izinkan.';

  @override
  String get dataUsedTitle => 'Data terpakai';

  @override
  String get bypassApps => 'Proxy per aplikasi';

  @override
  String get connectRetrying => 'Tidak dapat terhubung. Periksa internet Anda.';

  @override
  String get failUnreachable =>
      'Tidak dapat menjangkau server Mozilla. Coba koneksi internet lain.';

  @override
  String get failUpstreamProxy =>
      'Tidak dapat menjangkau Mozilla melalui proxy upstream. Pastikan proxy berjalan.';

  @override
  String get failInsideVpn =>
      'Internet ini sudah melewati VPN. Matikan VPN tersebut.';

  @override
  String get failRefused =>
      'Server Mozilla menolak koneksi. Coba lagi dalam beberapa menit.';

  @override
  String get failLocationRefused =>
      'Negara ini tidak terbuka untuk akun Anda. Pilih negara lain.';

  @override
  String get useRecommendedLocation => 'Gunakan lokasi yang disarankan';

  @override
  String exitMismatch(String exit, String chosen) {
    return 'Anda memilih $chosen, tetapi IP Anda berada di $exit.';
  }

  @override
  String get failSignIn =>
      'Sesi masuk akun ini sudah kedaluwarsa. Masuk lagi di halaman Akun.';

  @override
  String get failQuota => 'Kuota bulan ini habis. Tambahkan akun lain.';

  @override
  String get failNotEntitled =>
      'Mozilla tidak mengizinkan akun ini memakai VPN. Tambahkan akun lain.';

  @override
  String get failRegion =>
      'Mozilla tidak menyediakan layanannya di negara Anda.';

  @override
  String get failServer =>
      'Layanan Mozilla sedang bermasalah sementara. Aplikasi akan mencoba lagi sendiri.';

  @override
  String get failNoAccount => 'Tidak ada akun yang siap. Buka halaman Akun.';

  @override
  String get failTestSite =>
      'Terhubung ke server, tetapi situs tidak terbuka. Coba negara lain.';

  @override
  String get failOther => 'Tidak dapat terhubung. Coba lagi.';

  @override
  String get failNoInternet =>
      'Tidak ada internet. Periksa Wi-Fi atau data seluler.';

  @override
  String get waitingForNetwork => 'Menunggu koneksi internet…';

  @override
  String proxyStartFailed(String port) {
    return 'Proxy tidak dapat dimulai di port $port. Pilih port lain.';
  }

  @override
  String get connectionSettings => 'Pengaturan koneksi';

  @override
  String get appModeExclude => 'Kecualikan aplikasi terpilih';

  @override
  String get appModeInclude => 'Hanya aplikasi terpilih';

  @override
  String get appModeExcludeHint =>
      'Aplikasi terpilih terhubung langsung, tidak lewat VPN; misalnya aplikasi bank yang menolak IP luar negeri.';

  @override
  String get appModeIncludeHint =>
      'Hanya aplikasi terpilih yang lewat VPN; aplikasi lain terhubung langsung.';

  @override
  String fromRegionList(String region) {
    return 'Disarankan: ada di daftar $region';
  }

  @override
  String get modeProxy => 'Proxy';

  @override
  String get connectionMode => 'Mode koneksi';

  @override
  String get modeProxyHint =>
      'Hanya aplikasi yang diatur memakai proxy yang lewat proxy.';

  @override
  String get modeSystemProxyHint =>
      'Windows dan sebagian besar aplikasi lewat proxy.';

  @override
  String get modeSystemProxyHintOther =>
      'Browser dan sebagian besar aplikasi lewat proxy.';

  @override
  String get suggestedApps => 'Aplikasi yang disarankan';

  @override
  String get showSystemApps => 'Tampilkan aplikasi sistem';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikasi yang disarankan dipilih',
      one: '1 aplikasi yang disarankan dipilih',
      zero: 'Aplikasi yang disarankan sudah dipilih',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'Otomatis';

  @override
  String get locationsSection => 'Lokasi';

  @override
  String get dnsSummaryOk => 'DNS terenkripsi berfungsi';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nama tidak dapat di-resolve',
      one: '1 nama tidak dapat di-resolve',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return 'melalui $server';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'DNS jaringan Anda menjawab $count nama dengan alamat pemblokiran. Aplikasi ini tidak memakai jawaban tersebut.',
      one: 'DNS jaringan Anda menjawab 1 nama dengan alamat pemblokiran. Aplikasi ini tidak memakai jawaban tersebut.',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'Jawaban:';

  @override
  String get dnsNetworkAnswer => 'DNS jaringan:';

  @override
  String get dnsFiltered => 'diblokir';

  @override
  String get rulesSyntaxTitle => 'Satu aturan per baris';

  @override
  String get ruleDomain => 'Situs dan subdomainnya';

  @override
  String get ruleFull => 'Persis nama ini';

  @override
  String get ruleKeyword => 'Nama yang mengandung kata ini';

  @override
  String get ruleGeosite => 'Situs dari sebuah tag di file geo';

  @override
  String get ruleGeoip => 'Alamat dari sebuah negara di file geo';

  @override
  String get ruleIp => 'Alamat atau jaringan';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'Hanya proxy';

  @override
  String get noNetwork =>
      'Tidak ada koneksi internet. Nyalakan Wi-Fi atau data seluler.';

  @override
  String get blockAds => 'Blokir iklan';

  @override
  String systemProxyTakenBy(String address) {
    return 'Program lain mengubah proxy sistem ke $address, jadi lalu lintas tidak melewati VPN.';
  }

  @override
  String get systemProxyTakenOff =>
      'Program lain mematikan proxy sistem, jadi lalu lintas tidak melewati VPN.';

  @override
  String get setSystemProxyAgain => 'Atur lagi';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return 'Semua lalu lintas $os lewat VPN.';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting => 'Menunggu izin untuk memasang layanan TUN…';

  @override
  String get tunInstallCancelled =>
      'Mode TUN memerlukan izin administrator sekali. Izin tidak diberikan, jadi mode tidak berubah.';

  @override
  String tunInstallFailed(String error) {
    return 'Tidak dapat memasang layanan TUN: $error';
  }

  @override
  String get tunStarting => 'Menyalakan mode TUN…';

  @override
  String get tunFailed => 'Mode TUN tidak dapat menyala. Mencoba lagi…';

  @override
  String get tunLost => 'Mode TUN berhenti tiba-tiba. Mencoba lagi…';

  @override
  String get tunNotRunning => 'Layanan TUN tidak berjalan. Mencoba lagi…';

  @override
  String get tunMissing => 'Layanan TUN belum dipasang.';

  @override
  String get tunOutdated =>
      'Layanan TUN lebih lama dari aplikasi ini. Pasang lagi untuk memakai mode TUN.';

  @override
  String get tunAppOutdated =>
      'Layanan TUN lebih baru dari aplikasi ini. Perbarui aplikasi untuk memakai mode TUN.';

  @override
  String get tunBusy => 'Salinan lain Homa VPN sedang memakai mode TUN.';

  @override
  String get tunNoDriver =>
      'Driver TUN sistem tidak tersedia. Mulai ulang komputer lalu coba lagi.';

  @override
  String get tunInstall => 'Pasang';

  @override
  String get tunInstallAgain => 'Pasang lagi';

  @override
  String get trayTunMode => 'Mode TUN (semua aplikasi)';

  @override
  String get removeTunService => 'Hapus layanan TUN';

  @override
  String get removeTunServiceHint =>
      'Menghapus layanan sistem yang dipakai mode TUN. Memilih TUN lagi akan memasangnya kembali.';

  @override
  String get tunServiceRemoved => 'Layanan TUN telah dihapus.';

  @override
  String get tunInstallPrompt =>
      'Homa VPN ingin memasang layanan untuk mode TUN.';

  @override
  String get tunRemovePrompt => 'Homa VPN ingin menghapus layanan mode TUN.';

  @override
  String tunRemoveFailed(String error) {
    return 'Tidak dapat menghapus layanan TUN: $error';
  }

  @override
  String get sectionTun => 'Pengaturan TUN';

  @override
  String get tunPrograms => 'Program yang melewati VPN';

  @override
  String get tunProgramsHint =>
      'Terhubung langsung, tidak lewat Mozilla. Hanya untuk program yang berfungsi tanpa VPN.';

  @override
  String get tunProgramsEmpty => 'Belum ada program.';

  @override
  String get addProgram => 'Tambah program';

  @override
  String get programFiles => 'Program';

  @override
  String get tunProgramAll => 'Semua lalu lintas';

  @override
  String get tunProgramAllHint => 'Seluruh program terhubung langsung.';

  @override
  String get tunProgramUdp => 'Hanya UDP';

  @override
  String get tunProgramUdpHint =>
      'Hanya UDP-nya yang terhubung langsung; sisanya lewat VPN.';

  @override
  String get udpNoticeSetting => 'Pemberitahuan UDP yang diblokir';

  @override
  String udpNoticeBody(String program) {
    return 'Lalu lintas UDP $program tidak lewat VPN.';
  }

  @override
  String get dontShowAgain => 'Jangan tampilkan lagi';

  @override
  String get addRunningProgram => 'Dari program yang berjalan';

  @override
  String get addProgramFile => 'Pilih file…';

  @override
  String get addProgramName => 'Ketik nama…';

  @override
  String get programNameHint =>
      'Nama file program, misalnya steam.exe; * berarti teks apa saja (steam* adalah semua program Steam).';

  @override
  String get runningProgramsEmpty => 'Tidak ada program lain yang berjalan.';

  @override
  String get tabLog => 'Log';

  @override
  String get tabConnections => 'Koneksi';

  @override
  String get connectionsEmpty => 'Belum ada koneksi.';

  @override
  String connectionsOpen(int count) {
    return '$count terbuka';
  }

  @override
  String get connTime => 'Waktu';

  @override
  String get connRoute => 'Aturan';

  @override
  String get connDestination => 'Tujuan';

  @override
  String get connInbound => 'Masuk';

  @override
  String get connProtocol => 'Protokol';

  @override
  String get connColumns => 'Kolom';

  @override
  String get connTraffic => 'Lalu lintas';

  @override
  String get connDuration => 'Durasi';

  @override
  String get connRouteVpn => 'Proxy';

  @override
  String get connRouteDirect => 'Langsung';

  @override
  String get connRouteBlocked => 'Diblokir';

  @override
  String get connRoutePort => 'Port ditolak';

  @override
  String get connRouteFailed => 'Gagal';

  @override
  String get testRelay => 'Uji kesehatan relai';

  @override
  String get relayTestTitle => 'Uji kesehatan relai';

  @override
  String get relayTestHint =>
      'Hanya memeriksa relai. Tidak mengirim permintaan Mozilla atau informasi akun.';

  @override
  String get relayTestPassed => 'Relai siap';

  @override
  String get relayTestFailed => 'Kesehatan relai tidak dapat dipastikan';

  @override
  String get relayTestCopy => 'Salin laporan';

  @override
  String get relayTestInterrupted =>
      'Pengujian berakhir sebelum hasil lengkap diterima.';

  @override
  String get searchLocations => 'Cari lokasi';

  @override
  String locationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lokasi',
    );
    return '$_temp0';
  }

  @override
  String get autoInstallApk => 'Pembaruan otomatis';

  @override
  String get autoInstallApkHint =>
      'Versi baru diunduh sendiri; penginstal bertanya sebelum memasang.';

  @override
  String get installNow => 'Pasang';

  @override
  String get updateAllowInstall =>
      'Untuk memasang pembaruan, izinkan aplikasi ini memasang aplikasi.';

  @override
  String get allowInstall => 'Izinkan';

  @override
  String get noResults => 'Tidak ada lokasi yang cocok dengan pencarian.';

  @override
  String get accentColor => 'Warna aksen';

  @override
  String get accentMono => 'Monokrom (bawaan)';

  @override
  String get accentCustom => 'Warna khusus';

  @override
  String get accentEmber => 'Bara';

  @override
  String get accentGold => 'Emas';

  @override
  String get accentEmerald => 'Zamrud';

  @override
  String get accentSapphire => 'Safir';

  @override
  String get accentAmethyst => 'Ametis';

  @override
  String get accentRose => 'Mawar';

  @override
  String get autoReconnect => 'Sambung ulang otomatis';

  @override
  String get autoReconnectHint =>
      'Menyambung kembali dengan sendirinya saat koneksi terputus tanpa perintah Anda.';

  @override
  String get androidOnlyHint => 'Hanya di ponsel.';

  @override
  String get idleDisconnect => 'Putuskan saat senggang';

  @override
  String get idleDisconnectHint =>
      'Mengakhiri sesi ketika tidak ada lalu lintas untuk sementara.';

  @override
  String get idleTimeout => 'Tenggang senggang';

  @override
  String get minutes5 => '5 menit';

  @override
  String get minutes10 => '10 menit';

  @override
  String get minutes15 => '15 menit';

  @override
  String get minutes30 => '30 menit';

  @override
  String get minutes60 => '1 jam';

  @override
  String get dataLimit => 'Batas data sesi';

  @override
  String get dataLimitHint =>
      'Mengakhiri sesi ketika lalu lintasnya mencapai batas.';

  @override
  String get dataLimitAmount => 'Batas';

  @override
  String get dataLimitClose => 'Mendekati batas data';

  @override
  String dataLimitCloseHint(int percent) {
    return '${percent}% batas data terpakai — sesi berhenti sendiri saat penuh';
  }

  @override
  String get pausedTitle => 'Terowongan dijeda';

  @override
  String pausedResumeHint(String duration) {
    return 'Menyambung kembali dalam ${duration}';
  }

  @override
  String get pauseHint => 'Memutuskan sekarang dan menyambung kembali saat jeda berakhir';

  @override
  String pauseMinutes(int minutes) {
    return '${minutes} mnt';
  }

  @override
  String get pauseTitle => 'Jeda terowongan';

  @override
  String get resumeNow => 'Sambungkan sekarang';

  @override
  String get mb256 => '256 MB';

  @override
  String get mb512 => '512 MB';

  @override
  String get mb1024 => '1 GB';

  @override
  String get mb2048 => '2 GB';

  @override
  String get mb5120 => '5 GB';

  @override
  String get mb10240 => '10 GB';

  @override
  String autoStoppedIdle(int minutes) {
    return 'Tidak ada lalu lintas selama $minutes menit, koneksi diputus.';
  }

  @override
  String autoStoppedData(int mb) {
    return 'Sesi mencapai batas datanya $mb MB, koneksi diputus.';
  }

  @override
  String get protection => 'Perlindungan';

  @override
  String get killSwitch => 'Kill Switch';

  @override
  String get killSwitchHint =>
      'Jika VPN terputus, lalu lintas ditahan — tanpa kebocoran — sampai tersambung ulang.';

  @override
  String get alwaysOnVpn => 'VPN selalu aktif';

  @override
  String get alwaysOnVpnHint =>
      'Pengaman bawaan Android: tanpa VPN tidak ada koneksi lewat.';

  @override
  String get floatingIsland => 'Pulau mengambang';

  @override
  String get floatingIslandHint =>
      'Menampilkan status koneksi di atas aplikasi lain saat Anda keluar dari aplikasi.';

  @override
  String whatsNewTitle(String version) {
    return 'Yang baru di versi $version';
  }

  @override
  String get whatsNewContinue => 'Mengerti';

  @override
  String get whatsNewMenu => 'Yang baru';

  @override
  String get whatsNewView => 'Lihat lagi';

  @override
  String get updateServers => 'Perbarui server';

  @override
  String get updatingServers => 'Memperbarui…';

  @override
  String serversUpdated(int count) {
    return '$count lokasi dari daftar resmi Mozilla';
  }

  @override
  String get serversUpdateFailed =>
      'Daftar server tidak dapat diperbarui; daftar sebelumnya dipertahankan.';

  @override
  String get smartPickTitle => 'Tercepat saat ini';

  @override
  String get smartPickUse => 'Pakai';

  @override
  String get connectAtBoot => 'Sambungkan setelah telepon menyala';

  @override
  String get connectAtBootHint =>
      'Menyambung sendiri saat telepon dinyalakan, jika izin VPN sudah diberikan.';

  @override
  String get gamingProfile => 'Profil gaming';

  @override
  String get gamingProfileHint =>
      'Menampilkan jeda dan kualitas koneksi secara langsung; berpasangan dengan server terukur tercepat.';

  @override
  String get diagnosticsRun => 'Jalankan diagnostik';

  @override
  String get diagnosticsHint =>
      'Koneksi, DNS, dan terowongan, diperiksa satu ketukan';

  @override
  String get diagnosticsTunnel => 'Terowongan';

  @override
  String get diagnosticsTunnelUp => 'Aktif dan membawa lalu lintas';

  @override
  String get diagnosticsTunnelDown => 'Mati';

  @override
  String get diagnosticsExit => 'Negara keluar';

  @override
  String get diagnosticsMismatch => 'Keluaran berbeda dari pilihan';

  @override
  String get diagnosticsConnection => 'Uji koneksi';

  @override
  String get diagnosticsPassed => 'Lulus';

  @override
  String get diagnosticsFailed => 'Gagal';

  @override
  String get diagnosticsDnsFiltered => 'Jawaban diblokir atau disaring';

  @override
  String get diagnosticsDnsOk => 'Menjawab';

  @override
  String get diagnosticsPrivacy =>
      'Tidak ada yang disimpan di sini; hasil tinggal di jendela ini dan di log milik inti.';

  @override
  String get diagnosticsAgain => 'Jalankan lagi';

  @override
  String get whatsNewAdded => 'Baru';

  @override
  String get whatsNewImproved => 'Ditingkatkan';

  @override
  String get whatsNewFixed => 'Diperbaiki';

  @override
  String get wnWheelImproved =>
      'Roda negara digambar ulang: bendera terpilih tampil lebih besar dalam bingkai kaca dengan kilau halus dan halo cahaya lembut di belakangnya, bendera lain tampak lebih kecil dengan kedalaman, dan nama di bawahnya datang dengan geseran.';

  @override
  String get wnLiveImproved =>
      'Saat terhubung, notifikasi meminta Android 16 untuk mempromosikannya sebagai Live Update, seperti implementasi referensi; durasi terus menghitung, kecepatan tetap berjalan.';

  @override
  String get wnL10nFixed =>
      'Halaman ini kini berbicara dalam bahasa aplikasi — semua lima belas bahasanya, bukan hanya bahasa Inggris.';

  @override
  String get wnMarkFixed =>
      'Lambang Mozilla tampil bersih di petaknya, membulat seperti bendera.';

  @override
  String get designTitle => 'Desain halaman utama';

  @override
  String get designHint => 'Bagaimana halaman utama disusun';

  @override
  String get designWheel => 'Roda';

  @override
  String get designWheelDesc => 'Bendera pada roda kacanya, tombol di bawah';

  @override
  String get designBento => 'Bento';

  @override
  String get designBentoDesc =>
      'Desain khas kotak bento: bendera di papan ubinnya, ubin sambungan, angka dan lokasi sebagai ubin satu kotak hangat';

  @override
  String get designPixel => 'Material You';

  @override
  String get designPixelDesc =>
      'Material You: permukaan tonal, kartu besar terisi, bilah indikator pil dan judul besar — suara Android sendiri';

  @override
  String get notifFlag => 'Bendera negara di notifikasi';

  @override
  String get notifFlagHint => 'Bendera negaranya sendiri di samping namanya';

  @override
  String get wnDesignAdded =>
      'Pengaturan desain halaman utama: roda, ubin, atau kartu ringkas';

  @override
  String get wnMapAdded =>
      'Peta dunia vektor sungguhan di belakang halaman utama, negara pilihan menyala';

  @override
  String get wnWheelAdded =>
      'Roda bendera digambar ulang: kaca lebih dalam, gerak lebih halus';

  @override
  String get wnFlagNotifAdded =>
      'Notifikasi dapat menampilkan bendera SVG negara, dan bisa dimatikan';

  @override
  String get wnColorRemoved =>
      'Halaman warna kustom dihapus; daftar aksen tetap menyimpan kode HEX';

  @override
  String get whatsNewRemoved => 'Dihapus';

  @override
  String get wnCrashFixed =>
      'Aplikasi tidak lagi berhenti sendiri di ponsel Android 16: notifikasi meminta sesuatu yang belum dimiliki ponsel.';

  @override
  String get wnFlagArtFixed =>
      'Aplikasi tidak lagi mengeluarkan dirinya saat dibuka: gambar bendera notifikasi menjawab dengan nilai yang ditolak sistem.';

  @override
  String get statSession => 'Sesi';

  @override
  String get copiedToClipboard => 'Disalin ke papan klip';

  @override
  String get wnTotalsAdded =>
      'Beranda menampilkan total yang dipindahkan sesi, dan satu ketukan menyalin IP publik.';

  @override
  String get wnPolishImproved =>
      'Roda bendera dan halaman server lebih rapi; teks ringkas, dan terowong Android memuat lalu lintas dengan kecepatan lebih tinggi.';

  @override
  String get valueSmart => 'Pintar';

  @override
  String get wnSmartAdded =>
      'Koneksi pintar: MTU, protokol, dan versi IP mengikuti jaringan, dipilih dari jawaban nyata demi kecepatan.';

  @override
  String get wnToastAdded =>
      'Konfirmasi kini datang sebagai catatan lembut bergaya iOS, dengan tanda yang menggambar dirinya sendiri.';

  @override
  String get wnFlagsImproved =>
      'Roda bendera tampil bersih: tidak ada bendera terpotong di tepi layar, bendera tampil utuh, dan pilihan mendarat dengan pegas lembut.';

  @override
  String get wnMapImproved =>
      'Peta dunia digambar lebih besar dan jelas: tanpa benua yang sesak, garis pantai halus, dan halo bercahaya di titik jangkar.';

  @override
  String get dnsManual => 'DNS manual';

  @override
  String get dnsManualHint =>
      'Satu alamat per baris: IP biasa, https:// (DNS over HTTPS), atau tls://host (DNS over TLS). Jawaban pertama menang.';

  @override
  String get dnsManualInvalid =>
      'Satu baris bukan alamat yang bisa dipakai core: IP biasa, https://…, atau tls://host.';

  @override
  String get killSwitchGuarded =>
      'Terjaga: tidak ada yang keluar dari ponsel selama terowongan mati.';

  @override
  String get accountsUsageTitle => 'Bulan ini';

  @override
  String get accountsCountLabel => 'akun';

  @override
  String get accountsUsageAverage => 'rata-rata porsi terpakai dari tiap akun';

  @override
  String get wnDesignsAdded =>
      'Desain aplikasi: seluruh aplikasi bisa memakai Neumorfisme Lembut atau Kaca Aurora — setiap halaman, setiap kartu — di Setelan → Umum.';

  @override
  String get wnWheelFixed =>
      'Setengah bendera di roda hilang: rak di bawah bendera terpilih adalah genangan cahaya, bukan bendera kedua, dan tak ada bendera terpotong di tepi layar.';

  @override
  String get wnMapReal =>
      'Peta dunia digambar ulang dari perbatasan resmi negara — setiap pesisir, pulau, dan enklaf, setia dan berproporsi benar.';

  @override
  String get wnGlobeAdded =>
      'Dunia kini berbentuk globe: bola perak berputar menghadap negara yang dipilih, pin bercahaya dan kart mengapung menandainya, serta jalur koneksi merambah hub.';

  @override
  String get wnWheelGlowImproved =>
      'Bendera terpilih tampil lebih besar dalam bingkai kaca dengan halo biru khasnya, tetangganya terlihat jelas lebih kecil, dan penanda di bawah roda menunjukkan posisi Anda.';

  @override
  String get wnDesignsRemoved =>
      'Pemilih Desain Aplikasi dihapus: aplikasi kembali memakai tampilan satu warnanya — warna aksen dan tema Anda tetap seperti semula.';

  @override
  String get wnDnsAdded =>
      'DNS manual: IP biasa, DNS over HTTPS, dan DNS over TLS — jenis tiap baris ditunjukkan dan diperiksa saat mengetik.';

  @override
  String get wnSmartImproved =>
      'Koneksi pintar kini menunjukkan jawaban jaringan: transport yang dipilih dan versi IP yang dipertahankan, langsung.';

  @override
  String get wnProtectionImproved =>
      'Kill switch memberi tahu saat penjaganya berdiri, dan halaman aplikasi menunjukkan berapa aplikasi yang kamu pilih.';

  @override
  String get wnWelcomeImproved =>
      'Halaman sambutan terbuka dengan perisai bernapas di atas aurora yang mengalir, dan halaman akun meringkas sebulan sekali lirik.';

  @override
  String bypassAppsCount(String n) {
    return 'Dipilih: $n';
  }

  @override
  String get sectionAppearance => 'Tampilan';

  @override
  String get mapStyle => 'Gaya peta';

  @override
  String get mapStyleHint =>
      'Globe halaman beranda dicat sesuai pilihan Anda. Cahaya koneksi tetap sama.';

  @override
  String get mapSilver => 'Perak';

  @override
  String get mapMidnight => 'Tengah malam';

  @override
  String get mapOcean => 'Samudra';

  @override
  String get mapMono => 'Mono';

  @override
  String get mapAurora => 'Aurora';

  @override
  String get batterySaver => 'Penghemat baterai';

  @override
  String get batterySaverHint =>
      'Menenangkan gerak peta saat terhubung — napas globe, cahaya roda. Koneksi itu sendiri tetap persis sama.';

  @override
  String get connectOnOpen => 'Sambungkan saat aplikasi dibuka';

  @override
  String get connectOnOpenHint =>
      'Menyalakan VPN begitu aplikasi dibuka, dengan lokasi terakhir yang Anda pilih.';

  @override
  String get speedTitle => 'Kecepatan';

  @override
  String get parallelTunnels => 'Terowongan paralel';

  @override
  String get parallelTunnelsHint =>
      'Membuka beberapa terowongan ke Mozilla sekaligus dan membagi lalu lintas di antara mereka, agar satu terowongan lambat tak lagi membatasi kecepatan. Delapan paling berat untuk baterai.';

  @override
  String get tunnels1 => 'Satu — paling stabil';

  @override
  String get tunnels2 => 'Dua';

  @override
  String get tunnels4 => 'Empat — lebih cepat di jaringan lambat';

  @override
  String get tunnels8 => 'Delapan — paling cepat';

  @override
  String get connectionCap => 'Batas koneksi';

  @override
  String get connectionCapHint =>
      'Berapa banyak aplikasi yang boleh bicara lewat VPN sekaligus; batas lebih kecil menghemat baterai dan data di ponsel yang sibuk. Tanpa batas adalah bawaan.';

  @override
  String get capNone => 'Tanpa batas';

  @override
  String get verboseLogging => 'Diagnostik terperinci';

  @override
  String get verboseLoggingHint =>
      'Menulis setiap langkah ke log — berguna saat melaporkan masalah, sedikit lebih berat untuk baterai.';

  @override
  String get wn38MapStylesAdded =>
      'Lima gaya untuk peta: perak, tengah malam, samudra, mono, dan aurora — halaman Tampilan baru di pengaturan yang memilih, dengan pratinjau masing-masing.';

  @override
  String get wn38ZoomAdded =>
      'Peta bisa di-zoom: cubit dengan dua jari, atau ketuk dua kali untuk mendekat dan kembali.';

  @override
  String get wn38OptionsAdded =>
      'Opsi praktis: terowongan paralel untuk kecepatan lebih, batas koneksi, penghemat baterai, sambungkan saat aplikasi dibuka, dan diagnostik terperinci.';

  @override
  String get wn38SocialAdded =>
      'Instagram dan Telegram kini juga berada di dasar halaman ini.';

  @override
  String get wn38FlightImproved =>
      'Memilih negara adalah penerbangan kecil: kamera mundur, globe berputar, pin mendarat dengan pantulan, dan jalan-jalan menggambar diri ke hub.';

  @override
  String get wn38EffectsImproved =>
      'Peta terasa lebih kaya: bintang di belakang globe, kisi koordinat, cahaya hub, halo di tepi, dan bayangan daratan.';

  @override
  String get wn38SpeedImproved =>
      'Opsi kecepatan kini nyata: terowongan paralel membuka beberapa koneksi sekaligus, dan inti membagi lalu lintas di antara mereka.';

  @override
  String get wn38NameFixed =>
      'Nama negara yang dipilih tampil sekali — pada kartu melayang peta; salinannya di bawah bendera sudah tiada.';

  @override
  String get mapKind => 'Jenis peta';

  @override
  String get mapKindHint =>
      'Bagaimana dunia halaman utama ditampilkan: peta datar seperti biasa (bawaan), sentuhan modernnya, bumi malam, bumi daratan, bola metal, atau bumi satelit. Batasnya adalah batas resmi yang sebenarnya di setiap jenis.';

  @override
  String get mapKindClassic => 'Klasik';

  @override
  String get mapKindGlobe => 'Globe 3D';

  @override
  String get mapKindSatellite => 'Satelit';

  @override
  String get mapKindFlat => 'Datar 2D';

  @override
  String get mapKindHud => 'Radar';

  @override
  String get mapStyleGlobeHint =>
      'Warna yang dikenakan globe 3D. Satelit membawa buminya sendiri, dan peta datar membawa tintanya sendiri.';

  @override
  String get aboutVersions => 'Versi';

  @override
  String get aboutChannels => 'Halaman kontak';

  @override
  String get checkUpdatesHint =>
      'Cari versi yang lebih baru; versi yang ditemukan diunduh dan penginstal bertanya.';

  @override
  String get speedTestTitle => 'Uji kecepatan';

  @override
  String get speedTestRun => 'Ukur';

  @override
  String get speedTestFailed => 'Pengukuran tidak selesai.';

  @override
  String get speedTestThrough => 'Diukur melalui terowongan.';

  @override
  String get speedTestDirect => 'Diukur langsung (proksi mati).';

  @override
  String get speedTestHint =>
      'Satu unduhan dan satu unggahan melalui terowongan memberitahu apa yang benar-benar dibawanya. Graf di halaman rumah juga membuka ini.';

  @override
  String get speedGraphHint =>
      'Menit terakhir terowongan · ketuk untuk mengukur';

  @override
  String get favoritePinned => 'Dipasang. Tekan lama lagi untuk melepas.';

  @override
  String get favoriteUnpinned => 'Dilepas.';

  @override
  String get shareReport => 'Bagikan laporan';

  @override
  String get shareReportCopied => 'Laporan diletakkan di papan klip.';

  @override
  String get batteryWizardTitle => 'Tetap hidup dengan baterai';

  @override
  String get batteryWizardBody =>
      'Xiaomi, Samsung, Huawei dan sejenisnya mematikan aplikasi VPN setelah layar terkunci. Keluarkan aplikasi ini dari optimasi baterai agar terowongan tetap menyala.';

  @override
  String get batteryWizardSteps =>
      'Di pengaturan pabrikan, izinkan juga autostart dan atur aplikasi ke Tanpa batasan (Xiaomi), keluarkan dari Aplikasi tidur (Samsung), atau Luncur — Manual (Huawei).';

  @override
  String get batteryWizardState =>
      'Optimasi baterai bisa menghentikan terowongan.';

  @override
  String get batteryWizardPermit => 'Izinkan';

  @override
  String get batteryWizardOk => 'Terowongan terlindungi dari baterai.';

  @override
  String get batteryWizardOpen => 'Pengaturan baterai';

  @override
  String get usageTitle => 'Pemakaian per app';

  @override
  String get usageRowHint => 'Berapa tiap app memakai';

  @override
  String get usageGrant => 'Buka akses pemakaian';

  @override
  String get usageGrantHint =>
      'Android menyimpan pemakaian data per app di balik izin akses pemakaian. Halaman yang dibuka tombol milik sistem; aplikasi hanya membaca angkanya.';

  @override
  String get usageRestrictedStepTitle => 'Langkah 1 — izinkan setelan terbatas';

  @override
  String get usageRestrictedStepBody =>
      'Android menolak izin aplikasi yang dipasang di luar toko sampai Anda mengizinkannya sekali. Buka halaman info aplikasi ini, ketuk menu tiga titik di kanan atas, lalu pilih \"Izinkan setelan terbatas\".';

  @override
  String get usageAccessStepTitle => 'Langkah 2 — aktifkan akses penggunaan';

  @override
  String get usageAccessStepBody =>
      'Pada daftar yang terbuka, ketuk Homa VPN dan nyalakan sakelarnya. Begitu Anda kembali, halaman membaca izinnya sendiri.';

  @override
  String get usageOpenAppInfo => 'Buka info aplikasi';

  @override
  String get usageGrantReturn =>
      'Setelah izin aktif, daftar terbuka sendiri — halaman membaca ulang izin setiap kali Anda kembali.';

  @override
  String get usageEmpty => 'Tidak ada pemakaian tercatat pada periode ini.';

  @override
  String get usageToday => 'Hari ini';

  @override
  String get usageWeek => '7 hari terakhir';

  @override
  String get usageMonth => '30 hari terakhir';

  @override
  String get usageTotal => 'Total trafik';

  @override
  String usageAppsCount(int count) {
    return 'Apl: $count';
  }

  @override
  String get playProtectTitle => 'Google Play Protect';

  @override
  String get playProtectBody =>
      'Aplikasi dipasang di luar Google Play, jadi Play Protect mungkin meminta pemindaian saat pemasangan pertama. Ketuk \"Pindai aplikasi\" sekali — pemindaian yang bersih diingat, dan pembaruan berikutnya terpasang tanpa pertanyaan ini.';

  @override
  String get smartLocation => 'Lokasi tercepat';

  @override
  String get smartLocationHint =>
      'Setiap mulai memakai server yang diuji latensinya paling cepat oleh inti.';

  @override
  String get quicPass => 'Lolos QUIC';

  @override
  String get quicPassHint =>
      'QUIC aplikasi (UDP 443) melewati terowongan: panggilan dan gim tetap cepat, tidak jatuh ke TCP.';

  @override
  String get accountRename => 'Ganti nama akun';

  @override
  String get accountRenameLabel => 'Nama akun';

  @override
  String get accountProfile => 'Foto profil';

  @override
  String get avatarReset => 'Kembali ke tanda sederhana';

  @override
  String get accountSecurity => 'Kata sandi aplikasi';

  @override
  String get appPasswordOn => 'Aplikasi terbuka di balik kata sandi.';

  @override
  String get appPasswordOff =>
      'Tanpa kata sandi: siapa pun yang membuka aplikasi masuk.';

  @override
  String get appPasswordSet => 'Atur kata sandi';

  @override
  String get appPasswordChange => 'Ganti kata sandi';

  @override
  String get appPasswordRemove => 'Hapus kata sandi';

  @override
  String get appPasswordCurrent => 'Kata sandi sekarang';

  @override
  String get appPasswordNew => 'Kata sandi baru (4+ karakter)';

  @override
  String get appPasswordConfirm => 'Ulangi kata sandi baru';

  @override
  String get appPasswordShort => 'Minimal 4 karakter.';

  @override
  String get appPasswordMismatch => 'Kedua kata sandi tidak sama.';

  @override
  String get appPasswordWrong => 'Kata sandi salah';

  @override
  String get appPasswordSetDone =>
      'Kata sandi terpasang — aplikasi akan menanyakannya sejak mulai berikutnya.';

  @override
  String get appPasswordRemoved =>
      'Kata sandi sudah tiada; aplikasi terbuka bebas.';

  @override
  String get appPasswordUnlock => 'Aplikasi terkunci';

  @override
  String get appPasswordUnlockHint =>
      'Masukkan kata sandi aplikasi untuk lanjut.';

  @override
  String get wn39MapKinds =>
      'Peta kembali punya jenis: datar seperti biasa (bawaan), globe 3D, bumi satelit, dan datar 2D modern.';

  @override
  String get wn39EyeIp =>
      'Kartu lokasi membawa mata: ketuk untuk melihat alamat keluar trafik dan menyalinnya.';

  @override
  String get wn39Profile =>
      'Akun membawa nama dan foto profilnya sendiri, dan aplikasi bisa terbuka di balik kata sandi.';

  @override
  String get wn39Smart =>
      'Koneksi pintar makin lengkap: lokasi tercepat berdasar latensi nyata dan lolos QUIC untuk panggilan dan gim.';

  @override
  String get wn39Flight =>
      'Pergantian negara terbang lebih halus — kamera mengikuti lingkaran besar — dan penanda roda bendera dekat ke bendera.';

  @override
  String get wn39ToastEverywhere =>
      'Catatan dinamis kini di mana-mana: setiap tersimpan, tersalin, dan gagal memakai pil kaca animasi yang sama.';

  @override
  String get wn39Updates =>
      'Pembaruan menjaga penyimpanan bersih: penginstal mengganti versi lama dan tak ada paket yang tertinggal.';

  @override
  String get mapKindNight => 'Malam';

  @override
  String get mapKindTerrain => 'Daratan';

  @override
  String get wn40MapKindsNew =>
      'Dua tampilan baru peta: bumi malam dan bumi daratan.';

  @override
  String get wn40Flight =>
      'Globe 3D terbang ke negara baru dalam satu putaran halus — tanpa lompatan.';

  @override
  String get wn40Mercator =>
      'Peta datar digambar dengan proyeksi Mercator standar: proporsi sejati, batas standar, tanpa penekanan.';

  @override
  String get wn40NameBack =>
      'Nama negara yang dipilih kembali di bawah bendera pada peta datar.';

  @override
  String get wn40Speed =>
      'Tunnel kini membuka dua sesi paralel secara bawaan — jalur yang lebih kuat dan stabil.';

  @override
  String get wn40LockFixed =>
      'Gembok tombol sambungan tidak lagi menghilang di antara keadaannya.';

  @override
  String get wn40IpRemoved => 'Jendela IP pada kartu lokasi dihapus.';

  @override
  String get soundFeedback => 'Efek suara';

  @override
  String get soundFeedbackHint =>
      'Suara lembut untuk ketukan, sakelar, dan saat koneksi menyala atau mati';

  @override
  String get rateUnit => 'Satuan kecepatan';

  @override
  String get lockInBackground => 'Kunci saat pergi';

  @override
  String get lockBgNever => 'Tidak pernah';

  @override
  String get lockBgNow => 'Langsung';

  @override
  String get lockBgMin5 => 'Setelah 5 menit';

  @override
  String get lockBgMin15 => 'Setelah 15 menit';

  @override
  String get mb25600 => '25 GB';

  @override
  String get mb51200 => '50 GB';

  @override
  String get mb102400 => '100 GB';

  @override
  String get wn41Sound =>
      'Suara koneksi bergabung dengan getaran: VPN memainkan nada pendek saat menyala atau mati (Pengaturan → Umum).';

  @override
  String get wn41RateUnit =>
      'Kecepatan dibaca dalam satuan pilihan Anda: KB/s yang biasa atau Mbps milik koneksi.';

  @override
  String get wn41BackgroundLock =>
      'Aplikasi bisa mengunci dirinya saat Anda pergi: kata sandi ditanya lagi langsung, setelah 5, atau setelah 15 menit.';

  @override
  String get wn41BiggerLimits =>
      'Batas data sesi naik hingga 25, 50, atau 100 GB.';

  @override
  String get wn41Motion =>
      'Gerakan baru: orb yang terhubung bernapas, tanda centang menggambar dirinya sendiri, kata status meluncur di antara nilainya, dan kata sandi yang salah mengguncang kolomnya.';

  @override
  String get wn41AboutFixed =>
      'Halaman Tentang kini tertata: dua halaman berdampingan, tiap keterangan di barisnya sendiri, tanpa penekanan.';

  @override
  String get wn41HapticFixed =>
      'Pengaturan getaran kini berfungsi lagi: nyala-mati setiap koneksi mengikutinya, bukan hanya slider.';

  @override
  String get copyIp => 'Salin IP';

  @override
  String get wn42Fonts =>
      'Setiap bahasa membaca dengan huruf milik aplikasi sendiri: Noto Sans untuk dua bahasa Tionghoa dan Bengali, Inter untuk bahasa Latin dan Kiril — tidak ada lagi yang bergantung pada huruf ponsel.';

  @override
  String get wn42Sounds =>
      'Suara aplikasi kini nyata: ketukan lembut di setiap bagian, dua nada untuk sakelar, nada naik-turun saat koneksi menyala dan mati, ping untuk kunci — sakelar suara mengatur semuanya.';

  @override
  String get wn42AboutFixed =>
      'Halaman Tentang memusat logo, nama, dan catatannya, dan ident kontak tetap utuh satu baris apa pun lebar ponselnya.';

  @override
  String get wn42Gaming =>
      'Profil gim kini nyata: halaman server mengukur ulang keterlambatan tiap setengah menit dan mengangkat yang tercepat terukur dengan aksen.';

  @override
  String get avatarPhoto => 'Fotomu';

  @override
  String get avatarPhotoFailed => 'Gambar itu tidak dapat dipakai';

  @override
  String get tlsFragmentAuto => 'Otomatis';

  @override
  String get tlsFragmentAutoHint =>
      'Hello utuh dulu; jaringan yang terus memotong TLS memotong nama sendiri, selama setengah jam';

  @override
  String get accentDesign => 'Cahaya desain itu sendiri';

  @override
  String get wn45Designs =>
      'Empat tampilan rumah baru — Aurora, Neon, Senja, dan Sage — masing-masing memakaikan setiap halaman dengan paletnya sendiri';

  @override
  String get wn45HelloAuto =>
      'Pemecah TLS belajar: jaringan yang terus membunuh jabat tangan memotong nama sendiri, dan terowongan lewat';

  @override
  String get wn45RelayRace =>
      'Pemulihan relai kini menguji tiga tepi sekaligus, jaringan tersaring lebih cepat menemukan jalannya';

  @override
  String get wn45AccentFixed =>
      'Pemilih warna kembali menerangi aplikasi — warnanya tak lagi sampai ke halaman';

  @override
  String get wn45WhatsNewFixed =>
      'Halaman «Yang baru» kembali menampilkan kata-katanya — dulu terbuka kosong';

  @override
  String get wn46Designs =>
      'Dua tampilan baru dari desain referensi: kartu status iOS milik aether dan bola gradien milik zed — masing-masing mengenakan seluruh aplikasi, dan empat tampilan sebelumnya pergi.';

  @override
  String get wn46Sounds =>
      'Suara mendapat set profesional: gelombang untuk koneksi yang mulai, akor saat tersambung, melodi menurun saat terputus, dan nada redup untuk jalan yang terhalang — satu suara pada satu waktu.';

  @override
  String get wn47Designs =>
      'Kedua tampilan referensi kini menjelma ke seluruh aplikasi — setiap halaman, bukan hanya beranda: aether memakai struktur iOS referensi pertama (bilah takik melengkung, tabel berkelompok, lencana berwarna, warna status sistem) dan zed memakai struktur ekspresif referensi kedua (dok mengapung, kartu sangat bulat, gelembung alat yang bisa digeser).';

  @override
  String get wn47Fixes =>
      'Baris pengaturan yang meluap pada layar sempit kini terbaca sampai ujungnya.';

  @override
  String get wn48Bars =>
      'Bilah bawah kedua desain kembali ke tempatnya: lingkaran biru aether bertengger di alur tabnya sendiri, dan lingkaran zed tak lagi menutupi namanya di bawah.';

  @override
  String get wn48Fit =>
      'Laman utama kembali pas di layarnya: kartu aether membaca Disconnected sampai habis, orb zed turun satu langkah saat halaman sesak, dan saat penyambungan berlangsung tak ada lintasan yang minta digeser untuk menyambung dan tak ada petunjuk yang bilang putuskan sekaligus.';

  @override
  String get wn48Wheel =>
      'Roda bendera melarutkan kartu sebelum tepi layar memotongnya, lokasi yang disarankan memakai tanda Mozilla dalam ukuran yang terbaca, dan tepi selatan peta datar melebur ke halaman alih-alih berakhir menjadi garis.';

  @override
  String get wn49States =>
      'Kedua desain referensi memakai detail yang digambar untuknya: kartu aether membawa laju sesi seperti milik AetherST, tombol dayanya bernapas dengan cahaya referensi dan turun di bawah jari, dan gelembung zed berubah di antara bentuk-bentuknya sementara isinya berganti dengan cross-fade.';

  @override
  String get wn49Words =>
      '“Menyambung” kini punya kata di mana-mana: selagi terowongan dibangun, lintas saklar membawa kata Menyambung…, tanda kenop memudar di antara wujudnya, dan lintas bernapas dengan irama sambungan sendiri — tak ada yang lenyap di bawah jari.';

  @override
  String get wn49Sooner =>
      'Mesin sambungan kembali milik versi asli: kolam relai, rute alternatif dan ingatannya, serta penjaga permintaan berulang membawa terowongan — bangun lebih cepat dan bertahan.';

  @override
  String get wn49Mark =>
      'Lokasi yang disarankan memakai tanda Mozilla VPN yang sebenarnya, dan tombol pembaruan memakai glif pembaruan miliknya.';

  @override
  String get wn50Notch =>
      'Pakaian kedua desain keluar dari kekacauan yang tersimpan: bilah takik aether membaca pusat lingkaran itu sendiri, nama tab terpilih memakai tinta halaman di kedua tampilan, dan cahaya lingkaran tinggal pada lingkaran, tak lagi mencuci nama.';

  @override
  String get wn50Cards =>
      'Beranda zed melipat lajunya ke dalam bento: kartu laju bergabung ke dua sel bento dan baris sesi, kartu-kartu terakhir halaman membereskan kursi dock, dan tak ada yang tersisa setengah di bawah dock saat halaman menggulir sampai ujungnya.';

  @override
  String get wn50Veil =>
      'Bilah status memakai selubungnya: konten memudar di bawah jam alih-alih menabraknya, halaman-halaman yang didorong zed tak lagi mulai di bawah jam, dan alat mengapungnya menjaga jarak dari kursi dock.';

  @override
  String get wn50Ping =>
      'Cip ping aether kembali mengukur dengan satu ketukan, seperti cip milik referensi sendiri menjawab.';

  @override
  String get tapToChangeServer => 'Ketuk untuk mengganti server';

  @override
  String get wn51Smooth =>
      'Roda dan lajur bendera berputar seperti seharusnya roda berputar: geseran dan pergantian negara kini mengembara di kompositor — tak ada yang menyusun ulang dan tak ada cahaya yang menggambar ulang dirinya saat bendera berputar; roda berputar mulus dan halaman menggulir mengikutinya.';

  @override
  String get wn51Zed =>
      'Beranda zed memakai struktur referensinya sendiri: dua kartu laju berdiri di bawah merek (beristirahat di nolnya masing-masing saat terowongan beristirahat), kata status datang dengan wajah besar display di bawah gelembung, dan tempat tinggal di kartu server yang terang di atas dock — chip kecil dan nama yang berulang sudah pergi.';

  @override
  String get wn51Aether =>
      'Beranda aether menyebut tempat sekali: baris nama yang berulang pada lajur beristirahat, kartu status dan tombol daya menjaga kursinya, dan halaman terbaca sebagai satu kolom yang bersih.';

  @override
  String get wn51Veil =>
      'Tirai jam tumbuh selebar satu napas dan menahan warnanya di sepanjang pita jam: konten yang menggulir di bawahnya memudar utuh, dan kata-katanya tak pernah menyentuh jam.';

  @override
  String get wn52Speed =>
      'Tunnel kembali berlari dengan kecepatan jaringan sendiri: antarmuka VPN memakai ukuran paket jalur (MTU 1500), bukan yang terlalu besar — unduhan kembali ke kecepatan penuhnya dan panggilan tetap stabil, apalagi pada data seluler.';

  @override
  String get wn52Smart =>
      'Lokasi tercepat dan layanan yang disarankan memilih lagi dengan jujur: setiap mulai mengukur lokasi segar dan mengambil yang terbaik saat ini — bukan diam-diam menunggangi tempat yang dipilih sebelumnya.';

  @override
  String get wn52Motion =>
      'Tiga puluh animasi baru di seluruh aplikasi: setiap halaman dan kartu mendarat lembut, ubin yang ditekan tenggelam lalu kembali, titik status menyambung berdenyut halus, halaman yang dibuka meluncur masuk — semuanya diam saat sistem meminta gerakan lebih sedikit.';

  @override
  String get wn52Pages =>
      'Halaman yang dibuka tiba dengan geseran lembut dan judulnya dari tepinya sendiri; saat pengaturan disimpan, satu garis tenang mengalir di bagian itu.';

  @override
  String get wn56Button =>
      'Penggeser koneksi mempertahankan katanya sepanjang jalan — tak ada lagi jeda kosong antara \'menyambung\' dan \'tersambung\': kata kini meluncur di antara keadaannya, dan peredupan saat bekerja datang dengan satu napas.';

  @override
  String get wn56Capsule =>
      'Beranda roda menyebut setiap keadaan sekali: kata status yang berulang di atas penggeser pergi — jalurnya sendiri yang membawanya, dan halaman terbaca satu baris lebih tenang.';

  @override
  String get wn56Door =>
      'Uji kecepatan punya pintu sendiri di beranda: satu baris, satu ketukan, dan pengukuran terbuka — juga sebelum koneksi pertama, bukan hanya saat terowongan berjalan.';

  @override
  String get wn56Wheel =>
      'Roda bendera meluncur mulus: satu lemparan membawa satu negara, dan pendaratannya menetap alih-alih membentur — tarikannya terasa mantap dan stabil seperti kenop yang baik.';

  @override
  String get designGazette => 'Koran';

  @override
  String get designGazetteDesc =>
      'Halaman depan: masthead, kolom bergaris, dan stempel tinta — ketenangan koran, dalam kertas dan tinta';

  @override
  String get speedTestSizesTitle => 'Ukuran tes';

  @override
  String get wn61Gta =>
      'Desain GTA: HUD khas game — roda senjata untuk bendera, terowongan hijau radar, panel amber, huruf tebal dan suaranya sendiri';

  @override
  String get wn61Sound =>
      'Klik roda: setiap kursi yang dilewati juga menjawab di telinga';

  @override
  String get wn62Wheel =>
      'Roda senjata dibangun ulang: kursi menjaga jarak milik gim berapa pun jumlah negaranya, sektor terpilih membawa baji bercahaya roda, dan sentuhan cepat melemparkan dial';

  @override
  String get wn62Map =>
      'Peta beranda kini memakai warna khas setiap desain — air, daratan, dan grid mengikuti desain halaman';

  @override
  String get wn62HudMap =>
      'Peta milik desain GTA: pelat HUD gim — laut dalam, pantai neon, grid radar amber, dan sapuan yang menyusuri dunia selama terowongan berjalan';

  @override
  String get wn62Aether =>
      'Kontrol daya desain Aether dibangun ulang: cakram berdir di cincin tipis, busur penghubung berputar di cincin, dan permukaan presisi menangkap cahaya';

  @override
  String get wn62Gta =>
      'Pad koneksi GTA menjawab tangan — seluruh panel turun saat ditekan, dan tanda daya mundur saat koneksi dibuat';

  @override
  String get speedTestSizeLight => 'Ringan';

  @override
  String get speedTestSizeStandard => 'Standar';

  @override
  String get speedTestSizeFull => 'Penuh';

  @override
  String get speedTestJitter => 'Jitter';

  @override
  String gazetteEdition(int n) {
    return 'No. $n';
  }

  @override
  String get gazetteBulletin => 'Buletin Keamanan';

  @override
  String get gazetteLiveWire => 'Kabar langsung';

  @override
  String get wn56Speed =>
      'Tes kecepatan hidup kembali: setiap arah mengukur di koneksinya sendiri dan berbicara HTTP/1.1 murni, unggahan tidak lagi mati saat jendela unduhan tertutup — panel menambah latensi jalur, jitter, dan ukuran yang bisa dipilih.';

  @override
  String get wn56Gazette =>
      'Tampilan rumah baru: koran — halaman depan dengan masthead, kolom bergaris, ticker langsung, dan stempel tinta yang menghentak saat terowongan berjalan.';

  @override
  String get designIos => 'iOS';

  @override
  String get designIosDesc =>
      'Gaya sistem sendiri: tabel berkelompok, garis tipis bilah tab, kartu status dan tombol kapsul — kejelasan dengan suara sistem';

  @override
  String get gazetteSection => 'RUBRIK';

  @override
  String get wn58Lock =>
      'Gembok pada tombol mempertahankan warnanya saat terowongan berjalan: tanda kini membaca permukaan yang diinjaknya — gelap di atas tombol terang, putih di atas gelap — ikon tak lagi tenggelam.';

  @override
  String get wn58Enter =>
      'Bagian tersambung bernapas: angka memudar dan naik saat ruang di bawahnya membuka, dan pergi dengan cara yang sama — kartu tak lagi muncul mendadak di antara dua frame.';

  @override
  String get wn58Speed =>
      'Tes kecepatan berjalan lebih ringan: panel menggambar ulang paling sering sepuluh kali per detik, jarum sapuan berjalan lurus pendek, dan wajah-wajah memudar berganti, bukan melompat.';

  @override
  String get wn58Ios =>
      'Desain baru: iOS — gaya sistem sendiri, dari tabel berkelompok dan garis tipis bilah tab hingga kartu status dengan tombol kapsul. Setiap halaman, kartu, dialog, dan ikon dengan suara sistem, di kedua mode.';

  @override
  String get wn58Pixel =>
      'Desain baru: Pixel — gaya Material You, permukaan tonal, kartu besar terisi, bilah indikator pil dan judul besar. Setiap halaman, kartu, dialog, dan ikon dengan suara Android sendiri, di kedua mode.';

  @override
  String get wn58Paper =>
      'Koran kini koran utuh: bilah rubrik khasnya dengan peluru cetak dan garis bawah, kepala rubrik untuk setiap halaman terpisah, dan kotak kertas bergaris untuk setiap kelompok pengaturan — garis cetak menjangkau seluruh aplikasi.';

  @override
  String get wn59Flags =>
      'Bendera memakai potongan desainnya sendiri: medali bulat di iOS dan aether, squircle di zed, pelat bergaris di gazette, sudut besar lembut di pixel — roda, lajur, dan bendera kecil setiap baris mengikutinya.';

  @override
  String get wn59Map =>
      'Peta dunia digambar dengan tinta desainnya sendiri: cokelat hangat kertas di gazette, abu-abu malam ungu di zed, biru-abu tonal di pixel — dunia setiap desain milik halamannya.';

  @override
  String get wn59Buttons =>
      'Tombol sambung berbicara dengan suara desainnya: pil tonal besar Material You di pixel, kapsul iOS yang bernapas saat koneksi dibuat, dan kartu setiap halaman masuk dengan gerak desainnya sendiri.';

  @override
  String get wn59Scroll =>
      'Roda dan lajur menggulir dengan fisika desainnya: pantulan sistem, jeda cepat Material, dan berat kertas yang mati di lipatan.';

  @override
  String get flagAllPlaces => 'Semua tempat';

  @override
  String get gazetteRegions => 'Tujuan';

  @override
  String get wn60Flags =>
      'Setiap desain kini menampilkan negara dengan caranya sendiri: papan ubin bento, chip filter pixel, opsi kapsul aether, dek medali iOS, papan terpaginasi zed, dan indeks tujuan gazette yang tercetak seperti korannya — roda tetap memakai rodanya.';

  @override
  String get wn60Bento =>
      'Desain bento berdiri utuh: palet hangatnya sendiri dari porselen dan arang, cahaya mandarin, dok ubin, header halaman squircle, kartu berwarna dan papan bendera — setiap halaman, kedua mode.';

  @override
  String get wn60Spacing =>
      'Halaman berjalan dengan satu ritme: pita mati antar bagian hilang, kartu penutup mengisi barisnya, dan setiap celah bernapas dengan spasi yang dijaga desain.';

  @override
  String get wn63Retired =>
      'Desain aether dan zed pensiun: penggunanya pindah ke desain yang memakai strukturnya — tabel aether ke iOS, bento zed ke Bento';

  @override
  String get wn63Map =>
      'Peta GTA terbaca seperti peta game-nya: setiap perbatasan sebagai jalan, penanda amber di setiap negara server, tempat terpilih sebagai waypoint dengan sinar dan namanya di pelat, kompas di sudut';

  @override
  String get wn63Servers =>
      'Halaman server memakai daftar tiap desain — tabel bergrup iOS, indeks bergaris gazette, slot HUD GTA, kartu tonal pixel, papan bento';

  @override
  String get wn63Accounts =>
      'Halaman akun juga memakai desain: kartu dengan sudut khas desain, tombol tambah dengan suara desain, judul dialog dengan huruf tampilan, kolom dalam bingkai desain';

  @override
  String get wn63Wheel =>
      'Roda senjata dibangun ulang dengan ukuran game-nya: lingkaran penuh pembagi sektor, irisan bercahaya dua lapis, busur gauge penghitung, lompatan pembukaan, dan denyut pemilihan';

  @override
  String get wn63Ios =>
      'Desain iOS berdiri lebih penuh: bilas status pada kartu status, titik halaman dek medali, tik pada setiap snap';

  @override
  String get wn64Wheel =>
      'Medali roda GTA kini duduk di dalam cakram — dua belas kursi dalam susunan permainannya sendiri, tak ada medali di tepi cakram maupun lewat tepi layar, dan tak ada dua medali yang bersentuhan';

  @override
  String get wn64Glass =>
      'Roda memakai kaca permainannya: dunia melebur lembut di bawah dial, lempengnya sedang tembus pandang, kilauannya berkumpul di atas';

  @override
  String get wn64Groups =>
      'Grup milik beranda iOS: tabel sesi — alamat terowongan, sekali ketuk ke papan klip — dan tindakan cepat: uji kecepatan, pengaturan koneksi, akun';

  @override
  String get wn64Headers =>
      'Kepala setiap halaman kembali membentang selebar halaman — panah kembali berdiri di tepinya, bukan di tengah layar';

  @override
  String get wn64Pill =>
      'Label pil Material You menjaga ruangnya di dalam ujung yang membulat';

  @override
  String get wn64Map =>
      'Garis batas peta GTA kembali ke pakaiannya yang pertama — pantai mempertahankan neonnya, daratan tetap tepian tintanya yang tipis';

  @override
  String get wn64Name =>
      'Desain Pixel kini menjawab namanya sendiri: Material You';

  @override
  String get wn65Gone =>
      'Desain GTA pergi: berandanya, halamannya, paletnya — lima desain bertahan, dan berkas pengaturan yang masih menyebutnya jatuh ke roda';

  @override
  String get wn65Tight =>
      'Beranda kini lebih rapat di setiap desain: pita kosong yang dulu dibuka sisa layar di antara kartu hilang — roda, ubin, koran, medali, dan chip saling mengikuti dalam jarak satu helaan napas, dan halaman menggulir alih-alih meregang';

  @override
  String get wn65Radar =>
      'Peta yang dibawa desain GTA kini berdiri dengan namanya sendiri: radar — air dalam yang sama, kisi amber dan sapuan yang sama, kali ini dengan namanya sendiri di pemilih peta';

  @override
  String get wn67Port =>
      'Pengaturan port koneksi pergi: server hanya merespons di port yang daftar server sendiri berikan — memaksa satu port menutup setiap koneksi, dan konfigurasi yang masih membawanya melepasnya saat pertama dijalankan';

  @override
  String get wn67Back =>
      'Koneksi kembali ke tempatnya — selebihnya tetap di tempat yang 1.0.65 tinggalkan: lima desain, peta radar, dan tunnel yang stabil';

  @override
  String get designUr => 'URnetwork';

  @override
  String get designUrDesc =>
      'Wajah URnetwork: tombol sambung bulat, kartu lokasi, dan panel statistik langsung yang ditarik ke atas';

  @override
  String get urConnect => 'Sambungkan';

  @override
  String get urDisconnect => 'Putuskan';

  @override
  String get urChangeLocation => 'Ganti';

  @override
  String get urStatsTitle => 'Statistik langsung';

  @override
  String get urStatsHint => 'Tarik ke atas';

  @override
  String get urSpeedUp => 'Naik';

  @override
  String get urSpeedDown => 'Turun';

  @override
  String get urSessionTime => 'Terhubung selama';

  @override
  String get urSessionData => 'Data sesi';

  @override
  String get urExitLocation => 'Lokasi keluar';

  @override
  String get urLastTest => 'Tes terakhir';

  @override
  String get urNoData => 'Belum ada data';

  @override
  String get wn68Ur =>
      'Desain URnetwork bergabung ke pemilih: tombol sambung bulat yang titik-titiknya berkumpul saat tunnel datang, kartu lokasi, dan «Sambungkan» lebar — pilih di Tampilan';

  @override
  String get wn68Stats =>
      'Tarik tepi bawah beranda ke atas: kecepatan langsung, garis sesi, lokasi keluar, IP, dan tes terakhir — tidak meminta apa pun yang inti tidak sudah katakan';

  @override
  String get wn68Toast =>
      'Notifikasi mengapung meninggalkan blur: satu efek berat lebih sedikit di setiap toast, ponsel lemah menyimpan bingkainya';

  @override
  String get changeUi => 'Ubah UI/UX';

  @override
  String get urReadyToConnect => 'Siap untuk tersambung';

  @override
  String get urConnectFailed => 'Koneksi gagal';

  @override
  String get wn69Ur =>
      'Layar URnetwork dipindah apa adanya: wajah sambung persegi bersudut bertingkat, pulsa ketuk untuk menyambung, kisi penyedia saat terowongan terbentuk, dan medan warna yang mendarat saat stabil';

  @override
  String get wn69Stats =>
      'Laci mempertahankan geometri aslinya: baris lokasi dan Sambungkan di tepian, dan di bawah lipatan kecepatan langsung, angka sesi, lokasi keluar, dan tes terakhir';

  @override
  String get urSectionGeneral => 'Umum';

  @override
  String get urSectionConnections => 'Koneksi';

  @override
  String get urSectionAppearance => 'Tampilan';

  @override
  String get urSectionAbout => 'Tentang';

  @override
  String get urBatterySaverNote =>
      'Menenangkan gerakan halaman beranda selagi terhubung.';

  @override
  String get urUsageTitle => 'Pemakaian sesi';

  @override
  String get urUsageTotal => 'Total';

  @override
  String get urWhatsNew => 'Yang baru';

  @override
  String get urAboutUpdates => 'Aplikasi dan pembaruan';

  @override
  String get wn70UrNav =>
      'Navigasi URnetwork bergabung dengan desain: bilah morphing mengambang yang sorotnya meluncur di antara tab, cahaya neon, gelembung, dan kapsul — pilih tampilannya di Pengaturan → Tampilan';

  @override
  String get wn70UrCards =>
      'Layar pengaturan URnetwork: bagian dan kartu, bahasa, gaya navigasi, dan bilah pemakaian sesi di lemari tarik';

  @override
  String get urQuickTitle => 'Opsi cepat';

  @override
  String get urShare => 'Berbagi hotspot';

  @override
  String get urShareDesc =>
      'Ubah ponsel ini menjadi gerbang: perangkat di hotspotnya dapat memakai VPN melaluinya. Nyalakan hotspot, hubungkan perangkat lain, lalu atur proksinya ke alamat di bawah.';

  @override
  String get urShareProxy => 'Alamat proxy';

  @override
  String get urShareCopied => 'Tersalin';

  @override
  String get urShareOpenHotspot => 'Buka pengaturan hotspot';

  @override
  String get urShareOn => 'Berbagi aktif — proxy menjawab di hotspot.';

  @override
  String get urShareNeedsVpn =>
      'Sambungkan VPN dulu; perangkat yang dibagikan lewat tunelnya.';

  @override
  String get urShareSteps =>
      '1. Nyalakan hotspot ponsel\n2. Hubungkan perangkat lain ke hotspot\n3. Di perangkat itu, buka proxy jaringan Wi-Fi dan pilih Manual\n4. Isi alamat di atas sebagai server — alamat yang sama juga menjawab SOCKS5';

  @override
  String get urShareNote =>
      'Berfungsi selama VPN tersambung. Proxy inti menjawab HTTP dan SOCKS5 di port yang sama; saat berbagi dimatikan, port kembali hanya mendengar di perangkat sendiri.';

  @override
  String get wn71Nav =>
      'Navigasi kini hanya bilah bawah klasik — pil mengubah-bentuk, cahaya neon, gelembung dan kapsul pergi bersama pemilihnya.';

  @override
  String get wn71Stats =>
      'Statistik laci berbicara dengan presisi aslinya: grafik transfer dicerminkan pada sumbu tengah, puncak tiap arah berlabel di tempatnya, tiap laju dibaca sebagai 2.50 KiB/s.';

  @override
  String get wn71Drawer =>
      'Laci yang ditarik ke atas berhenti di bawah navigasi dan mendapat opsi cepat: kill switch, kecepatan dan bendera notifikasi, routing per-ap, berbagi hotspot.';

  @override
  String get wn71Share =>
      'Berbagi hotspot: jadikan ponsel gerbang VPN untuk perangkat di hotspotnya — satu sakelar membuka proxy, halaman membawa alamat dan langkahnya.';

  @override
  String get wn72Sheet =>
      'Lapisan hitam antara panel yang ditarik ke atas dan bilah bawah sudah hilang: panel kini menyentuh bilah, dan kartu lokasi tampil utuh di tempatnya, tak lagi tersembunyi di balik tepiannya.';

  @override
  String get wn72Settings =>
      'Halaman pengaturan kini memuat semua opsi: baris proteksi (kill switch dan always-on sistem), menyambung saat telepon dinyalakan dan auto-install, satuan kecepatan, putus saat idle dan batas data, diagnostik, bagian jaringan dan bypass, pemakaian per aplikasi, dan panduan baterai.';

  @override
  String get wn73Appearance =>
      'Pengaturan kini punya bagian tampilan: desain halaman utama — tata letak klasik dan wajah URnetwork, masing-masing satu ketukan dari yang lain —, mode tema, warna aksen, serta jenis dan gaya peta.';

  @override
  String get wn73Notifications =>
      'Sakelar notifikasi sendiri ikut masuk ke pengaturan: kecepatan langsung di notifikasi, dan bendera negara di samping namanya.';

  @override
  String get publicEngine =>
      'Koneksi publik';

  @override
  String get publicEngineHint =>
      'Terhubung lewat server sendiri alih-alih relai Mozilla: tambahkan URL langganan atau tempel tautan server (ss, vmess, vless, trojan), lalu pilih satu.';

  @override
  String get pubEngineFirefox =>
      'Firefox';

  @override
  String get pubEnginePublic =>
      'Publik';

  @override
  String get pubServersEmpty =>
      'Belum ada server: tambahkan langganan atau tempel tautan.';

  @override
  String get pubAddSubscription =>
      'Tambah langganan';

  @override
  String get pubPasteLinks =>
      'Tempel tautan';

  @override
  String get pubPingAll =>
      'Uji semua';

  @override
  String get pubProbe =>
      'Uji koneksi';

  @override
  String get pubProbePass =>
      'Lalu lintas melewati server.';

  @override
  String get pubAdd =>
      'Tambah';

  @override
  String get pubImportHint =>
      'Satu tautan per baris: ss://… vmess://… vless://… trojan://…';

  @override
  String get pubSubscriptionUrl =>
      'https://example.com/subscription';

  @override
  String get pubDeleteServer =>
      'Hapus server ini';

  @override
  String get pubDown =>
      'tak terjangkau';

  @override
  String get xrayTitle =>
      'X-ray';

  @override
  String get xrayEntryHint =>
      'Halaman khusus koneksi publik: sumber bawaan sudah siap — tambahkan langganan atau tautanmu sendiri, uji servernya, dan pilih yang tercepat.';

  @override
  String get engineFirefoxNote =>
      'Koneksi kini berjalan dengan mesin Publik; opsi di bagian ini hanya membentuk koneksi Firefox dan tidak berlaku untuk mesin Publik.';

  @override
  String get urTransports => 'Transport';

  @override
  String get urTransportUnused => 'Tidak terpakai';

  @override
  String get urIpFamilyDual => 'Dualstack';

  @override
  String get urIpFamilyV4 => 'IPv4';

  @override
  String get urIpFamilyV6 => 'IPv6';

  @override
  String get urSplitStarter => '0 aplikasi terpisah';

  @override
  String urSplitRulesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aturan pemisahan',
      one: '1 aturan pemisahan',
    );
    return '$_temp0';
  }

  @override
  String get urStatsLocal => 'Statistik lokal';

  @override
  String get urDirectTraffic => 'Trafik langsung';

  @override
  String get urDnsCard => 'DNS khusus';

  @override
  String get urDnsRowDoh => 'DNS over HTTPS';

  @override
  String get urDnsRowDot => 'DNS over TLS';

  @override
  String get urDnsRowPlain => 'DNS tanpa enkripsi';

  @override
  String get urDnsRowLocal => 'DNS lokal';

  @override
  String get urOn => 'Aktif';

  @override
  String get urOff => 'Nonaktif';

  @override
  String get urDnsAdguard => 'AdGuard (pemblokir iklan)';

  @override
  String get urDnsBlocker => 'Pemblokir iklan dan pelacak';

  @override
  String get urDnsBlockerNote =>
      'Memeriksa setiap nama dengan daftar blokir, di samping pilihan DNS apa pun.';

  @override
  String get wn74 =>
      'Laci membawa bagian statistik milik aslinya: bilah transport dan keluarga alamat di bawah grafik langsung, baris aplikasi terpisah, kartu trafik lokal, dan kartu DNS khusus dengan halamannya sendiri — prasetel, daftar manual, dan pemblokir iklan.';

  @override
  String get urNotConnectedMap => 'Tidak terhubung';

  @override
  String get urProfile => 'Akun';

  @override
  String get urUsageUsed => 'Terpakai';

  @override
  String get urUsageAvailable => 'Tersedia';

  @override
  String get wn75 =>
      'Desain ur kini menjadi milik aplikasi: kapsul kaca melayang memandu navigasi secara bawaan, dengan kapsul geser dan bilah klasik di sisinya pada pengaturan; bola berputar ke negara tempat terowongan berdiri; laci mengenakan akun dengan bilah pakainya; dan teks setiap kartu terbaca utuh, tak ada lagi kata terpotong.';

  @override
  String get wn76Mark =>
      'Tanda baru aplikasi: bola dunia piksel — dunia pada kisi persegi, seperti yang digambar desain ur, dengan satu piksel biru tempat terowongan berdiri — pada ikon launcher, ikon desktop, dan halaman Tentang.';

  @override
  String get wn76Nav =>
      'Navigasi kembali ke bilah klasik, lebih bersih dari sebelumnya: garis merah muda ramping meluncur di bawah tepi atas bilah ke tab yang dipilih. Tampilan melayang pergi, bersama baris pengaturannya.';

  @override
  String get wn76Button =>
      'Tombol sambungkan mempertahankan bentuknya dan mendapat detail: seulas cahaya di tepi atas isian, cahaya lembut di bawahnya, peralihan halus antara keadaan, dan titik hijau hidup di samping kata selagi terowongan berdiri.';

  @override
  String get wn77Mark =>
      'Ikon resmi aplikasi kembali: wordmark di atas ubin malamnya, tempat bola piksel berdiri satu versi — di launcher, ikon desktop, dan dokumen.';

  @override
  String get wn77Notes =>
      'Catatan aplikasi terbaca seperti catatan lagi: tanda di piringan tenangnya, kata di tengah dengan huruf aplikasi sendiri, tanpa garis bawah atau huruf asing yang menyala dari halaman di bawah.';

  @override
  String get wn77Button =>
      'Tombol sambung menjawab begitu terowongan berdiri: tak lagi menunggu di belakang uji konfirmasi. Jalan yang kembali terblokir tetap berkata \'menyambung\'.';

  @override
  String get wn77Globe =>
      'Bola kini menggiring kameranya ke negara tempat terowongan: yang kecil mendekat dalam, yang lebar tinggal di tempat, dan kamera mundur saat terowongan tidur.';

  @override
  String get wn77Bar =>
      'Cahaya bilah klasik mengikuti tab yang dipilih: cahaya lembut meluncur di belakang ikon, dan ikon naik dalam cahayanya sendiri.';

  @override
  String get wn78Globe =>
      'Glob kembali menjadi dirinya: bola utuh dengan negara terowongan di bawah titik bercincinnya — zum dalam yang mengatakannya jadi peta datar sudah pergi.';

  @override
  String get wn78Sections =>
      'Setiap bagian laci utama datang dengan langkahnya sendiri: setiap kartu naik ke tempatnya satu ketukan setelah kartu di atasnya.';

  @override
  String get wn78Servers =>
      'Halaman server memakai kartu desain sendiri: ubin nyaris hitam bertepi rambut, negara pilihan dilingkari pink, dan dua pilihan otomatis sebagai tanda vektor yang bersih.';

  @override
  String get wn78Notes =>
      'Notifikasi mengambang mendapat dua tanda baru yang menggambar dirinya: panah penyegaran yang saling mengejar dan panah yang mendarat di baki simpan.';

  @override
  String get wn78Nav =>
      'Cahaya bilah bernapas: aura kursi terpilih mengembang dan tenang, ikon menyerahkan garisnya ke isian, dan helai pink meluncur dengan pegas lembut.';

  @override
  String get urWifiGuard => 'Penjaga Wi-Fi';

  @override
  String get urWifiGuardDesc =>
      'Terowongan mengikuti jaringan milik ponsel sendiri: menyambung dirinya di mana Anda izinkan, dan mundur di jaringan yang Anda percayai.';

  @override
  String get urWifiGuardNow => 'Jaringan sekarang';

  @override
  String get urWifiGuardNetCell => 'Data seluler';

  @override
  String get urWifiGuardHidden => 'Nama disembunyikan sistem';

  @override
  String get urWifiGuardTunnelOn => 'Terowongan nyala';

  @override
  String get urWifiGuardTunnelOff => 'Terowongan mati';

  @override
  String get urWifiGuardWillConnect =>
      'Penjaga akan menyambung di sini sendiri.';

  @override
  String get urWifiGuardOn => 'Terowongan berdiri di sini.';

  @override
  String get urWifiGuardLeaving => 'Penjaga akan mematikan terowongan di sini.';

  @override
  String get urWifiGuardStaysOff => 'Terowongan menjauh dari jaringan ini.';

  @override
  String get urWifiGuardIdle => 'Tidak ada aturan yang minta apa pun di sini.';

  @override
  String get urWifiGuardRules => 'Aturan';

  @override
  String get urWifiRuleWifi => 'Menyambung di Wi-Fi';

  @override
  String get urWifiRuleWifiHint =>
      'Saat ponsel memasuki Wi-Fi yang tak dipercaya, terowongan bangun dengan sendirinya.';

  @override
  String get urWifiRuleCell => 'Menyambung di data seluler';

  @override
  String get urWifiRuleCellHint =>
      'Saat ponsel kembali ke data seluler, terowongan bangun dengan sendirinya.';

  @override
  String get urWifiRuleLeave => 'Mundur di jaringan terpercaya';

  @override
  String get urWifiRuleLeaveHint =>
      'Di jaringan yang ditandai terpercaya di bawah, terowongan mundur — rumah tetap rumah.';

  @override
  String get urWifiGuardTrusted => 'Jaringan terpercaya';

  @override
  String get urWifiGuardTrustedEmpty =>
      'Belum ada yang dipercaya. Masuki Wi-Fi yang Anda percayai lalu tandai di sini.';

  @override
  String get urWifiGuardAdd => 'Percayai jaringan ini';

  @override
  String get urWifiGuardLocation =>
      'Android menyembunyikan nama jaringan selama izin lokasi belum ada — penjaga memerlukannya untuk membedakan jaringan. Posisi tak pernah dibaca.';

  @override
  String get urWifiGuardAllow => 'Izinkan lokasi';

  @override
  String get urWifiGuardNote =>
      'Penjaga mendengar selama aplikasi hidup: dengan terowongan nyala ia selalu bangun, dan dengan terowongan mati ia menjawab selama aplikasi masih terbuka atau tinggal di terbaru. Kebukaan aplikasi berikutnya memasang aturan pada jaringan yang dihuni ponsel. Mematikan dengan tangan dari aplikasi sendiri menenangkan aturan sambung di jaringan yang sama selama setengah jam.';

  @override
  String get wn79Guard =>
      'Penjaga Wi-Fi: terowongan mengikuti jaringan milik ponsel — menyambung sendiri di Wi-Fi yang tak Anda tandai, bangun di data seluler saat Anda minta, dan mundur di jaringan terpercaya.';

  @override
  String get wn79Nav =>
      'Bilah berkuda: rambut pilihan meninggalkan kursinya sebagai komet — pita merah muda yang mengulur bersama perjalanan dan mendarat sebagai rambut yang rapi — tab beranda memikul titik milik terowongan (hijau selagi sesi berdiri, kuning kalau sedang berjalan), dan halaman kini masuk dari sisi yang dipilih jari.';

  @override
  String get wn80Charts =>
      'Grafik sesi bergerak lagi: jendela kirim-terima dan grafik lalu lintas langsung kini maju mengikuti detik, padahal sebelumnya terpaku pada bingkai pertama.';

  @override
  String get wn80Home =>
      'Halaman utama terasa lebih ringan dan bergerak lebih halus: titik status bernapas saat koneksi dibuat, laju langsung meluncur di antara tanda-tandanya, bilang kuota melangkah ke tempatnya, grafik memakai isian yang memudar dengan tepi bercahaya, dan setiap halaman terbuka dengan satu gerakan lembut.';

  @override
  String get wn81Fixes =>
      'Panduan baterai dan pemakaian per-ap kini mendengar kepulangan: beri izin, kembali, dan halaman langsung bilang — tak perlu dibuka lagi. Halaman log mengatakan saat inti tiada alih-alih membuka kotak kosong, menyimpan baris terakhir sesi, dan log bisa dibagikan utuh dari ponsel.';

  @override
  String get wn81Nav =>
      'Bilah mendapat percikan pendaratan: saat komet pemilihan menyentuh kursi pilihan, sebuah cincin kecil beserta sinarnya membuka lalu memudar. Dan pada bahasa kanan-ke-kiri, komet kini mendarat di bawah kursi yang jari benar-benar pilih — rambut dan cahaya dulu tak sepaham di sana.';

  @override
  String get wn81About =>
      'Halaman Tentang memakai ruangnya sendiri: logo bernapas dalam cincin warna tema, nama dibaca dengan suara display, versi duduk sebagai chip, dan catatan Play Protect berdiri di belakang perisainya sendiri.';

  @override
  String get wn81Font =>
      'Kata-kata memakai suara baru: Rubik, wajah bulatnya, membawa bahasa-bahasa Latin dan Rusia, dan Lalezar — suara poster — membawa judul Persia dan Arab. Setiap bahasa tetap terbaca utuh dalam wajah yang aplikasi bawa.';

  @override
  String get urShareFailed =>
      'Berbagi gagal diatur — inti tidak menjawab. Sambungkan VPN lalu coba lagi.';

  @override
  String get urWifiGuardLocationOff =>
      'Izin ada, tetapi layanan lokasi sistem mati — Android menyembunyikan nama Wi-Fi sampai layanan itu dinyalakan. Nyalakan lokasi, lalu kembali.';

  @override
  String get urWifiGuardOpenLocation => 'Buka pengaturan lokasi';

  @override
  String get wn82Fixes =>
      'Halaman pemakaian kini berdiri di daftar milik sistem sendiri: manifest menyatakan izin akses pemakaian, jadi aplikasi muncul di «Aplikasi dengan akses pemakaian» dan sakelarnya akhirnya bisa dinyalakan. Berbagi hotspot dan penjaga Wi-Fi berbicara dengan kata-kata alih-alih teks pengecualian, dan sang penjaga membawa pintu ke layanan lokasi saat nama Wi-Fi tersembunyi di belakangnya. Halaman penggunaan kini memandu izin langkah demi langkah — tembok setelan terbatas Android untuk aplikasi yang dipasang di luar toko memiliki panduan dua langkahnya sendiri, dan pintu sistem hanya selebar satu ketukan. Catatan penjaga Wi-Fi terbuka selebar penuh kartu, bukan kolom sesak, cincin bilah berjalan antar tab, lembar layar utama menjaga jarak napas darinya, dan halaman Tentang memakai satu kartu tenang untuk tiap hal.';

  @override
  String get wn82Improved =>
      'Halaman tentang memakai tata letak pembuatnya sendiri: wordmark di piringan putihnya — cincin halo pergi — nama, chip versi, dan catatan dalam satu kolom yang rapi. Navigasi kini melayang: dok di atas kaki layar, kursi terpilih memakai cincin gradien milik aplikasi.';

  @override
  String get wn82Added =>
      'Mode terang menjangkau setiap halaman: siang desain ur adalah malamnya yang dibaca ulang di atas kertas — kartu putih di atas tanah pucat, pink dan biru yang sama diperdalam cukup untuk tetap terbaca. Pilihan Terang di pengaturan tema kini berlaku seperti katanya.';

  @override
  String get urShareHint => 'Serahkan terowongan ke perangkat di hotspot Anda';

  @override
  String get urShareHotspotOn => 'Hotspot menyala';

  @override
  String get urShareHotspotOff => 'Hotspot mati';

  @override
  String get urShareNoAddress =>
      'Nyalakan hotspot — alamat langsung muncul di sini';

  @override
  String get urSharePort => 'Port';

  @override
  String get urShareQr => 'Arahkan kamera perangkat lain ke sini';

  @override
  String get urShareCopySocks => 'Salin sebagai SOCKS5';

  @override
  String get urShareSend => 'Bagikan alamat';

  @override
  String get accountsGuideUnlimited =>
      'Akun Firefox saat ini punya kuota tanpa batas.';

  @override
  String get delayFromLastTest => 'Dari tes sebelumnya';

  @override
  String get signInDns =>
      'DNS tidak menjawab. Aktifkan DNS sistem di Pengaturan, atau atur ulang pengaturan.';

  @override
  String get settingsNoMatch => 'Tidak ada yang cocok';

  @override
  String get noLocationAnswered =>
      'Server diblokir di internet ini. Tekan tombol sambung di halaman utama; aplikasi akan menemukan sendiri jalan untuk melewati blokir. Lalu uji lagi.';

  @override
  String get dataUsage => 'Penggunaan data';

  @override
  String get usageYesterday => 'Kemarin';

  @override
  String get usageNone => 'Belum ada yang digunakan.';

  @override
  String get usageDown => 'Unduh';

  @override
  String get usageUp => 'Unggah';

  @override
  String get usageVpn => 'Lalu lintas VPN';

  @override
  String get usageDirect => 'Lalu lintas langsung';

  @override
  String get usageReset => 'Atur ulang penggunaan data';

  @override
  String get usageResetTitle => 'Atur ulang penggunaan data';

  @override
  String get usageResetBody =>
      'Statistik penggunaan semua hari akan dihapus dan tidak dapat dibatalkan.';

  @override
  String get usageResetConfirm => 'Atur ulang';

  @override
  String get usageAll => 'Semua';

  @override
  String usagePage(int page, int pages) {
    return 'Halaman $page dari $pages';
  }

  @override
  String get usageNewer => 'Hari lebih baru';

  @override
  String get usageOlder => 'Hari lebih lama';

  @override
  String delayProgress(int done, int total) {
    return '$done dari $total diuji';
  }

  @override
  String get stopDelayTest => 'Hentikan';

  @override
  String get showAppModeSwitch => 'Ganti mode VPN dengan cepat';

  @override
  String get autostartShowsWindow => 'Tampilkan jendela aplikasi';

  @override
  String get monthlyData => 'Kuota';

  @override
  String get appClipboardImport => 'Impor dari papan klip';

  @override
  String get appClipboardExport => 'Ekspor ke papan klip';

  @override
  String get appClipboardUnavailable => 'Papan klip tidak dapat diakses.';

  @override
  String get appClipboardNoMatches =>
      'Tidak ada aplikasi terinstal yang cocok dengan nama paket di papan klip.';

  @override
  String get appClipboardMerge => 'Gabungkan';

  @override
  String get appClipboardReplace => 'Ganti';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ditemukan $count aplikasi terinstal yang cocok. Tambahkan ke pilihan saat ini atau ganti pilihan?',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikasi diimpor.',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nama paket disalin.',
    );
    return '$_temp0';
  }

  @override
  String get modeAllApps => 'Semua aplikasi';

  @override
  String get modeAllAppsHint => 'Semua aplikasi lewat VPN';

  @override
  String get modeSelectedApps => 'Aplikasi terpilih';

  @override
  String get modeSelectedAppsHint => 'Hanya aplikasi terpilih';

  @override
  String selectedAppsCount(String count) {
    return 'Aplikasi terpilih  $count';
  }

  @override
  String get autoSelectApps => 'Pilih otomatis aplikasi Iran';

  @override
  String get autoSelectTitle => 'Aplikasi Iran ditemukan';

  @override
  String get autoSelectExplain => 'Ini tampak seperti layanan Iran: nama yang dikenal, paket di bawah .ir Iran, dan aplikasi bernama Persia. Hilangkan centang yang tak diinginkan.';

  @override
  String autoSelectConfirm(int count) {
    return 'Pilih $count';
  }

  @override
  String get autoSelectNone => 'Tidak ada aplikasi Iran di ponsel ini';

  @override
  String autoSelectSelected(int count) {
    return '$count aplikasi Iran dipilih';
  }

  @override
  String get wn241Bar => 'Bilah aplikasi beranda, milik aplikasi asli: semua aplikasi, yang dipilih, dan proksi; jumlahnya membuka halamannya.';

  @override
  String get wn241Auto => 'Pilihan otomatis: aplikasi Iran ditemukan dan dipilih dengan satu ketukan.';

  @override
  String get wn241Cards => 'Tata letak dan masuk kartu lebih ringan dan bersih di semua desain; teks dengan kata utuhnya.';

  @override
  String get wn241Lag => 'Aplikasi melangkah lebih ringan: polling kosong dan gambar ulang yang membuatnya tersendat sudah pergi.';

  @override
  String get wn241Engine => 'Bagian mesin publik pergi; aplikasi hanya berjalan di relay Mozilla.';

  @override
  String get allTrafficThroughVpn => 'Semua lalu lintas ponsel lewat VPN.';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'Saat jaringan Anda memblokir Mozilla, koneksi melewati WARP dari Cloudflare.';

  @override
  String get warpUnavailable => 'WARP tidak disertakan dalam versi ini.';

  @override
  String get warpServer => 'Server WARP';

  @override
  String get warpSitesSee => 'Yang dilihat situs';

  @override
  String get warpLog => 'Log WARP';

  @override
  String get warpHelped => 'Tersambung melalui WARP';

  @override
  String get warpNetwork => 'Jaringan Anda';

  @override
  String get warpTest => 'Uji WARP';

  @override
  String get warpTesting => 'Menguji…';

  @override
  String get warpTestFailed => 'Tidak berfungsi';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'Jalur keluar WARP sendiri';

  @override
  String get warpLogCopy => 'Salin log';

  @override
  String get warpLogClear => 'Hapus log';

  @override
  String get warpPath => 'Jalur koneksi';

  @override
  String get warpOnlyWarnTitle => 'Pakai WARP saja?';

  @override
  String get warpOnlyWarn =>
      'Mozilla tidak akan dipakai, dan semua koneksi lewat WARP. Anda yakin?';

  @override
  String get warpOnlyConfirm => 'Nyalakan';

  @override
  String get failWarp => 'WARP sedang mencari jalur koneksi. Harap tunggu.';

  @override
  String get upstreamProxyTest => 'Uji';

  @override
  String get upstreamProxyWorks => 'Proxy berfungsi';

  @override
  String get upstreamProxyNoAnswer =>
      'Tidak ada balasan melalui proxy ini. Periksa alamat, port, dan info masuknya.';

  @override
  String get warpMode => 'Mode WARP';

  @override
  String get warpModeAuto => 'Otomatis';

  @override
  String get warpModeAutoHint =>
      'Terhubung langsung ke Mozilla dulu, lalu lewat WARP jika gagal.';

  @override
  String get warpModeAlways => 'Selalu lewat WARP';

  @override
  String get warpModeAlwaysHint => 'Koneksi ke Mozilla selalu lewat WARP.';

  @override
  String get warpModeOnly => 'Hanya WARP';

  @override
  String get warpModeOnlyHint => 'Mozilla dilewati dan semuanya lewat WARP.';

  @override
  String get warpModeOff => 'Mati';

  @override
  String get warpModeOffHint => 'WARP tidak dipakai.';

  @override
  String get failWarpGaveUp => 'WARP gagal tersambung. Coba lagi.';

  @override
  String get resetSettings => 'Atur ulang pengaturan';

  @override
  String get resetSettingsText => 'Yakin ingin kembali ke pengaturan bawaan?';

  @override
  String get reset => 'Atur ulang';

  @override
  String get resetSettingsDone => 'Pengaturan diatur ulang';

  @override

  @override

  @override
  String get profileTitle => 'Profil koneksi';

  @override
  String get profileCustom => 'Kustom';

  @override
  String get profileStandard => 'Standar';

  @override
  String get profileStandardHint => 'Pengaturan bawaan aplikasi — semuanya seimbang';

  @override
  String get profileGaming => 'Game';

  @override
  String get profileGamingHint => 'Latensi langsung di beranda, ping lebih segar, layar tetap menyala';

  @override
  String get profileStability => 'Stabilitas maksimum';

  @override
  String get profileStabilityHint => 'Terhubung kembali sendiri dan ping tetap segar';

  @override
  String get profileSaver => 'Penghemat baterai';

  @override
  String get profileSaverHint => 'Animasi dan pulsa dikurangi, baterai lebih tahan lama';

  @override
  String get urSectionNotifications => 'Notifikasi & umpan balik';

  @override
  String get urSectionSession => 'Sesi';

  @override

  @override
  String get wn243Profiles => 'Profil koneksi: standar, game, stabilitas maksimum, dan penghemat baterai, tiap paket diterapkan sekali ketuk';

  @override

  @override
  String get wn243UrSections => 'Perapian pengaturan: sakelar umum terbagi ke bagiannya — notifikasi & umpan balik, sesi — sambung-ulang bergabung ke proteksi';

  @override
  String get wn244Pause => 'Jeda terowongan: 15 menit, 30 atau satu jam — koneksi terputus dan kembali sendiri saat waktunya habis; mulai ulang tidak membatalkan jeda';

  @override
  String get wn244HeadsUp => 'Peringatan batas data: satu baris lembut saat sesi melewati 85% batasnya — masih ada waktu untuk memutuskan';

  @override
  String get wn244Map => 'Negara terpilih di peta terbaca dari garis batasnya saja — bendera dihapus, dan cahaya lembut warna status bernapas di bawah garis';

  @override
  String get wn244Arrival => 'Cahaya koneksi: kata menunggu membawa kilau berjalan, koneksi yang terkonfirmasi melembarkan satu cincin dari kapsulnya, dan kartu halaman utama menjawab sentuhan dengan pegas';

  @override
  String get wn244Look => 'Tampilan «Ekspresif» pensiun: ia memakai bahasa Material You milik desain pixel, dan pemakainya kini memakai pixel';

}
