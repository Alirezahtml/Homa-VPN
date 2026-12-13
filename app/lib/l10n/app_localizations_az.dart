// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get appTitle => 'Homa VPN';

  @override
  String get slideToConnect => 'Qoşulmaq üçün sürüşdür';

  @override
  String get slideToDisconnect => 'Ayırmaq üçün sürüşdür';

  @override
  String get navOverview => 'İcmal';

  @override
  String get navAccounts => 'Hesablar';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get stateConnected => 'Qoşulub';

  @override
  String get stateConnecting => 'Qoşulur…';

  @override
  String get stateWaiting => 'Gözləyir';

  @override
  String get waitingForAccount =>
      'Qoşulmaq üçün Hesablar səhifəsində Firefox Account əlavə edin.';

  @override
  String get waitingForEnabledAccount =>
      'Bütün hesablar söndürülüb. Hesablar səhifəsində birini yandırın.';

  @override
  String get stateError => 'Xəta';

  @override
  String get stateUnknown => 'Naməlum';

  @override
  String get restartProxy => 'Proksini yenidən başlat';

  @override
  String copied(String value) {
    return '$value kopyalandı';
  }

  @override
  String get activeAccount => 'Aktiv hesab';

  @override
  String get noActiveAccount => 'Aktiv hesab yoxdur';

  @override
  String get quotaNotRead => 'Trafik hələ yoxlanılmayıb';

  @override
  String get unlimited => 'Limitsiz';

  @override
  String usedOf(String used, String limit) {
    return '$used / $limit istifadə olunub';
  }

  @override
  String resets(String date) {
    return '$date tarixində sıfırlanır';
  }

  @override
  String switchAt(int percent) {
    return '$percent%-də hesab dəyişir';
  }

  @override
  String get publicIp => 'Xarici IP';

  @override
  String get testConnection => 'Bağlantını yoxla';

  @override
  String get testing => 'Yoxlanılır…';

  @override
  String get testFailed => 'Uğursuz';

  @override
  String milliseconds(int value) {
    return '$value ms';
  }

  @override
  String get justNow => 'indicə';

  @override
  String minutesAgo(int n) {
    return '$n dəq əvvəl';
  }

  @override
  String hoursAgo(int n) {
    return '$n saat əvvəl';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün əvvəl',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return 'saat $time';
  }

  @override
  String durationDays(int d, int h) {
    return '${d}g ${h}s';
  }

  @override
  String durationHours(int h, int m) {
    return '${h}s ${m}dəq';
  }

  @override
  String durationMinutes(int m, int s) {
    return '${m}dəq ${s}san';
  }

  @override
  String durationSeconds(int s) {
    return '${s}san';
  }

  @override
  String accountsGuide(String size) {
    return 'Hər Firefox Account-un ayda $size trafiki var. Bir neçə hesab əlavə edə bilərsiniz: biri bitəndə tətbiq özü növbətiyə keçir.';
  }

  @override
  String accountsOrderNote(int percent) {
    return 'Bu siyahının sırası ilə: hər hesab $percent%-dək, sonuncu isə datası bitənədək.';
  }

  @override
  String get addAccount => 'Hesab əlavə et';

  @override
  String lowQuotaNotice(String size) {
    return 'Bu hesabın trafiki bitmək üzrədir. Daha bir hesab əlavə etsəniz, $size əlavə trafikiniz olacaq.';
  }

  @override
  String get noAccounts => 'Hələ hesab yoxdur';

  @override
  String get noAccountsHint => 'Qoşulmaq üçün Firefox Account əlavə edin.';

  @override
  String get delayTestFailed =>
      'Serverlərin gecikməsi ölçülə bilmədi. İnterneti yoxlayın.';

  @override
  String get createAccountTitle => 'Firefox Account hesabınız yoxdur?';

  @override
  String get createAccountHint =>
      'accounts.firefox.com saytında pulsuz hesab yaradın, sonra qayıdıb «Hesab əlavə et» düyməsini basın.';

  @override
  String get moveUp => 'Yuxarı';

  @override
  String get moveDown => 'Aşağı';

  @override
  String get statusActive => 'Aktiv';

  @override
  String get statusReady => 'Hazır';

  @override
  String get statusNeedsSignIn => 'Giriş lazımdır';

  @override
  String get statusReserved => 'Ehtiyatda';

  @override
  String get statusUnavailable => 'Əlçatmaz';

  @override
  String statusUnavailableUntil(String date) {
    return '$date tarixinədək əlçatmaz';
  }

  @override
  String get statusDisabled => 'Deaktiv';

  @override
  String get statusEnabled => 'Aktiv';

  @override
  String get useNow => 'İndi istifadə et';

  @override
  String get signInAgain => 'Yenidən daxil ol';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'Bu hesabın həcmi $percent%-ə çatdı və növbəti hesab aktivləşdi.';
  }

  @override
  String get reasonQuotaExhausted =>
      'Bu ayın trafiki bitib; aylıq sıfırlamadan sonra yenidən istifadə olunur.';

  @override
  String get reasonSignInRequired =>
      'Bu hesabdan istifadə etmək üçün yenidən daxil olun.';

  @override
  String get reasonSignInConfirm =>
      'Mozilla girişin təsdiqini istəyir: «Yenidən daxil ol» düyməsini basın (yalnız kod lazımdır).';

  @override
  String reasonSignInFailed(String detail) {
    return 'Avtomatik giriş alınmadı ($detail). Yenidən daxil olun.';
  }

  @override
  String reasonSignInWait(String time) {
    return 'Son avtomatik giriş qısa müddət sonra işləməyi dayandırdı; növbəti cəhd saat $time-dadır.';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'Avtomatik giriş başa çatmadı ($detail); saat $time-da yenidən cəhd ediləcək.';
  }

  @override
  String get reasonNotEntitled =>
      'Mozilla bu hesabı qəbul etmədi; sonra yenidən cəhd ediləcək.';

  @override
  String get more => 'Daha çox';

  @override
  String get refreshQuota => 'Trafiki yenilə';

  @override
  String get remove => 'Sil';

  @override
  String get removeTitle => 'Hesab silinsin?';

  @override
  String removeBody(String name) {
    return '$name və onun saxlanmış giriş məlumatları bu kompüterdən silinəcək. Sonra yenidən əlavə edə bilərsiniz.';
  }

  @override
  String get unlimitedQuota => 'Limitsiz trafik';

  @override
  String get signInTitle => 'Giriş';

  @override
  String get signInIntro => 'Firefox Account ilə daxil olun.';

  @override
  String get email => 'E-poçt';

  @override
  String get emailInvalid => 'Hesabın e-poçt ünvanını daxil edin';

  @override
  String get password => 'Parol';

  @override
  String get passwordEmpty => 'Parolu daxil edin';

  @override
  String get show => 'Göstər';

  @override
  String get hide => 'Gizlət';

  @override
  String get signIn => 'Daxil ol';

  @override
  String get continueLabel => 'Davam et';

  @override
  String get done => 'Hazır';

  @override
  String get close => 'Bağla';

  @override
  String get noBrowserTitle => 'Bu cihazda brauzer yoxdur';

  @override
  String get noBrowserText =>
      'Bu ünvanı telefonunuzda və ya kompüterinizdə açın:';

  @override
  String get cancel => 'Ləğv et';

  @override
  String get tryAgain => 'Yenidən cəhd et';

  @override
  String get signingIn => 'Daxil olunur…';

  @override
  String get accountReady => 'Hesab hazırdır';

  @override
  String get accountReadyHint => 'Hesablar siyahısının sonuna əlavə olundu.';

  @override
  String get captchaLabel => 'Şəkildəki simvollar';

  @override
  String get codeLabel => 'Kod';

  @override
  String get captchaBroken => 'CAPTCHA şəkli göstərilə bilmədi.';

  @override
  String stepEmailCode(String email) {
    return 'Mozilla $email ünvanına kod göndərdi. Onu buraya daxil edin.';
  }

  @override
  String get stepTotp => 'Autentifikator tətbiqindəki kodu daxil edin.';

  @override
  String stepUnblockCode(String email) {
    return 'Mozilla bu girişi şübhəli hesab etdi və $email ünvanına blokdan çıxarma kodu göndərdi. Onu buraya daxil edin.';
  }

  @override
  String get stepCaptcha => 'Şəkildəki simvolları yazın.';

  @override
  String stepEmailLink(String email) {
    return 'Mozilla-nın $email ünvanına göndərdiyi təsdiq linkini açın. Sonra hər şey avtomatik davam edəcək.';
  }

  @override
  String get signInFailed => 'Hesab əlavə olunmadı.';

  @override
  String get signInCancelled => 'Giriş ləğv edildi.';

  @override
  String get signInNoAccount => 'Bu e-poçtla Firefox Account yoxdur.';

  @override
  String get signInNoAccountHint =>
      'E-poçtu yoxlayın və ya bu e-poçtla Mozilla saytında pulsuz Firefox Account yaradın, onu poçt qutunuzdan təsdiqləyin, sonra buraya əlavə edin.';

  @override
  String get createAccountButton => 'Firefox Account yarat';

  @override
  String get signInWrongPassword => 'Şifrə səhvdir.';

  @override
  String get signInNoPassword =>
      'Bu hesabın şifrəsi yoxdur: Google və ya Apple ilə giriş vasitəsilə yaradılıb. Şifrə təyin edin, sonra onunla burada daxil olun.';

  @override
  String get setPasswordButton => 'Şifrə təyin et';

  @override
  String get signInTooManyAttempts =>
      'Çox cəhd edildi. Bir az gözləyin və yenidən cəhd edin.';

  @override
  String get signInUnblockRejected =>
      'Blokdan çıxarma kodu qəbul olunmadı. Mozilla-nın son məktubundakı kodu istifadə edin.';

  @override
  String get signInWrongCode =>
      'Kod səhvdir və ya vaxtı keçib. Mozilla-nın son məktubundakı kodu istifadə edin; yeni kod göndəriləndə köhnəsi işləmir.';

  @override
  String get signInWrongTotp =>
      'Kod səhvdir. Autentifikator tətbiqinin indi göstərdiyi kodu daxil edin.';

  @override
  String get signInTooManyCodes =>
      'Çox səhv kod daxil edildi. Girişə yenidən başlayın.';

  @override
  String get signInTimedOut => 'Giriş çox uzun çəkdi. Yenidən başlayın.';

  @override
  String get signInNetwork =>
      'Mozilla-ya qoşulmaq mümkün olmadı. İnterneti yoxlayın və yenidən cəhd edin.';

  @override
  String get coreConnecting => 'Nüvəyə qoşulur…';

  @override
  String get coreLost => 'Nüvə ilə əlaqə kəsildi. Yenidən cəhd edilir…';

  @override
  String get cantReachCore => 'Nüvəyə qoşulmaq mümkün deyil';

  @override
  String get startingCore => 'Nüvə işə salınır…';

  @override
  String get retry => 'Yenidən cəhd et';

  @override
  String errNoCore(String path) {
    return 'Nüvə proqramı tətbiqin yanında tapılmadı ($path).';
  }

  @override
  String errCoreExited(String detail) {
    return 'Nüvə dayandı: $detail';
  }

  @override
  String get errNotAnswering => 'Nüvə cavab vermir.';

  @override
  String get errRefused =>
      'Nüvə tətbiqi qəbul etmədi; ola bilsin ki, o, tətbiqin başqa nüsxəsinə aiddir.';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get sectionGeneral => 'Ümumi';

  @override
  String get language => 'Dil';

  @override
  String get languageSystem => 'Sistem dili';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açıq';

  @override
  String get themeDark => 'Tünd';

  @override
  String get closeBehavior => 'Pəncərə bağlananda';

  @override
  String get closeAsk => 'Hər dəfə soruş';

  @override
  String get closeTray => 'Saatın yanında gizlət';

  @override
  String get closeQuit => 'Tətbiqdən çıx';

  @override
  String get sectionConnection => 'Bağlantı';

  @override
  String get localProxy => 'Lokal proksi';

  @override
  String get systemProxy => 'Sistem proksisi';

  @override
  String get sectionRouting => 'Marşrutlaşdırma';

  @override
  String get routingDirect => 'Yerli saytlar üçün birbaşa bağlantı';

  @override
  String get routingDirectHint =>
      'Seçilmiş ölkənin saytları və IP-ləri VPN-dən keçmir: daha sürətli açılır və trafikə qənaət olunur.';

  @override
  String get region => 'Ölkə';

  @override
  String get regionIr => 'İran';

  @override
  String get regionCn => 'Çin';

  @override
  String get regionRu => 'Rusiya';

  @override
  String get regionAf => 'Əfqanıstan';

  @override
  String get regionTr => 'Türkiyə';

  @override
  String get regionId => 'İndoneziya';

  @override
  String get regionBr => 'Braziliya';

  @override
  String get regionNone => 'Heç biri';

  @override
  String get saved => 'Saxlanıldı';

  @override
  String get dataFolder => 'Məlumat qovluğu';

  @override
  String get openFolder => 'Qovluğu aç';

  @override
  String get unofficialNote =>
      'Qeyri-rəsmi tətbiq. Mozilla ilə əlaqəsi yoxdur.';

  @override
  String get closeTitle => 'Pəncərə bağlansın?';

  @override
  String get closeBody =>
      'Saatın yanında gizlədiləndə VPN qoşulu qalır. Tətbiqdən çıxanda isə VPN söndürülür.';

  @override
  String get rememberChoice => 'Seçimimi yadda saxla';

  @override
  String get minimizeToTray => 'Saatın yanında gizlət';

  @override
  String get quit => 'Çıx';

  @override
  String get trayOpen => 'Aç';

  @override
  String get trayQuit => 'Çıx';

  @override
  String get trayProxyOnly => 'Yalnız proksi xidməti';

  @override
  String get traySetSystemProxy => 'Sistem proksisini qur';

  @override
  String errPortInUse(String port) {
    return '$port portu başqa proqram tərəfindən istifadə olunur, buna görə tətbiq nüvəyə qoşula bilmir.';
  }

  @override
  String proxyPortInUse(String port) {
    return '$port portu başqa proqram tərəfindən istifadə olunur, buna görə proksi işə düşə bilmir.';
  }

  @override
  String get changePort => 'Portu dəyiş';

  @override
  String get portDialogTitle => 'Port seçin';

  @override
  String portDialogBody(String port) {
    return '$port portu məşğuldur. Aşağıda boş port təklif olunur; başqasını da yaza bilərsiniz.';
  }

  @override
  String get portChangeBody =>
      'Tətbiqlər bu porta qoşulur. 1024 ilə 65535 arasında bir port seçin.';

  @override
  String get portLabel => 'Port';

  @override
  String get portInvalid => '1024-dən 65535-ə qədər port daxil edin';

  @override
  String get portBusy => 'Bu port da məşğuldur';

  @override
  String get portInUse => 'Bu portdan başqa proqram istifadə edir';

  @override
  String get save => 'Saxla';

  @override
  String get proxyPort => 'Proksi portu';

  @override
  String get appPort => 'Tətbiq portu';

  @override
  String get welcomeTitle => 'Xoş gəlmisiniz';

  @override
  String get welcomeBody =>
      'Dilinizi və ölkənizi seçin. Ölkənizin saytları VPN olmadan birbaşa açılır: bu, daha sürətlidir və trafikə qənaət edir.';

  @override
  String get start => 'Başla';

  @override
  String routingSuggestTitle(String country) {
    return '$country saytları birbaşa açılsın?';
  }

  @override
  String routingSuggestBody(String country) {
    return '$country saytları və IP-ləri VPN olmadan birbaşa açılacaq. Bunu Marşrutlaşdırma bölməsində dəyişə bilərsiniz.';
  }

  @override
  String get yes => 'Bəli';

  @override
  String get notNow => 'İndi yox';

  @override
  String get navServers => 'Serverlər';

  @override
  String get navLogs => 'Loglar';

  @override
  String get realDelay => 'Real gecikmə';

  @override
  String get statElapsed => 'Müddət';

  @override
  String get statDown => 'Yüklənmə';

  @override
  String get statUp => 'Göndərmə';

  @override
  String noticePort(String port) {
    return 'Mozilla-nın proksisi $port portuna qoşulmur. Yalnız 80, 443, 8080 və 8443 portları VPN-dən keçir.';
  }

  @override
  String get noticeCommand => 'Bu bağlantı növü VPN-də dəstəklənmir.';

  @override
  String noticeTimes(int count, String time) {
    return '$count dəfə, sonuncu: $time';
  }

  @override
  String get dismiss => 'Bağla';

  @override
  String get modeRecommended => 'Tövsiyə olunan';

  @override
  String get modeFastest => 'Ən sürətli';

  @override
  String get modeRecommendedHint => 'Məkanı Mozilla sizin üçün seçir.';

  @override
  String get modeFastestHint => 'Hər qoşulanda ən az gecikməli məkan seçilir.';

  @override
  String get testDelay => 'Real gecikməni yoxla';

  @override
  String get testingDelay => 'Ölçülür…';

  @override
  String get search => 'Axtar';

  @override
  String get noAnswer => 'Cavab yoxdur';

  @override
  String testedAgo(String ago) {
    return 'Yoxlanıb: $ago';
  }

  @override
  String delaySummary(int answered, int total) {
    return '$total serverdən $answered cavab verdi';
  }

  @override
  String get noServers =>
      'Hələ server yoxdur. Nüvə Mozilla-ya qoşulandan sonra görünəcək.';

  @override
  String get levelAll => 'Hamısı';

  @override
  String get filter => 'Filtr';

  @override
  String get follow => 'Avtomatik sürüşdürmə';

  @override
  String get clear => 'Təmizlə';

  @override
  String get copyAll => 'Kopyala';

  @override
  String get logsCopied => 'Loglar kopyalandı';

  @override
  String get noLogs => 'Hələ log yoxdur.';

  @override
  String get logsCoreOff =>
      'Nüvə cavab vermir — onun jurnalı yalnız tunel işləyəndə yaşayır. Sessiyanın son sətirləri göstərilir.';

  @override
  String get logsShare => 'Paylaş';

  @override
  String get sectionAccounts => 'Avtomatik hesab dəyişmə';

  @override
  String get switchThreshold => 'Hesab dəyişmə həddi';

  @override
  String get switchThresholdHint =>
      'Trafikin bu qədəri istifadə olunanda növbəti hesaba keçilir.';

  @override
  String get signInMethod => 'Giriş üsulu';

  @override
  String get signInMethodBrowser => 'Brauzerlə giriş';

  @override
  String get signInMethodApi => 'Birbaşa giriş';

  @override
  String get browserSignInBroken => 'Giriş səhifəsi açıla bilmədi.';

  @override
  String get browserSignInBlocked =>
      'Mozilla hesabın əlavə edilməsinin son addımını tamamlamadı (HTTP 406).';

  @override
  String get browserSignInFallback => 'E-poçt və şifrə ilə giriş';

  @override
  String get backupExport => 'Ehtiyat nüsxəni saxla';

  @override
  String get backupImport => 'Ehtiyat nüsxəni idxal et';

  @override
  String backupSaved(String name) {
    return 'Saxlanıldı: $name';
  }

  @override
  String get backupImportTitle => 'Bu hesablar əlavə edilsin?';

  @override
  String get backupAccountExists =>
      'Artıq əlavə edilib; girişi fayldan alınacaq';

  @override
  String get backupImportAction => 'Əlavə et';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hesab əlavə edildi',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'DNS serverləri';

  @override
  String get dnsSystem => 'Sistem';

  @override
  String get dnsAuto => 'Avtomatik (Cloudflare, Google, Quad9)';

  @override
  String get dnsCustom => 'Fərdi';

  @override
  String get dnsCustomHint =>
      'Hər sətirdə bir: https://…/dns-query, tls://… və ya IP ünvanı.';

  @override
  String get dnsFallback => 'Lazım olsa sistem DNS-inə keç';

  @override
  String get testDns => 'DNS-i yoxla';

  @override
  String get transport => 'Protokol';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'IP versiyası';

  @override
  String get ipVersionAuto => 'Avtomatik (əvvəl IPv4, sonra IPv6)';

  @override
  String get ipVersionDual => 'Hər ikisi birlikdə (dual-stack)';

  @override
  String get ipVersionV6First => 'Əvvəl IPv6, sonra IPv4';

  @override
  String get ipVersionV4 => 'Yalnız IPv4';

  @override
  String get ipVersionV6 => 'Yalnız IPv6';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint =>
      'VPN interfeysinin paket ölçüsü, 1280-dən 9000-ə qədər. Boş: avtomatik.';

  @override
  String get tunMtuInvalid => '1280-dən 9000-ə qədər rəqəm və ya boş';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'Birbaşa';

  @override
  String get directRulesHint =>
      'Bu siyahıdakı saytlar və ünvanlar VPN olmadan, birbaşa öz internetinizlə açılır. Seçdiyiniz ölkənin qaydaları artıq buradadır: sətir əlavə edə, dəyişə və ya silə bilərsiniz. Başqa ölkə seçmək onları həmin ölkənin qaydaları ilə əvəz edir.';

  @override
  String get restoreRegionRules => 'Ölkə qaydalarını bərpa et';

  @override
  String get blockRules => 'Blokla';

  @override
  String get blockRulesHint =>
      'Bu siyahıdakı saytlar və ünvanlar ümumiyyətlə açılmır — nə birbaşa, nə də VPN ilə: reklamlar və ya heç vaxt açılmasını istəmədiyiniz saytlar üçün.';

  @override
  String get rulesTitle => 'Qaydalar';

  @override
  String get ruleSyntaxTitle => 'Qayda necə yazılır';

  @override
  String get resolveDomains => 'IP qaydalarını domenlərə də tətbiq et';

  @override
  String get routingLists => 'Geo faylları';

  @override
  String get listSource => 'Siyahı mənbəyi';

  @override
  String get listSourceCustom => 'Əl ilə təyin edilib';

  @override
  String listsUpdatedAgo(String ago) {
    return 'Yeniləndi: $ago';
  }

  @override
  String get updateLists => 'Geo fayllarını yenilə';

  @override
  String get listsUpdated => 'Geo faylları yeniləndi.';

  @override
  String get testDestination => 'Marşrutu yoxla';

  @override
  String get destinationHint => 'Sayt adı, IP ünvanı və ya URL';

  @override
  String get check => 'Yoxla';

  @override
  String get routeDirect => 'Birbaşa qoşulur';

  @override
  String get routeProxy => 'VPN-dən keçir';

  @override
  String get routeBlock => 'Bloklanıb';

  @override
  String ruleMatched(String rule) {
    return 'Qayda: $rule';
  }

  @override
  String get portRefusedNote => 'Mozilla-nın proksisi bu porta qoşulmur.';

  @override
  String get sectionAdvanced => 'Əlavə';

  @override
  String get tlsFragment => 'TLS fraqmentasiyası';

  @override
  String get tlsFragmentOff => 'Söndürülüb';

  @override
  String get tlsFragmentFirstByte => 'Birinci bayt';

  @override
  String get tlsFragmentSni => 'Server adı (SNI)';

  @override
  String get tlsFragmentFirstByteHint =>
      'TLS başlığını birinci baytda bölür (0x16)';

  @override
  String get tlsFragmentSniHint =>
      'Server adını (SNI) bir neçə TCP paketinə bölür';

  @override
  String get tlsFragmentRecord => 'TLS qeydi';

  @override
  String get tlsFragmentRecordHint =>
      'Server adını (SNI) iki TLS qeydinə bölür';

  @override
  String get tlsFragmentOffHint => 'Adi TLS bağlantısı';

  @override
  String get sectionBypass => 'Mozilla bloklanıbsa';

  @override
  String get sharedRelay => 'Paylaşılan rele';

  @override
  String get sharedRelayHint =>
      'Mozilla regionunuzu bloklayarsa tətbiqin paylaşılan relelərindən istifadə edin. Aktiv şəxsi rele üstünlük təşkil edir.';

  @override
  String get personalRelay => 'Şəxsi rele';

  @override
  String get apiRelay => 'Relay serveri';

  @override
  String get apiRelayUse => 'Relay serverindən istifadə et';

  @override
  String get apiRelayHint =>
      'Öz Cloudflare Worker-iniz və ya öz hostinqinizdəki relay.php.\nYalnız Mozilla birbaşa cavab vermədikdə istifadə olunur: ondan giriş, hesablar və server siyahısı keçir, VPN trafiki yox.';

  @override
  String get upstreamProxy => 'Yuxarı proksi';

  @override
  String get upstreamProxyOn => 'Yuxarı proksi aktivdir';

  @override
  String get upstreamProxyAddress => 'Proksi ünvanı';

  @override
  String get upstreamProxyPort => 'Port';

  @override
  String get upstreamProxyHint =>
      'Mozilla ilə bağlantı bu proksidən keçir; Mozilla-nı bloklayan və ya yavaşladan şəbəkələr üçün.\nProksi bu cihazdadırsa, onu VPN-dən kənarda saxlayın.';

  @override
  String get upstreamProxyInvalid =>
      'Proksi ünvanını daxil edin, məsələn 127.0.0.1.';

  @override
  String get upstreamProxyInvalidPort => '1-dən 65535-ə qədər port daxil edin.';

  @override
  String get upstreamProxyOwn =>
      'Bu, tətbiqin öz proksisidir. Başqasını daxil edin.';

  @override
  String get apiRelayInvalid => 'https:// ünvanı olmalıdır.';

  @override
  String get listenAddress => 'Proksiyə kim qoşula bilər';

  @override
  String get listenLocal => '127.0.0.1 · yalnız bu cihaz';

  @override
  String get listenAll => '0.0.0.0 · bütün şəbəkələr (LAN)';

  @override
  String get proxyUsername => 'Proksi istifadəçi adı';

  @override
  String get proxyPassword => 'Proksi parolu';

  @override
  String get proxyLoginHint =>
      'Tətbiqlər proksiyə bu ad və parolla qoşulmalıdır. Parolsuz istifadə üçün hər ikisini boş qoyun.';

  @override
  String get loginBothOrNone =>
      'Hər ikisini doldurun və ya hər ikisini boş qoyun.';

  @override
  String get proxyLogin => 'Proksi adı və parolu';

  @override
  String get idleSleep => 'Trafik olmayanda yuxu rejimi';

  @override
  String get sleepNever => 'Heç vaxt';

  @override
  String sleepMinutes(int count) {
    return '$count dəqiqə';
  }

  @override
  String get sleepHour => '1 saat';

  @override
  String get showPublicIp => 'Xarici IP-ni göstər';

  @override
  String get hapticFeedback => 'Bağlantı dəyişəndə titrəmə';

  @override
  String get keepScreenOn => 'Qoşulu olanda ekranı ayıq saxla';

  @override
  String get showTraffic => 'Ana səhifədə canlı trafiki göstər';

  @override
  String get speedInNotification => 'Bildirişdə sürəti göstər';

  @override
  String get liveTraffic => 'Cari sürət';

  @override
  String get totalTraffic => 'Ümumi trafik';

  @override
  String get verboseLogs => 'Ətraflı loglar';

  @override
  String get webDashboard => 'Veb panel';

  @override
  String get webDashboardOpen => 'Aç';

  @override
  String get webDashboardHint => 'Qabaqcıl ayarlar və daha çox alət';

  @override
  String numberInvalid(int min, int max) {
    return '$min ilə $max arasında rəqəm daxil edin';
  }

  @override
  String get notifySwitchedTitle => 'Hesab dəyişdi';

  @override
  String notifySwitchedBody(String name) {
    return 'İndi $name istifadə olunur.';
  }

  @override
  String get notifySignInTitle => 'Giriş lazımdır';

  @override
  String get notifySignInBody =>
      'Hesablar səhifəsində bir hesaba yenidən daxil olmaq lazımdır.';

  @override
  String get navAbout => 'Haqqında';

  @override
  String get appVersionLabel => 'Tətbiq versiyası';

  @override
  String get coreVersionLabel => 'Nüvə versiyası';

  @override
  String get checkUpdates => 'Yeniləmələri yoxla';

  @override
  String get checkingUpdates => 'Yoxlanılır…';

  @override
  String get upToDate => 'Ən son versiyadan istifadə edirsiniz.';

  @override
  String updateAvailable(String version) {
    return '$version versiyası mövcuddur.';
  }

  @override
  String updateRequired(String version) {
    return 'Zəhmət olmasa $version versiyasına yeniləyin. Bu yeniləmə tələb olunur.';
  }

  @override
  String get download => 'Yüklə';

  @override
  String updateCheckFailed(String error) {
    return 'Yeniləmələri yoxlamaq mümkün olmadı: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'GitHub-a qoşulmaq mümkün olmadı. İnternet bağlantınızı yoxlayın və yenidən cəhd edin.';

  @override
  String get updateNow => 'Yenilə';

  @override
  String updateDownloading(String version) {
    return '$version versiyası endirilir…';
  }

  @override
  String updateReady(String version) {
    return '$version versiyası quraşdırılmağa hazırdır.';
  }

  @override
  String updateInstalling(String version) {
    return '$version versiyası quraşdırılır. Tətbiq bağlanıb yenidən açılacaq.';
  }

  @override
  String updateFailed(String version) {
    return '$version versiyasına yeniləmək mümkün olmadı.';
  }

  @override
  String updateDone(String version) {
    return '$version versiyasına yeniləndi.';
  }

  @override
  String updateRolledBack(String version) {
    return '$version versiyasına yeniləmə başa çatmadı, ona görə tətbiq əvvəlki versiyaya qayıtdı.';
  }

  @override
  String get repoNotSet => 'GitHub repozitoriyası hələ təyin edilməyib.';

  @override
  String get sourceCode => 'Mənbə kodu';

  @override
  String get tapToConnect => 'Qoşulmaq üçün klikləyin';

  @override
  String get tapToDisconnect => 'Bağlantını kəsmək üçün klikləyin';

  @override
  String get startOnBoot => 'Sistem açılanda başlat';

  @override
  String get connectOnStartup => 'Açılışda avtomatik qoşul';

  @override
  String get proxyServiceActive => 'Proksi xidməti aktivdir';

  @override
  String get navHome => 'Ana səhifə';

  @override
  String get groupApp => 'Tətbiq';

  @override
  String get groupNetwork => 'Şəbəkə';

  @override
  String get stateOff => 'Qoşulmayıb';

  @override
  String get tapToConnectPhone => 'Qoşulmaq üçün toxunun';

  @override
  String get tapToDisconnectPhone => 'Bağlantını kəsmək üçün toxunun';

  @override
  String get tapToConnectTv => 'Qoşulmaq üçün OK düyməsini basın';

  @override
  String get tapToDisconnectTv => 'Bağlantını kəsmək üçün OK düyməsini basın';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => 'Tövsiyə olunan məkan';

  @override
  String dataLeftOf(String limit) {
    return '/ $limit';
  }

  @override
  String get homeLocation => 'Məkan';

  @override
  String get connectedTo => 'Qoşulub:';

  @override
  String get vpnNotAllowed =>
      'VPN-in işləməsi üçün icazə lazımdır. Düyməyə yenidən toxunun və icazə verin.';

  @override
  String get dataUsedTitle => 'İstifadə olunan trafik';

  @override
  String get bypassApps => 'Tətbiqlər üzrə proksi';

  @override
  String get connectRetrying => 'Qoşulmaq alınmadı. İnterneti yoxlayın.';

  @override
  String get failUnreachable =>
      'Mozilla serverlərinə qoşulmaq mümkün olmadı. Başqa internet bağlantısını sınayın.';

  @override
  String get failUpstreamProxy =>
      'Yuxarı proksi vasitəsilə Mozilla-ya qoşulmaq mümkün olmadı. Proksinin işlədiyini yoxlayın.';

  @override
  String get failInsideVpn => 'Bu internet artıq VPN-dən keçir. Onu söndürün.';

  @override
  String get failRefused =>
      'Mozilla serveri bağlantını rədd etdi. Bir neçə dəqiqədən sonra yenidən cəhd edin.';

  @override
  String get failLocationRefused =>
      'Bu ölkə hesabınız üçün açıq deyil. Başqa ölkə seçin.';

  @override
  String get useRecommendedLocation => 'Tövsiyə olunan məkandan istifadə et';

  @override
  String exitMismatch(String exit, String chosen) {
    return 'Seçdiyiniz ölkə: $chosen, IP ünvanınızın ölkəsi: $exit.';
  }

  @override
  String get failSignIn =>
      'Bu hesabın girişinin müddəti bitib. Hesablar səhifəsində yenidən daxil olun.';

  @override
  String get failQuota => 'Bu ayın trafiki bitib. Başqa hesab əlavə edin.';

  @override
  String get failNotEntitled =>
      'Mozilla bu hesaba VPN-dən istifadə etməyə icazə vermir. Başqa hesab əlavə edin.';

  @override
  String get failRegion => 'Mozilla ölkənizdə xidmət göstərmir.';

  @override
  String get failServer =>
      'Mozilla xidmətində müvəqqəti problem var. Proqram özü yenidən cəhd edir.';

  @override
  String get failNoAccount => 'Hazır hesab yoxdur. Hesablar səhifəsini açın.';

  @override
  String get failTestSite =>
      'Serverə qoşuldu, amma saytlar açılmır. Başqa ölkəni sınayın.';

  @override
  String get failOther => 'Qoşulmaq alınmadı. Yenidən cəhd edin.';

  @override
  String get failNoInternet =>
      'İnternet yoxdur. Wi-Fi və ya mobil interneti yoxlayın.';

  @override
  String get waitingForNetwork => 'İnternet bağlantısı gözlənilir…';

  @override
  String proxyStartFailed(String port) {
    return 'Proksi $port portunda işə düşmədi. Başqa port seçin.';
  }

  @override
  String get connectionSettings => 'Bağlantı ayarları';

  @override
  String get appModeExclude => 'Seçilmiş tətbiqlər VPN-siz';

  @override
  String get appModeInclude => 'Yalnız seçilmiş tətbiqlər VPN ilə';

  @override
  String get appModeExcludeHint =>
      'Seçilmiş tətbiqlər VPN-siz, birbaşa qoşulur: məsələn, xarici IP-ləri qəbul etməyən bank tətbiqləri.';

  @override
  String get appModeIncludeHint =>
      'Yalnız seçilmiş tətbiqlər VPN-dən keçir; digərləri birbaşa qoşulur.';

  @override
  String fromRegionList(String region) {
    return 'Təklif: $region siyahısından';
  }

  @override
  String get modeProxy => 'Proksi';

  @override
  String get connectionMode => 'Bağlantı rejimi';

  @override
  String get modeProxyHint => 'Yalnız proksi ayarlanmış tətbiqlər ondan keçir.';

  @override
  String get modeSystemProxyHint =>
      'Windows və əksər tətbiqlər proksidən keçir.';

  @override
  String get modeSystemProxyHintOther =>
      'Brauzerlər və əksər tətbiqlər proksidən keçir.';

  @override
  String get suggestedApps => 'Təklif olunan tətbiqlər';

  @override
  String get showSystemApps => 'Sistem tətbiqlərini göstər';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count təklif olunan tətbiq seçildi',
      one: '1 təklif olunan tətbiq seçildi',
      zero: 'Təklif olunan tətbiqlər artıq seçilib',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'Avtomatik';

  @override
  String get locationsSection => 'Məkanlar';

  @override
  String get dnsSummaryOk => 'Şifrəli DNS işləyir';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count domen üçün cavab alınmadı',
      one: '1 domen üçün cavab alınmadı',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return '$server vasitəsilə';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Şəbəkənizin DNS-i $count domen üçün filtr ünvanı qaytardı. Bu tətbiq həmin domenlər üçün o DNS-dən istifadə etmir.',
      one: 'Şəbəkənizin DNS-i 1 domen üçün filtr ünvanı qaytardı. Bu tətbiq həmin domen üçün o DNS-dən istifadə etmir.',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'Cavab:';

  @override
  String get dnsNetworkAnswer => 'Şəbəkə DNS-i:';

  @override
  String get dnsFiltered => 'filtrlənib';

  @override
  String get rulesSyntaxTitle => 'Hər sətirdə bir qayda';

  @override
  String get ruleDomain => 'Sayt və onun subdomenləri';

  @override
  String get ruleFull => 'Yalnız bu domen';

  @override
  String get ruleKeyword => 'Bu sözü daxil edən domenlər';

  @override
  String get ruleGeosite => 'Geo fayllarında teqə aid saytlar';

  @override
  String get ruleGeoip => 'Geo fayllarında ölkəyə aid IP-lər';

  @override
  String get ruleIp => 'IP ünvanı və ya şəbəkə';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'Yalnız proksi';

  @override
  String get noNetwork =>
      'İnternet bağlantısı yoxdur. Wi-Fi və ya mobil datanı yandırın.';

  @override
  String get blockAds => 'Reklamları blokla';

  @override
  String systemProxyTakenBy(String address) {
    return 'Başqa proqram sistem proksisini $address ünvanına qoydu, ona görə trafik VPN-dən keçmir.';
  }

  @override
  String get systemProxyTakenOff =>
      'Başqa proqram sistem proksisini söndürdü, ona görə trafik VPN-dən keçmir.';

  @override
  String get setSystemProxyAgain => 'Yenidən qur';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return 'Bütün $os trafiki VPN-dən keçir.';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting =>
      'TUN xidmətini quraşdırmaq üçün icazə gözlənilir…';

  @override
  String get tunInstallCancelled =>
      'TUN rejimi bir dəfə administrator icazəsi tələb edir. İcazə verilmədi, ona görə rejim dəyişmədi.';

  @override
  String tunInstallFailed(String error) {
    return 'TUN xidmətini quraşdırmaq alınmadı: $error';
  }

  @override
  String get tunStarting => 'TUN rejimi işə salınır…';

  @override
  String get tunFailed => 'TUN rejimi işə düşmədi. Yenidən cəhd edilir…';

  @override
  String get tunLost =>
      'TUN rejimi gözlənilmədən dayandı. Yenidən cəhd edilir…';

  @override
  String get tunNotRunning => 'TUN xidməti işləmir. Yenidən cəhd edilir…';

  @override
  String get tunMissing => 'TUN xidməti quraşdırılmayıb.';

  @override
  String get tunOutdated =>
      'TUN xidməti bu tətbiqdən köhnədir. TUN rejimindən istifadə etmək üçün onu yenidən quraşdırın.';

  @override
  String get tunAppOutdated =>
      'TUN xidməti bu tətbiqdən yenidir. TUN rejimindən istifadə etmək üçün tətbiqi yeniləyin.';

  @override
  String get tunBusy =>
      'Homa VPN-in başqa nüsxəsi TUN rejimindən istifadə edir.';

  @override
  String get tunNoDriver =>
      'Sistemin TUN sürücüsü əlçatan deyil. Kompüteri yenidən başladın və yenidən cəhd edin.';

  @override
  String get tunInstall => 'Quraşdır';

  @override
  String get tunInstallAgain => 'Yenidən quraşdır';

  @override
  String get trayTunMode => 'TUN rejimi (bütün tətbiqlər)';

  @override
  String get removeTunService => 'TUN xidmətini sil';

  @override
  String get removeTunServiceHint =>
      'TUN rejiminin istifadə etdiyi sistem xidmətini silir. TUN yenidən seçiləndə yenidən quraşdırılır.';

  @override
  String get tunServiceRemoved => 'TUN xidməti silindi.';

  @override
  String get tunInstallPrompt =>
      'Homa VPN TUN rejimi üçün xidməti quraşdırmaq istəyir.';

  @override
  String get tunRemovePrompt =>
      'Homa VPN TUN rejiminin xidmətini silmək istəyir.';

  @override
  String tunRemoveFailed(String error) {
    return 'TUN xidmətini silmək alınmadı: $error';
  }

  @override
  String get sectionTun => 'TUN ayarları';

  @override
  String get tunPrograms => 'VPN-siz proqramlar';

  @override
  String get tunProgramsHint =>
      'Mozilla üzərindən deyil, birbaşa qoşulurlar. Yalnız VPN-siz işləyən proqramlar üçün.';

  @override
  String get tunProgramsEmpty => 'Hələ proqram yoxdur.';

  @override
  String get addProgram => 'Proqram əlavə et';

  @override
  String get programFiles => 'Proqramlar';

  @override
  String get tunProgramAll => 'Bütün trafik';

  @override
  String get tunProgramAllHint => 'Bütün proqram birbaşa qoşulur.';

  @override
  String get tunProgramUdp => 'Yalnız UDP';

  @override
  String get tunProgramUdpHint =>
      'Yalnız onun UDP-si birbaşa qoşulur; qalanı VPN üzərindən gedir.';

  @override
  String get udpNoticeSetting => 'Bloklanmış UDP bildirişi';

  @override
  String udpNoticeBody(String program) {
    return '$program proqramının UDP trafiki VPN-dən keçmir.';
  }

  @override
  String get dontShowAgain => 'Bir daha göstərmə';

  @override
  String get addRunningProgram => 'İşləyən proqramlardan';

  @override
  String get addProgramFile => 'Fayl seç…';

  @override
  String get addProgramName => 'Ad yaz…';

  @override
  String get programNameHint =>
      'Proqramın fayl adı, məsələn steam.exe; * istənilən mətn deməkdir (steam* bütün Steam proqramlarıdır).';

  @override
  String get runningProgramsEmpty => 'Başqa işləyən proqram yoxdur.';

  @override
  String get tabLog => 'Log';

  @override
  String get tabConnections => 'Bağlantılar';

  @override
  String get connectionsEmpty => 'Hələ bağlantı yoxdur.';

  @override
  String connectionsOpen(int count) {
    return '$count açıq';
  }

  @override
  String get connTime => 'Vaxt';

  @override
  String get connRoute => 'Qayda';

  @override
  String get connDestination => 'Təyinat';

  @override
  String get connInbound => 'Giriş';

  @override
  String get connProtocol => 'Protokol';

  @override
  String get connColumns => 'Sütunlar';

  @override
  String get connTraffic => 'Trafik';

  @override
  String get connDuration => 'Müddət';

  @override
  String get connRouteVpn => 'Proksi';

  @override
  String get connRouteDirect => 'Birbaşa';

  @override
  String get connRouteBlocked => 'Bloklanıb';

  @override
  String get connRoutePort => 'Port rədd edildi';

  @override
  String get connRouteFailed => 'Uğursuz';

  @override
  String get testRelay => 'Relay sağlamlığını yoxla';

  @override
  String get relayTestTitle => 'Relay sağlamlıq testi';

  @override
  String get relayTestHint =>
      'Yalnız relay yoxlanılır. Mozilla-ya sorğu və hesab məlumatı göndərilmir.';

  @override
  String get relayTestPassed => 'Relay hazırdır';

  @override
  String get relayTestFailed => 'Relay sağlamlığı təsdiqlənmədi';

  @override
  String get relayTestCopy => 'Hesabatı köçür';

  @override
  String get relayTestInterrupted => 'Tam nəticə alınmadan test başa çatdı.';

  @override
  String get searchLocations => 'Yerləri axtar';

  @override
  String locationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yer',
      one: '1 yer',
    );
    return '$_temp0';
  }

  @override
  String get autoInstallApk => 'Avtomatik yenilənmə';

  @override
  String get autoInstallApkHint =>
      'Yeni versiyalar özü yüklənir; quraşdırmadan əvvəl quraşdırıcı soruşur.';

  @override
  String get installNow => 'Quraşdır';

  @override
  String get updateAllowInstall =>
      'Yeniləməni quraşdırmaq üçün bu tətbiqə tətbiq quraşdırmağa icazə verin.';

  @override
  String get allowInstall => 'İcazə ver';

  @override
  String get noResults => 'Axtarışa uyğun yer yoxdur.';

  @override
  String get accentColor => 'Vurğu rəngi';

  @override
  String get accentMono => 'Tək rəng (standart)';

  @override
  String get accentCustom => 'Xüsusi rəng';

  @override
  String get accentEmber => 'Qızğın';

  @override
  String get accentGold => 'Qızıl';

  @override
  String get accentEmerald => 'Zümrüt';

  @override
  String get accentSapphire => 'Safir';

  @override
  String get accentAmethyst => 'Ametist';

  @override
  String get accentRose => 'Qızılgül';

  @override
  String get autoReconnect => 'Avtomatik yenidən qoşulma';

  @override
  String get autoReconnectHint =>
      'Bağlantı sizin istəyiniz olmadan kəsilsə, özü yenidən qoşulur.';

  @override
  String get androidOnlyHint => 'Yalnız telefondada.';

  @override
  String get idleDisconnect => 'Fasilədə qopar';

  @override
  String get idleDisconnectHint =>
      'Bir müddət trafik olmayanda sessiyanı bitirir.';

  @override
  String get idleTimeout => 'Fasilə gözləməsi';

  @override
  String get minutes5 => '5 dəqiqə';

  @override
  String get minutes10 => '10 dəqiqə';

  @override
  String get minutes15 => '15 dəqiqə';

  @override
  String get minutes30 => '30 dəqiqə';

  @override
  String get minutes60 => '1 saat';

  @override
  String get dataLimit => 'Sessiya data həddi';

  @override
  String get dataLimitHint => 'Trafik həddə çatanda sessiyanı bitirir.';

  @override
  String get dataLimitAmount => 'Hədd';

  @override
  String get dataLimitClose => 'Veri həddinə yaxın';

  @override
  String dataLimitCloseHint(int percent) {
    return 'Veri həddinin ${percent}% istifadə olunub — həddə çatanda sessiya öz-özünə bitir';
  }

  @override
  String get pausedTitle => 'Tunnel dayandırılıb';

  @override
  String pausedResumeHint(String duration) {
    return '${duration} sonra yenidən qoşulur';
  }

  @override
  String get pauseHint => 'İndi kəsir və dayandırma bitəndə yenidən qoşulur';

  @override
  String pauseMinutes(int minutes) {
    return '${minutes} dəq';
  }

  @override
  String get pauseTitle => 'Tunneli dayandır';

  @override
  String get resumeNow => 'İndi qoşul';

  @override
  String get mb256 => '256 MB';

  @override
  String get mb512 => '512 MB';

  @override
  String get mb1024 => '1 QB';

  @override
  String get mb2048 => '2 QB';

  @override
  String get mb5120 => '5 QB';

  @override
  String get mb10240 => '10 QB';

  @override
  String autoStoppedIdle(int minutes) {
    return '$minutes dəqiqə trafik olmayıb, bağlantı kəsildi.';
  }

  @override
  String autoStoppedData(int mb) {
    return 'Sessiya $mb MB data həddinə çatdı, bağlantı kəsildi.';
  }

  @override
  String get protection => 'Qoruma';

  @override
  String get killSwitch => 'Kill Switch';

  @override
  String get killSwitchHint =>
      'VPN kəsilsə, trafik saxlanılır — heç bir sızma olmadan — qoşulana qədər.';

  @override
  String get alwaysOnVpn => 'Həmişə işlək VPN';

  @override
  String get alwaysOnVpnHint =>
      'Android-in öz qoruması: VPN-siz heç bir bağlantı keçmir.';

  @override
  String get floatingIsland => 'Üzən ada';

  @override
  String get floatingIslandHint =>
      'Tətbiqdən kənarda bağlantını digər tətbiqlərin üzərində göstərir.';

  @override
  String whatsNewTitle(String version) {
    return '$version versiyasındakı yeniliklər';
  }

  @override
  String get whatsNewContinue => 'Anladım';

  @override
  String get whatsNewMenu => 'Yeniliklər';

  @override
  String get whatsNewView => 'Yenidən bax';

  @override
  String get updateServers => 'Serverləri yenilə';

  @override
  String get updatingServers => 'Yenilənir…';

  @override
  String serversUpdated(int count) {
    return 'Mozilla-nın rəsmi siyahısından $count yer';
  }

  @override
  String get serversUpdateFailed =>
      'Server siyahısı yenilənə bilmədi; əvvəlki siyahı saxlanıldı.';

  @override
  String get smartPickTitle => 'Hazırda ən sürətli';

  @override
  String get smartPickUse => 'İstifadə et';

  @override
  String get connectAtBoot => 'Telefon açılanda qoşul';

  @override
  String get connectAtBootHint =>
      'Telefon açılanda özü qoşulur, VPN icazəsi artıq verilibsə.';

  @override
  String get gamingProfile => 'Oyun profili';

  @override
  String get gamingProfileHint =>
      'Bağlantının canlı gecikmə və keyfiyyətini göstərir; ölçülmüş ən sürətli server ilə birlikdə işləyir.';

  @override
  String get diagnosticsRun => 'Diaqnostikanı işə sal';

  @override
  String get diagnosticsHint =>
      'Bağlantı, DNS və tunnel, bir toxunuşla yoxlanır';

  @override
  String get diagnosticsTunnel => 'Tunnel';

  @override
  String get diagnosticsTunnelUp => 'İşləyir və trafik daşıyır';

  @override
  String get diagnosticsTunnelDown => 'Söndü';

  @override
  String get diagnosticsExit => 'Çıxış ölkəsi';

  @override
  String get diagnosticsMismatch => 'Çıxış seçiləndən fərqlidir';

  @override
  String get diagnosticsConnection => 'Bağlantı testi';

  @override
  String get diagnosticsPassed => 'Uğurlu';

  @override
  String get diagnosticsFailed => 'Uğursuz';

  @override
  String get diagnosticsDnsFiltered => 'Bloklanmış və ya filtrlənmiş cavab';

  @override
  String get diagnosticsDnsOk => 'Cavab verdi';

  @override
  String get diagnosticsPrivacy =>
      'Burada heç nə saxlanmır; nəticələr bu pəncərədə və çekirdeyin öz gündeliyində qalır.';

  @override
  String get diagnosticsAgain => 'Yenidən işə sal';

  @override
  String get whatsNewAdded => 'Yeni';

  @override
  String get whatsNewImproved => 'Təkmilləşdirmə';

  @override
  String get whatsNewFixed => 'Düzəliş';

  @override
  String get wnWheelImproved =>
      'Ölkə çarxı yenidən çəkildi: seçilmiş bayraq şənzər çərçivədə, zərif parıltı və arxasınca yumuşaq işıq haləsi ilə daha böyük durur, digər bayraqlar dərinliklə kiçik görünür və altındaki ad yumşaq sürüşmə ilə gəlir.';

  @override
  String get wnLiveImproved =>
      'Qoşulu zamanı bildiriş Android 16-dan reference implementasiya kimi onu Live Update kimi yüksəltməyi xahiş edir; müddət özü sayılır, sürətlər canlı qalır.';

  @override
  String get wnL10nFixed =>
      'Bu səhifə indi tətbiqin dilində danışır — onun on beş dilinin hamısı, yalnız ingilis deyil.';

  @override
  String get wnMarkFixed =>
      'Mozilla nişanı öz plitəsində təmiz durur, küncləri bayraqlar kimi yumrudur.';

  @override
  String get designTitle => 'Ana səhifə dizaynı';

  @override
  String get designHint => 'Ana səhifənin düzülüşü';

  @override
  String get designWheel => 'Çarx';

  @override
  String get designWheelDesc => 'Bayraqlar şüşə çarxında, açar altında';

  @override
  String get designBento => 'Bento';

  @override
  String get designBentoDesc =>
      'Bento qutusunun öz dizaynı: bayraqlar öz taxtasında, bağlantı plitəsi, rəqəmlər və yer isti bir qutunun plitələri kimi';

  @override
  String get designPixel => 'Material You';

  @override
  String get designPixelDesc =>
      'Material You: tonal səthlər, iri dolu kartlar, kapsul göstəricili bar və böyük başlıqlar — Androidin öz səsi';

  @override
  String get notifFlag => 'Bildirişdə ölkə bayrağı';

  @override
  String get notifFlagHint => 'Ölkənin öz bayrağı adının yanında';

  @override
  String get wnDesignAdded =>
      'Ana səhifə dizaynı seçimi: çarx, mozaika və ya yığcam kart';

  @override
  String get wnMapAdded =>
      'Ana səhifənin arxasında real vektor dünya xəritəsi, seçilən ölkə işıqlı';

  @override
  String get wnWheelAdded =>
      'Bayraq çarxı yenidən çəkildi: dərin şüşə, yumşaq hərəkət, dərinlik';

  @override
  String get wnFlagNotifAdded =>
      'Bildiriş ölkənin SVG bayrağını göstərə bilər və söndürülə bilər';

  @override
  String get wnColorRemoved =>
      'Xüsusi rəng səhifəsi silindi; vurğu rəng siyahısı HEX kodunu saxlayır';

  @override
  String get whatsNewRemoved => 'Silindi';

  @override
  String get wnCrashFixed =>
      'Tətbiq artıq Android 16 telefonlarında öz-özünə dayanmır: bildiriş telefonda hələ olmayan bir şey istəyirdi.';

  @override
  String get wnFlagArtFixed =>
      'Tətbiq artıq açılanda özünü çıxarmır: bildirişin bayraq şəkli sistemin mesajlaşmasının qəbul etmədiyi bir dəyər qaytarırdı.';

  @override
  String get statSession => 'Sessiya';

  @override
  String get copiedToClipboard => 'Buferə köçürüldü';

  @override
  String get wnTotalsAdded =>
      'Ana səhifə sessiyada ötürülənlərin cəmini göstərir; bir toxunuş ümumi IP-ni köçürür.';

  @override
  String get wnPolishImproved =>
      'Bayraq çarxı və serverlər səhifəsi daha səliqəlidir; mətnlər yığılmışdır, Android tunneli trafiği daha yüksək sürətlə daşıyır.';

  @override
  String get valueSmart => 'Ağıllı';

  @override
  String get wnSmartAdded =>
      'Ağıllı bağlantı: MTU, protokol və IP versiyası şəbəkəyə görə, real cavablara əsaslanaraq sürət üçün seçilir.';

  @override
  String get wnToastAdded =>
      'Təsdiqlər indi yumşaq iOS üslubunda bildiriş kimi gəlir, özünü çəkən nişanla.';

  @override
  String get wnFlagsImproved =>
      'Bayraq çarxı təmiz oturur: kənarədə bayraq yarılmır, bayraqlar tam görünür və seçim yumşaq yayla enir.';

  @override
  String get wnMapImproved =>
      'Dünya xəritəsi daha böyük və aydın çəkilir: sıxılmış qitələr yox, hamar sahillər və lövbərdə parlaq halə.';

  @override
  String get dnsManual => 'Əl ilə DNS';

  @override
  String get dnsManualHint =>
      'Hər ünvan bir sətirdə: sadə IP, https:// (DNS-over-HTTPS) və ya tls://host (DNS-over-TLS). İlk cavab udur.';

  @override
  String get dnsManualInvalid =>
      'Bir sətir nüvənin işlədə biləcəyi ünvan deyil: sadə IP, https://… və ya tls://host.';

  @override
  String get killSwitchGuarded =>
      'Mühafizə olunur: tunel kəsik olanda telefondan heç nə çıxmır.';

  @override
  String get accountsUsageTitle => 'Bu ay';

  @override
  String get accountsCountLabel => 'hesab';

  @override
  String get accountsUsageAverage => 'hesabların xərclənmiş payının ortalaması';

  @override
  String get wnDesignsAdded =>
      'Tətbiq dizaynları: tətbiqin hamısı Yumşaq Neomorfizm və ya Şimal pəncərəsini geyə bilər — hər səhifə, hər kart — Parametrlər → Ümumi bölməsində.';

  @override
  String get wnWheelFixed =>
      'Çarxın yarım bayrağı aradan qalxıb: seçilmiş bayrağın altındakı rəf işık gölməçəsidir, ikinci bayraq deyil, və heç bir bayraq kənarədə kəsilmir.';

  @override
  String get wnMapReal =>
      'Dünya xəritəsi ölkələrin rəsmi sərhədlərindən yenidən çəkilib — hər sahil, ada və anklav, tam sədaqətlə və real nisbətdə.';

  @override
  String get wnGlobeAdded =>
      'Dünya artıq kürədir: gümüş top seçilmiş ölkəyə dönür, parlaq bir pim və üzən kart onu işarələyir, bağlantı yolları mərkəzlərə uzanır.';

  @override
  String get wnWheelGlowImproved =>
      'Seçilmiş bayraq öz mavi halosu ilə şüşə çərçivədə daha böyük dayanır, qonşuları açıq şəkildə kiçikdir və çarxın altındakı işarələr harada olduğunuzu göstərir.';

  @override
  String get wnDesignsRemoved =>
      'Tətbiq dizaynı seçicisi çıxarıldı: tətbiq yenə öz tək rəng görünüşünü geyir — vurğu rənginiz və mövzunuz olduğu kimi qalıb.';

  @override
  String get wnDnsAdded =>
      'Əl ilə DNS: sadə IP-lər, DNS-over-HTTPS və DNS-over-TLS — hər sətirin növü yazarkən göstərilir və yoxlanılır.';

  @override
  String get wnSmartImproved =>
      'Ağıllı bağlantı indi şəbəkənin cavabını göstərir: seçdiyi nəqliyyatı və saxladığı IP versiyasını, canlı.';

  @override
  String get wnProtectionImproved =>
      'Kəsirmə düyməsi mühafizəsi qurulanda xəbər verir, tətbiqlər səhifəsi isə neçə tətbiq seçdiyini göstərir.';

  @override
  String get wnWelcomeImproved =>
      'Qarşılayıcı səhifə axan şimal pəncərəsi üzərində nəfəs alan qalxanla açılır, hesablar səhifəsi ayı bir baxışda yekunlaşdırır.';

  @override
  String bypassAppsCount(String n) {
    return 'Seçilmiş: $n';
  }

  @override
  String get sectionAppearance => 'Görünüş';

  @override
  String get mapStyle => 'Xəritə stili';

  @override
  String get mapStyleHint =>
      'Ana səhifənin kürəsi seçdiyiniz kimi boyanır. Bağlantının işığı eyni qalır.';

  @override
  String get mapSilver => 'Gümüşü';

  @override
  String get mapMidnight => 'Gecə yarı';

  @override
  String get mapOcean => 'Okean';

  @override
  String get mapMono => 'Tək rəng';

  @override
  String get mapAurora => 'Aurora';

  @override
  String get batterySaver => 'Batareya qnağı';

  @override
  String get batterySaverHint =>
      'Bağlantı zamanı xəritənin hərəkətini sakitləşdirir — kürənin nəfəsi, çarxın parıltısı. Bağlantının özü olduğu kimi qalır.';

  @override
  String get connectOnOpen => 'Tətbiq açılanda bağlan';

  @override
  String get connectOnOpenHint =>
      'Tətbiq açılanda VPN-i qaldırır, son seçdiyiniz yerdə.';

  @override
  String get speedTitle => 'Sürət';

  @override
  String get parallelTunnels => 'Paralel tunellər';

  @override
  String get parallelTunnelsHint =>
      'Bir anda Mozillaya bir neçə tunel açır və trafiki onların arasında bölür — bir yavaş tunel artıq sürəti məhdudlaşdırmır. Səkkiz ən çox batareya aparır.';

  @override
  String get tunnels1 => 'Bir — ən sabit';

  @override
  String get tunnels2 => 'İki';

  @override
  String get tunnels4 => 'Dörd — yavaş şəbəkələrdə daha sürətli';

  @override
  String get tunnels8 => 'Səkkiz — ən sürətli';

  @override
  String get connectionCap => 'Bağlantı limiti';

  @override
  String get connectionCapHint =>
      'Necə tətbiqin bir anda VPN üzərindən danışmasına icazə var; kiçik limit məşğul telefonda batareya və trafikə qənaət edir. Susmaya görə limitsizdir.';

  @override
  String get capNone => 'Limitsiz';

  @override
  String get verboseLogging => 'Ətraflı diaqnostika';

  @override
  String get verboseLoggingHint =>
      'Hər addımı jurnal yazır — problem bildirəndə faydalıdır, batareyaya bir az ağır gəlir.';

  @override
  String get wn38MapStylesAdded =>
      'Xəritənin beş görünüşü: gümüşü, gecə yarı, okean, tək rəng və Aurora — parametrlərin yeni Görünüş səhifəsi seçir, hər birinin önbaxışı var.';

  @override
  String get wn38ZoomAdded =>
      'Xəritə yaxınlaşdırılır: iki barmaqla çəkin, ya iki dəfə toxunun — yaxınlaşır, bir daha uzaqlaşır.';

  @override
  String get wn38OptionsAdded =>
      'Faydalı seçimlər: daha çox sürət üçün paralel tunellər, bağlantı limiti, batareya qnağı, tətbiq açılanda bağlanma və ətraflı diaqnostika.';

  @override
  String get wn38SocialAdded =>
      'İnstagram və Telegram indi bu səhifənin altında da var.';

  @override
  String get wn38FlightImproved =>
      'Ölkə seçmək kiçik uçuşdur: kamera bir az geri çəkilir, kürə dönür, pin tullanaraq enir və yollar öz-özünə mərkəzlərə uzanır.';

  @override
  String get wn38EffectsImproved =>
      'Xəritə zəngin oxunur: kürənin ardında ulduzlar, koordinat şəbəkəsi, mərkəzlərin öz işıqları, kənar ətrafında halə və qurunun kölgəsi.';

  @override
  String get wn38SpeedImproved =>
      'Sürət seçimi real oldu: paralel tunellər bir neçə bağlantını bir anda açır və nüvə trafiki aralarında bölür.';

  @override
  String get wn38NameFixed =>
      'Seçilmiş ölkənin adı bir dəfə göstərilir — xəritənin üzən kartında; bayraqların altındakı nüsxə gedib.';

  @override
  String get mapKind => 'Xəritə növü';

  @override
  String get mapKindHint =>
      'Ana səhifənin dünyası necə göstərilir: köhnə düz xəritə (standart), müasir forması, gecə yumrusu, ərazi yumrusu, metal kürə və ya peyk yumru. Hər növda sərhədlər real rəsmi sərhədlərdir.';

  @override
  String get mapKindClassic => 'Klassik';

  @override
  String get mapKindGlobe => '3D kürə';

  @override
  String get mapKindSatellite => 'Peyk';

  @override
  String get mapKindFlat => 'Düz 2D';

  @override
  String get mapKindHud => 'Radar';

  @override
  String get mapStyleGlobeHint =>
      '3D kürənin geyindiyi rənglər. Peyk öz yumrusunu, düz xəritələr öz mürəkkəbini daşıyır.';

  @override
  String get aboutVersions => 'Versiya';

  @override
  String get aboutChannels => 'Əlaqə səhifələri';

  @override
  String get checkUpdatesHint =>
      'Daha yeni versiyaya bax; tapılan versiya yüklənir və quraşdırıcı soruşur.';

  @override
  String get speedTestTitle => 'Sürət testi';

  @override
  String get speedTestRun => 'Ölç';

  @override
  String get speedTestFailed => 'Ölçmə başa çatmadı.';

  @override
  String get speedTestThrough => 'Tunel üzərindən ölçüldü.';

  @override
  String get speedTestDirect => 'Birbaşa ölçüldü (proksi sönüdür).';

  @override
  String get speedTestHint =>
      'Tunel üzərindən bir yükləmə və bir yükləmə onun nə daşıdığını deyir. Əsas səhifənin qrafiki də buranı açır.';

  @override
  String get speedGraphHint => 'Tunelin keçən dəqiqəsi · ölçmək üçün toxun';

  @override
  String get favoritePinned => 'Sancılı. Çıxarmaq üçün yenidən uzun basın.';

  @override
  String get favoriteUnpinned => 'Çıxarıldı.';

  @override
  String get shareReport => 'Hesabatı paylaş';

  @override
  String get shareReportCopied => 'Hesabat mübadilə buferinə qoyuldu.';

  @override
  String get batteryWizardTitle => 'Batareyada yaşamaq';

  @override
  String get batteryWizardBody =>
      'Xiaomi, Samsung, Huawei və bənzərləri ekran kilidlənəndə VPN tətbiqlərini öldürür. Tunel yanansın deyə bu tətbiqi batareya optimallaşdırmasından çıxarın.';

  @override
  String get batteryWizardSteps =>
      'İstehsalçının öz tənzimləməsində avtomatik başlatmaya icazə verin və tətbiqi “Məhdudiyyətsiz” (Xiaomi), “Yatan tətbiqlərdən çıxar” (Samsung) və ya “Əl ilə başlat” (Huawei) qoyun.';

  @override
  String get batteryWizardState =>
      'Batareya optimallaşdırması tuneli dayandıra bilər.';

  @override
  String get batteryWizardPermit => 'İcazə verirəm';

  @override
  String get batteryWizardOk => 'Tunel batareyadan qorunur.';

  @override
  String get batteryWizardOpen => 'Batareya tənzimləmələri';

  @override
  String get usageTitle => 'Tətbiq istifadəsi';

  @override
  String get usageRowHint => 'Hər tətbiq nə qədər işlətdi';

  @override
  String get usageGrant => 'İstifadə icazəsini aç';

  @override
  String get usageGrantHint =>
      'Android hər tətbiqin istifadəsini “İstifadəyə giriş” icazəsi arxasında saxlayır. Düymənin açdığı səhifə sistemin özüdür; bu tətbiq yalnız ədədləri oxuyur.';

  @override
  String get usageRestrictedStepTitle => 'Addım 1 — məhdud parametrə icazə ver';

  @override
  String get usageRestrictedStepBody =>
      'Android, mağazadan kənar quraşdırılmış tətbiqlərin icazələrini bir dəfə icazə verənədək rədd edir. Bu tətbiqin məlumat səhifəsini açın, yuxarı sağdakı üç nöqtə menyusuna toxunun və \"Məhdud parametrlərə icazə ver\"i seçin.';

  @override
  String get usageAccessStepTitle => 'Addım 2 — istifadəyə girişi aç';

  @override
  String get usageAccessStepBody =>
      'Açılan siyahıda Homa VPN-ə toxunun və açarını yandırın. Geri qayıtdığınız anda səhifə icazəni özü oxuyur.';

  @override
  String get usageOpenAppInfo => 'Tətbiq məlumatlarını aç';

  @override
  String get usageGrantReturn =>
      'İcazə verildikdə siyahı özü açılır — səhifə hər qayıtışınızda icazəni yenidən oxuyur.';

  @override
  String get usageEmpty => 'Bu dövrdə istifadə qeydə alınmadı.';

  @override
  String get usageToday => 'Bu gün';

  @override
  String get usageWeek => 'Keçən 7 gün';

  @override
  String get usageMonth => 'Keçən 30 gün';

  @override
  String get usageTotal => 'Ümumi trafik';

  @override
  String usageAppsCount(int count) {
    return 'Tətbiqlər: $count';
  }

  @override
  String get playProtectTitle => 'Google Play Protect';

  @override
  String get playProtectBody =>
      'Tətbiq Google Play-dən kənar quraşdırılır; ilk quraşdırmada Play Protect yoxlama istəyə bilər. Bir dəfə \"Tətbiqi skan et\" düyməsinə basın — təmiz yoxlama yadda qalır və sonrakı yenilənmələr bu sorğu olmadan quraşdırılır.';

  @override
  String get smartLocation => 'Ən sürətli yer';

  @override
  String get smartLocationHint =>
      'Hər qoşulma, nüvənin öz gecikmə testinin ən sürətli dediyi serverə düşür.';

  @override
  String get quicPass => 'QUIC ötürmə';

  @override
  String get quicPassHint =>
      'Tətbiqlərin QUIC-i (UDP 443) tuneldən keçir: zənglər və oyunlar sürətini saxlayır, TCP-yə qayıtmır.';

  @override
  String get accountRename => 'Hesabın adını dəyiş';

  @override
  String get accountRenameLabel => 'Hesabın adı';

  @override
  String get accountProfile => 'Profil şəkli';

  @override
  String get avatarReset => 'Sadə işarəyə qayıt';

  @override
  String get accountSecurity => 'Tətbiq şifrəsi';

  @override
  String get appPasswordOn => 'Tətbiq şifrənin arxasında açılır.';

  @override
  String get appPasswordOff => 'Şifrə yoxdur: tətbiqi açan içəri girir.';

  @override
  String get appPasswordSet => 'Şifrə qoy';

  @override
  String get appPasswordChange => 'Şifrəni dəyiş';

  @override
  String get appPasswordRemove => 'Şifrəni sil';

  @override
  String get appPasswordCurrent => 'Hazırkı şifrə';

  @override
  String get appPasswordNew => 'Yeni şifrə (4+ simvol)';

  @override
  String get appPasswordConfirm => 'Yeni şifrəni təkrarla';

  @override
  String get appPasswordShort => 'Ən azı 4 simvol.';

  @override
  String get appPasswordMismatch => 'İki şifrə eyni deyil.';

  @override
  String get appPasswordWrong => 'Şifrə yanlışdır';

  @override
  String get appPasswordSetDone =>
      'Şifrə quruldu — tətbiq növbəti açılışdan soruşacaq.';

  @override
  String get appPasswordRemoved => 'Şifrə silindi; tətbiq sərbəst açılır.';

  @override
  String get appPasswordUnlock => 'Tətbiq kilidlidir';

  @override
  String get appPasswordUnlockHint =>
      'Davam etmək üçün tətbiq şifrəsini yazın.';

  @override
  String get wn39MapKinds =>
      'Xəritə yenə növlərini seçir: köhnə düz xəritə (standart), 3D kürə, peyk yumru və müasir düz 2D.';

  @override
  String get wn39EyeIp =>
      'Yer kartında göz var: toxunun, trafiğin çıxdığı ünvanı görün və köçürün.';

  @override
  String get wn39Profile =>
      'Hesabların öz adı və profil şəkli var, tətbiq şifrənin arxasında açıla bilər.';

  @override
  String get wn39Smart =>
      'Ağıllı qoşulma tamlandı: real gecikmə ilə ən sürətli yer və zənglər/oyunlar üçün QUIC ötürmə.';

  @override
  String get wn39Flight =>
      'Ölkə dəyişməsi daha hamar uçur — kamera böyük dairə üzrə gedir — və bayraq çarxının işarələri bayraqlara yaxındır.';

  @override
  String get wn39ToastEverywhere =>
      'Dinamik bildiriş artıq hər yerdədir: hər «saxlanıldı», «köçürüldü» və «xəta» eyni animasiyalı şüşə kapsuldadır.';

  @override
  String get wn39Updates =>
      'Yenilənmələr yaddaşı təmiz saxlayır: quraşdırıcı köhnə versiyanı əvəz edir və heç bir paket qalmır.';

  @override
  String get mapKindNight => 'Gecə';

  @override
  String get mapKindTerrain => 'Ərazi';

  @override
  String get wn40MapKindsNew =>
      'Xəritənin iki yeni forması: gecə yumrusu və ərazi yumrusu.';

  @override
  String get wn40Flight =>
      '3D kürə yeni ölkəyə bir hamar dönüşlə uçur — heç vaxt tullanma yoxdur.';

  @override
  String get wn40Mercator =>
      'Düz xəritələr standart Merkator proyeksiyası ilə çəkilir: real nisbətlər, standart sərhədlər, sıxılmamış.';

  @override
  String get wn40NameBack =>
      'Seçilmiş ölkənin adı düz xəritələrdə bayraqların altında geri qaytarıldı.';

  @override
  String get wn40Speed =>
      'Tunel indi standart olaraq iki paralel sessiya açır — daha güclü, daha sabit xətt.';

  @override
  String get wn40LockFixed =>
      'Qoşma düyməsinin kilidi halları arasında artıq yoxa ölmür.';

  @override
  String get wn40IpRemoved => 'Məkan kartının IP pəncərəsi götürüldü.';

  @override
  String get soundFeedback => 'Səs effektləri';

  @override
  String get soundFeedbackHint =>
      'Toxunuşlar, açarlar və qoşmanın yandırılıb-söndürülməsi üçün yumşaq səslər';

  @override
  String get rateUnit => 'Sürət vahidi';

  @override
  String get lockInBackground => 'Tərk edəndən sonra kilid';

  @override
  String get lockBgNever => 'Heç vaxt';

  @override
  String get lockBgNow => 'Dərhal';

  @override
  String get lockBgMin5 => '5 dəqiqədən sonra';

  @override
  String get lockBgMin15 => '15 dəqiqədən sonra';

  @override
  String get mb25600 => '25 QB';

  @override
  String get mb51200 => '50 QB';

  @override
  String get mb102400 => '100 QB';

  @override
  String get wn41Sound =>
      'Qoşma səsi titrişə qoşuldu: VPN yandırılan və ya söndürüləndə qısa bir not çalır (Ayarlar ← Ümumi).';

  @override
  String get wn41RateUnit =>
      'Sürət seçdiyiniz vahidlə oxunur: tanış KB/s və ya bağlantının öz Mbps-i.';

  @override
  String get wn41BackgroundLock =>
      'Tətbiq siz uzaqda olanda özünü kilidləyə bilər: şifrə dərhal, 5 və ya 15 dəqiqədən sonra yenidən soruşulur.';

  @override
  String get wn41BiggerLimits =>
      'Sessiyanın data həddi 25, 50 və ya 100 QB-yə qalxır.';

  @override
  String get wn41Motion =>
      'Yeni hərəkətlər: qoşulmuş kürə nəfəs alır, çek işarəsi özünü çəkir, halatın sözü qiymətləri arasında sürüşür, səhv şifrə sahəni silkələyir.';

  @override
  String get wn41AboutFixed =>
      'Haqqında səhifəsi qaydasına düşdü: iki səhifə yan-yanı, hər izah öz sətrində, sıxılmamış.';

  @override
  String get wn41HapticFixed =>
      'Titriş ayarı yeniden cavab verir: hər qoşmanın yandırılıb-söndürülməsi onu izləyir, yalnız sürülənin deyil.';

  @override
  String get copyIp => 'IP-ni kopyala';

  @override
  String get wn42Fonts =>
      'Hər dil tətbiqin öz şriftlərini oxuyur: iki çincə və bengal üçün Noto Sans, latın və kiril dilləri üçün Inter — artıq heç bir dil telefonun şriftlərinə söykənmir.';

  @override
  String get wn42Sounds =>
      'Tətbiqin səsləri artıq realdır: hər bölmədə yumşaq toxunuş, açarlar üçün iki nota, qoşmanın yaranıb-sönməsində qalxan və enən nota, kilid üçün zəng — Səs açarı hamısını idarə edir.';

  @override
  String get wn42AboutFixed =>
      'Haqqında səhifəsi loqosunu, adını və qeydini mərkəzə qoyur, əlaqə identləri telefonun enindən asılı olmayaraq tam və bir sətirdə qalır.';

  @override
  String get wn42Gaming =>
      'Oyun profili artıq realdır: serverlər səhifəsi gecikmələri hər yarım dəqiqədən bir təzə ölçür və ölçülmüş ən sürünü vurğulayır.';

  @override
  String get avatarPhoto => 'Öz şəklin';

  @override
  String get avatarPhotoFailed => 'Bu şəkil işlədilə bilmədi';

  @override
  String get tlsFragmentAuto => 'Avtomatik';

  @override
  String get tlsFragmentAutoHint =>
      'Əvvəlcə tam salamlaşma; TLS-i daim kəsən şəbəkə adı özü yarım saat kəsir';

  @override
  String get accentDesign => 'Dizaynın öz işığı';

  @override
  String get wn45Designs =>
      'Dörd yeni ana səhifə dizaynı — Aurora, Neon, Gün batımı və Adaçayı — hər biri bütün səhifələri öz palitrası ilə geyindirir';

  @override
  String get wn45HelloAuto =>
      'TLS bölücü öyrəndi: əl sıxışığını daim öldürən şəbəkə adı özü kəsir, tunnel keçir';

  @override
  String get wn45RelayRace =>
      'Rele bərpası indi üç kənarı birlikdə sınayır, filtrlənmiş şəbəkə yolu daha tez tapır';

  @override
  String get wn45AccentFixed =>
      'Rəng seçicisi tətbiqi yenidən işıqlandırır — rəngi səhifələrə çatmırdı';

  @override
  String get wn45WhatsNewFixed =>
      '«Yeniliklər» səhifəsi sözlərini yenidən göstərir — boş açılırdı';

  @override
  String get wn46Designs =>
      'İstinad dizaynlarından iki yeni görünüş: efirin iOS status kartu və zedin qradient kürəsi — hər biri bütün tətbiqi geyindirir, əvvəlki dörd görünüş getdi.';

  @override
  String get wn46Sounds =>
      'Səslər peşəkar dəstə aldı: bağlantının başlanğıcı üçün dalğa, qurulanda üçün akkord, kəsildikdə üçün düşən melodiya və bağlı yol üçün boğulmuş not — bir dəfəyə bir səs.';

  @override
  String get wn47Designs =>
      'İki istinad görünüşü artıq bütün tətbiqi geyinir — təkcə əsas səhifəni deyil, hər səhifəni: «Aether» birinci istinadın iOS quruluşunu (əyli kəsim zolağı, qruplaşdırılmış cədvəllər, rəngli nişanlar, sistemin öz vəziyyət rəngləri), «Zed» isə ikinci istinadın ekspressiv quruluşunu (üzən dok, çox dəyirmi kartlar, sürüklənən alət qabarcıqları) geyinir.';

  @override
  String get wn47Fixes =>
      'Dar ekranlarda daşan parametr sətri artıq sonuna qədər oxunur.';

  @override
  String get wn48Bars =>
      'Hər iki dizaynın aşağı zolaqları öz yerinə oturdu: aether-in mavi dairəsi öz sekmesinin yuvasında durur, zed-in dairəsi isə artıq altındakı adı örtmür.';

  @override
  String get wn48Fit =>
      'Ana səhifələr yenidən ekranına sığır: aether kartı Disconnected sözünü sonuna qədər oxuyur, səhifə dar olanda zed-in kürəsi bir addım geri çəkilir, qoşulma gedərkən nə yol «qoşulmaq üçün sürüşdür» deyir, nə də ipucu eyni anda «kəs» deyir.';

  @override
  String get wn48Wheel =>
      'Bayraq çarxı kartı ekran kənarı onu yarıb kəsməzdən əvvəl əridir, tövsiyə olunan yer Mozilla nişanını oxunaqlı ölçüdə geyir, düz xəritənin cənub kənarı xəttə qurtarmaq əvəzinə səhifəyə əriyir.';

  @override
  String get wn49States =>
      'Hər iki referens dizayn çəkildiyi təfərrüatları geyindi: aether kartı sessiyanın öz sürətlərini AetherST kimi daşıyır, güc düyməsi referensin işığı ilə nəfəs alır və barmağın altında çökir, zed\'in qovcuğu formaları arasında döyünür, mərkəzi isə kross-feyd ilə bir-birinə keçir.';

  @override
  String get wn49Words =>
      '«Qoşulur» sözünün indi hər yerdə yeri var: tunel qurularkən açarın yolu «Qoşulur…» sözünü daşıyır, tutacağın nişanı halları arasında solur və yol qoşulmanın öz ritmi ilə nəfəs alır — barmağın altında heç nə yoxa çıxmır.';

  @override
  String get wn49Sooner =>
      'Qoşulmanın mühərriki yenidən orijinalın özüdür: relə hovuzu, əlavə yollarlar və onların yaddaşı, təkrar sorğuların qoruyucusu tuneli daşıyır — daha tez qalxır və sabit qalır.';

  @override
  String get wn49Mark =>
      'Tövsiyə olunan yer real Mozilla VPN nişanını daşıyır, yeniləmə düymələri də yeniləmənin öz işarəsini.';

  @override
  String get wn50Notch =>
      'Hər iki dizaynın geyimi saxladığı qarışıqlıqdan çıxır: aether-in kəsim zolağı dairənin öz mərkəzini oxuyur, seçilmiş sekmenin adı hər iki görünüşdə səhifənin öz mürəkkəbini geyir, dairənin işığı isə dairədə qalır və adı yumur.';

  @override
  String get wn50Cards =>
      'zed-in evi sürətlərini bentoya qatlayır: sürət kartı bentonun iki gözünə və sessiya sətrinə qoşulur, səhifənin son kartları dokun oturacağını boş qoyur və səhifə sonuna qədər sürüşdükdə heç nənin yarısı dokun altında qalmır.';

  @override
  String get wn50Veil =>
      'Vəziyyət zolağı öz pərdəsini geyir: sürüşən məzmun saatla toqquşmaq əvəzinə saatın altında solur, zed-in açdığı səhifələr artıq saatın altında başlamır və üzən alətləri dokun oturacağından uzaq durur.';

  @override
  String get wn50Ping =>
      'aether-in ping çipi bir toxunuşla yenidən ölçür, elə ki referensin öz çipi də belə cavab verir.';

  @override
  String get tapToChangeServer => 'Serveri dəyişmək üçün toxunun';

  @override
  String get wn51Smooth =>
      'Bayraq çarxı və zolağı bir çarxın döndüyü kimi döner: sürüşdürmə və ölkə dəyişimi artıq kompozitorda səyahət edir — bayraqlar dönərkən heç nə yenidən düzülmür və heç bir işıq özünü yenidən çəkmir; çarx hamar döner və səhifə onunla birlikdə hamar sürüşür.';

  @override
  String get wn51Zed =>
      'zed-in evi referensin öz quruluşunu geydi: iki sürət kartı markanın altında durur (tünel istirahətdə ikisi də sıfırlarında dincəlir), vəziyyətin sözü qovuğun altında display-in böyük üzü ilə gəlir, yer isə dokun üstündəki parlaq server kartında yaşayır — kiçik nişan və təkrarlanan ad getdi.';

  @override
  String get wn51Aether =>
      'aether-in evi yeri bir dəfə deyir: zolağın təkrarlanan ad sətri dincəlir, vəziyyət kartı və güc düyməsi oturacaqlarını qoruyur və səhifə tək təmiz sütun kimi oxunur.';

  @override
  String get wn51Veil =>
      'Saatın pərdəsi bir nəfəs boy atdı və rəngini saatın bütün zolağında saxlayır: altından sürüşən məzmun bütöv halda solur və sözləri saatla heç vaxt görüşmür.';

  @override
  String get wn52Speed =>
      'Tunnel yenə şəbəkənin öz sürəti ilə işləyir: VPN interfeysi xəttin paket ölçüsünü (MTU 1500) danışır, şişirdilmiş ölçü yerinə; endirmələr tam sürətini alır, zənglər sabit qalır — xüsusən mobil internetdə.';

  @override
  String get wn52Smart =>
      'Ən sürətli yer və tövsiyə olunan servis yenidən sədaqətlə seçir: hər başlanğıc yerləri təzə ölçür və indinin ən yaxşısını götürür — əvvəl seçilmiş yeri səssizcə gəzdirmək əvəzinə.';

  @override
  String get wn52Motion =>
      'Tətbiqin hər yerində otuz yeni animasiya: hər səhifə və kart yumşaqca enir, basılan plitələr çöküb qayıdır, qoşulma durumunun nöqtəsi nəfəs alır, açılan səhifələr yumşaq sürüşür — sistem az hərəkət istədikdə hamısı dayanır.';

  @override
  String get wn52Pages =>
      'Açılan səhifələr yumşaq sürüşmə ilə gəlir, başlıq öz kənarından; ayar yadda saxlanarkən bölmədə sakit bir xətt axır.';

  @override
  String get wn56Button =>
      'Sürüşdürmə düyməsi sözünü bütün yol boyu saxlayır — «qoşulur» ilə «qoşuldu» arasında boş an qalmır: söz indi halları arasında sürüşür, iş rejiminin qaralması nəfəslə izləyir.';

  @override
  String get wn56Capsule =>
      'Çərxin əsas səhifəsi hər halı bir dəfə deyir: düymənin üstündəki təkrarlanan status sözü gedib — yolun özü onu daşıyır, səhifə bir sətir sakit oxunur.';

  @override
  String get wn56Door =>
      'Sürət testinin evdə öz qapısı var: bir sətir, bir toxunuş və ölçmə açılır — ilk qoşulmadan əvvəl də, yalnız tunel işləyəndə yox.';

  @override
  String get wn56Wheel =>
      'Bayraq çərxi yumsaq sürüşmə ilə gedir: bir atış bir ölkə gətirir, eniş isə çırpılıb yerləşmək əvəzinə yerinə yığılır — çəkmə ağır və rəvan, yaxşı bir açar kimi oxunur.';

  @override
  String get designGazette => 'Qəzet';

  @override
  String get designGazetteDesc =>
      'Qəzet səhifəsi: başlıq, xətli sütunlar və mürəkkəb möhür — kağız və mürəkkəblə qəzetin sakitliyi';

  @override
  String get speedTestSizesTitle => 'Test ölçüsü';

  @override
  String get wn61Gta =>
      'GTA dizaynı: oyunun öz interfeysi — bayraqlar üçün silah çarxı, radarın yaşıl tunneli, kəhrəba panellər, ağır şrift və öz səsi';

  @override
  String get wn61Sound =>
      'Çarxın tiki: çarxın keçdiyi hər yuva qulaqda da cavab tapır';

  @override
  String get wn62Wheel =>
      'Silah çarğı yenidən quruldu: ölkə sayı nə olursa olsun yuvalar oyunun aralığını saxlayır, seçilmiş sektor çarğın işıqlı dilini daşıyır və fırlatma çarğı atır';

  @override
  String get wn62Map =>
      'Əsas səhifənin xəritəsi artıq hər dizaynın öz rənglərini daşıyır — su, quru və şəbəkə səhifənin dizaynını izləyir';

  @override
  String get wn62HudMap =>
      'GTA dizaynının öz xəritəsi: oyunun HUD platası — dərin su, neon sahil, kəhrəba radar şəbəkəsi və tunel işləyəndə dünyanı gəzən skan';

  @override
  String get wn62Aether =>
      'Aether dizaynının güc düyməsi yenidən quruldu: disk nazik halqada dayanır, bağlanma qövsü halqanı gəzir və işlənmiş üz işığı tutur';

  @override
  String get wn62Gta =>
      'GTA qoşulma paneli ələ cavab verir — basanda bütün panel bir az çöker və qoşularkən güc nişanı geri çəkilir';

  @override
  String get speedTestSizeLight => 'Yüngül';

  @override
  String get speedTestSizeStandard => 'Standart';

  @override
  String get speedTestSizeFull => 'Tam';

  @override
  String get speedTestJitter => 'Titrəmə';

  @override
  String gazetteEdition(int n) {
    return 'Sayı $n';
  }

  @override
  String get gazetteBulletin => 'Təhlükəsizlik bülleteni';

  @override
  String get gazetteLiveWire => 'Canlı xəbər';

  @override
  String get wn56Speed =>
      'Sürət testi canlandı: hər istiqamət öz bağlantısında ölçür və sadə HTTP/1.1 danışır, yükləmə endirmənin pəncərisi bağlananda ölmür — panel yolun gecikməsini, titrəməsini və seçiləcək ölçünü əlavə edir.';

  @override
  String get wn56Gazette =>
      'Yeni ev görünüşü: qəzet — başlıqlı, xətli sütunlu, canlı xəbər lentli və tünel işləyəndə vuran mürəkkəb möhürlü birinci səhifə.';

  @override
  String get designIos => 'iOS';

  @override
  String get designIosDesc =>
      'Sistemin özü: qruplu cədvəllər, sekme barının xətti, status kartı və kapsul düyməsi — sistemin səsi ilə aydınlıq';

  @override
  String get gazetteSection => 'BÖLMƏ';

  @override
  String get wn58Lock =>
      'Tünel işləyəndə qulpun kilidi rəngini saxlayır: işarə artıq dayandığı səthi oxuyur — açıq qulpta tünd, tünddə ağ — ikon bir daha yox olmur.';

  @override
  String get wn58Enter =>
      'Qoşulmuş bölmə nəfəs alır: rəqəmlər yavaşca yaranır və yerləri altında açılır, eləcə də yolverirlər — kartlar artıq iki çərçivə arası sıçramır.';

  @override
  String get wn58Speed =>
      'Sürət testi yüngül qaçır: panel saniyədə çox on dəfə çəkilir, saat əli qısa düz xəttdə gəzir, üzlər sıçramadın yavaşca bir-birinə keçir.';

  @override
  String get wn58Ios =>
      'Yeni dizayn: iOS — sistemin öz görünüşü, qruplu cədvəllərdən sekme barının xəttinə, kapsul düyməli status kartınadək. Hər səhifə, kart, pəncərə və ikon sistemin səsi ilə, hər iki rejimdə.';

  @override
  String get wn58Pixel =>
      'Yeni dizayn: Pixel — Material You görünüşü, tonal səthlər, iri dolu kartlar, kapsul göstəricili bar və böyük başlıqlar. Hər səhifə, kart, pəncərə və ikon Androidin səsi ilə, hər iki rejimdə.';

  @override
  String get wn58Paper =>
      'Qəzet indi tam qəzetdir: öz bölmə zolağı çap nişanı və alt xətti ilə, hər ayrı səhifəyə bölmə başlığı, hər tənzimləmə qrupuna xətli kəpənzər qutusu — çap xətləri bütün tətbiqə çatdı.';

  @override
  String get wn59Flags =>
      'Bayraqlar hər dizaynın öz kəsiyini geyinir: iOS və «Əsir»də dairəvi medal, «Zed»də skvorkl, «Qəzet»də xətli lövhə, «Pixel»də böyük yumuşaq bucaqlar — çarx, zolaq və hər sətirin kiçik bayrağı onları izləyir.';

  @override
  String get wn59Map =>
      'Dünya xəritəsi öz dizaynın mürəkkəbi ilə çəkilir: «Qəzet»də kağızın isti qəhvəyisi, «Zed»də bənövşəyi gecənin bozu, «Pixel»də tonal mavi-boz — hər dizaynın dünyası öz səhifəsinə məxsusdur.';

  @override
  String get wn59Buttons =>
      'Qoşulma düymələri öz dizaynının səsi ilə danışır: «Pixel»də Material You-un böyük tonal həbi, qoşulma qurularkən nəfəs alan iOS kapsulu, və hər səhifənin kartlarının öz dizaynının hərəkəti ilə girişi.';

  @override
  String get wn59Scroll =>
      'Çarxlar və zolaqlar öz dizaynın fizikası ilə sürüşür: sistemin secməsi, Material-un sürətli dayanması və qatlanmaya qarşı duran kağızın ağırlığı.';

  @override
  String get flagAllPlaces => 'Bütün yerlər';

  @override
  String get gazetteRegions => 'İstiqamətlər';

  @override
  String get wn60Flags =>
      'Hər dizayn ölkələri indi öz yolu ilə göstərir: Bento-nun plitə taxtası, Pixel-in filtr çipləri, Aether-in kapsul seçimləri, iOS medallar dəsti, Zed-in səhifələnən taxtası və qəzetin öz çapı kimi yazılan istiqamət göstəricisi — çarx öz çarxını saxlayır.';

  @override
  String get wn60Bento =>
      'Bento dizaynı tam durur: öz isti palitrası — farfor və kömür, mandarin işığı, plitə dokası, squircle səhifə başlıqları, çalğılı kartlar və bayraq taxtası — hər səhifə, hər iki rejimdə.';

  @override
  String get wn60Spacing =>
      'Ana səhifələr bir ritmlə gedir: bölmələr arasındakı ölü zolaqlar gedib, son kartlar öz sıralarını doldurur və hər boşluq dizaynın saxladığı aralıqla nəfəs alır.';

  @override
  String get wn63Retired =>
      'Aether və zed dizaynları təqaüdə çıxdı: istifadəçiləri strukturlarını daşıyan dizaynlara keçir — aetherin cədvəlləri iOS-a, zedin bentosu Bentoya';

  @override
  String get wn63Map =>
      'GTA xəritəsi indi oyunun öz xəritəsi kimi oxunur: hər sərhəd yol kimi, hər server ölkəsində kəhrəba nişanı, seçilmiş yer göstərici kimi işıq sütunu və lövhədə adı ilə, guşədə kompas';

  @override
  String get wn63Servers =>
      'Serverlər səhifəsi hər dizaynin öz siyahısını geyir — iOS-un qrup cədvəli, qəzetin xətli göstəricisi, GTA-nın HUD yuvaları, pikselin tonal kartları, bento taxtası';

  @override
  String get wn63Accounts =>
      'Hesablar səhifəsi də dizaynı geyir: kartlar dizaynin öz yuvarlaqlığında, əlavə düyməsi dizaynin səsi ilə, dialoq başlıqları ekran üzlü qələmi ilə, sahələr dizaynin çərçivəsində';

  @override
  String get wn63Wheel =>
      'Silah çarxı oyunun öz ölçüsünə görə quruldu: sektor ayırıcılarının tam dairəsi, ikiqat işıqlı dilim, sayğacın göstərici qövsü, açılışın sıçrayışı və seçimin öz nəbzi';

  @override
  String get wn63Ios =>
      'iOS dizaynı daha dolu durur: status kartının vəziyyət yuyulması, medal dəstinin səhifə nöqtələri, hər snapdə tik';

  @override
  String get wn64Wheel =>
      'GTA çarxının medalları indi disk içinde oturur — oyunun öz düzümü ilə on iki oturacaq, nə kənar üstündə medal, nə ekranın kənarından keçən, nə də bir-birinə toxunan medallar';

  @override
  String get wn64Glass =>
      'Çarx oyunun öz şüşəsini geyindi: dünya disk altında yumşaq bulanıq olur, lövhə azca şəffafdır, parlağı yuxarıda toplanır';

  @override
  String get wn64Groups =>
      'iOS əsas səhifəsinin öz qrupları: sessiya cədvəli — tunnelin ünvanı bir toxunuşla mübadilə buferində — və sürətli əməllər: sürət testi, bağlantı ayarları, hesablar';

  @override
  String get wn64Headers =>
      'Hər səhifənin başlığı yenidən səhifənin eninə uzanır — geri oxu öz kənarında dayanır, ekranın ortasında deyil';

  @override
  String get wn64Pill =>
      'Material You həbünün yazısı yuvarlaq uclarının içində nəfəsini saxlayır';

  @override
  String get wn64Map =>
      'GTA xəritəsinin sərhədləri ilk geyiminə qayıtdı — sahil neonunu, quru isə nazik xətt kənarını saxladı';

  @override
  String get wn64Name => 'Pixel dizaynı indi öz adı ilə tanınır: Material You';

  @override
  String get wn65Gone =>
      'GTA dizayni getdi: öz evi, öz səhifələri, öz palitrası — beş dizayn qalır, adını hələ daşıyan parametrlər faylı çarxa düşür';

  @override
  String get wn65Tight =>
      'Ana səhifə hər dizaynda daha sıx yığıldı: ekranın qalan boşluğunun kartlar arasında açdığı çılpaq zolaqlar aradan qaldırıldı — çarx, plitkələr, qəzet, medallar və çiplər bir nəfəs məsafədə bir-birini izləyir, səhifə uzandığı yerdə sürüşür';

  @override
  String get wn65Radar =>
      'GTA dizaynının apardığı xəritə indi öz adı ilə durur: radar — eyni dərin su, kəhrəba tor və süzülmə, bu dəfə xəritə seçicisində öz adı ilə';

  @override
  String get wn67Port =>
      'Qoşulma portu ayarı silindi: serverlər yalnız server siyahısının kendilərinə verdiyi portda cavab verir — bir portu məcburi etmək bütün qoşulmaları bağlayırdı, onu hələ daşıyan konfiqurasiya ilk işə salmada buraxır';

  @override
  String get wn67Back =>
      'Qoşulma yenidən yerindədir — qalan hər şey 1.0.65-in qoyduğu yerdədir: beş dizayn, radar xəritəsi və sabit tunnel';

  @override
  String get designUr => 'URnetwork';

  @override
  String get designUrDesc =>
      'URnetwork üzü: dairəvi qoşulma düyməsi, yer kartı və yuxarı çəkilən canlı statistika paneli';

  @override
  String get urConnect => 'Qoşul';

  @override
  String get urDisconnect => 'Ayır';

  @override
  String get urChangeLocation => 'Dəyiş';

  @override
  String get urStatsTitle => 'Canlı statistika';

  @override
  String get urStatsHint => 'Yuxarı çəkin';

  @override
  String get urSpeedUp => 'Yuxarı';

  @override
  String get urSpeedDown => 'Aşağı';

  @override
  String get urSessionTime => 'Qoşulma müddəti';

  @override
  String get urSessionData => 'Sessiya datası';

  @override
  String get urExitLocation => 'Çıxış yeri';

  @override
  String get urLastTest => 'Son test';

  @override
  String get urNoData => 'Hələ data yoxdur';

  @override
  String get wn68Ur =>
      'URnetwork dizaynı seçicinə qoşulur: nöqtələri tunel gələndə toplanan dairəvi qoşulma düyməsi, yer kartı və enli «Qoşul» düyməsi — Görünüş bölməsindən seçin';

  @override
  String get wn68Stats =>
      'Əsas səhifənin alt kənarını yuxarı çəkin: canlı sürətlər, sessiya qrafiki, çıxış yeri, IP və son test — nüvədən onsuz da olmayan bir şey istəmir';

  @override
  String get wn68Toast =>
      'Üzən bildirişlər bulanıq effekti buraxdı: hər bildirişdə bir ağır effekt az, zəif telefonlar kadrlarını saxlayır';

  @override
  String get changeUi => 'UI/UX dəyiş';

  @override
  String get urReadyToConnect => 'Qoşulmağa hazır';

  @override
  String get urConnectFailed => 'Qoşulma alınmadı';

  @override
  String get wn69Ur =>
      'URnetwork ekranı olduğu kimi köçürülüb: pilləli kvadrat qoşulma üzü, «Başlamaq üçün toxun» pulsu, tunel qurularkən nöqtə şəbəkəsi və bitəndə yerləşən rəng sahələri';

  @override
  String get wn69Stats =>
      'Çəkil originalın həndəsəsini saxlayır: kənarda yer sətri və «Qoşul», altında isə canlı sürətlər, sessiya rəqəmləri, çıxış yeri və son test';

  @override
  String get urSectionGeneral => 'Ümumi';

  @override
  String get urSectionConnections => 'Bağlantılar';

  @override
  String get urSectionAppearance => 'Görünüş';

  @override
  String get urSectionAbout => 'Haqqında';

  @override
  String get urBatterySaverNote =>
      'Qoşulmuş ikən ana səhifənin hərəkətini sakitləşdirir.';

  @override
  String get urUsageTitle => 'Sessiya istifadəsi';

  @override
  String get urUsageTotal => 'Cəmi';

  @override
  String get urWhatsNew => 'Yeniliklər';

  @override
  String get urAboutUpdates => 'Tətbiq və yeniləmələr';

  @override
  String get wn70UrNav =>
      'URnetwork naviqasiyası dizayna qoşuldu: üzən morfing zolağı, neon parıltı, qabarcıqlar və kapsul — görünüşü Parametrlər → Görünüş bölməsindən seçin';

  @override
  String get wn70UrCards =>
      'URnetwork parametrlər ekranı: bölmələr və kartlar, dil, naviqasiya üslubu və çekmecədə sessiya istifadəsi zolağı';

  @override
  String get urQuickTitle => 'Sürətli seçimlər';

  @override
  String get urShare => 'Hotspot paylaşımı';

  @override
  String get urShareDesc =>
      'Bu telefonu keçidə çevirin: hotspotundakı cihazlar VPN-dən ona keçə bilər. Hotspotu yandırın, digər cihazı qoşun, sonra onun proksisini aşağıdakı ünvana qoyun.';

  @override
  String get urShareProxy => 'Proksi ünvanı';

  @override
  String get urShareCopied => 'Kopyalandı';

  @override
  String get urShareOpenHotspot => 'Hotspot parametrlərini aç';

  @override
  String get urShareOn => 'Paylaşım açıqdır — proksi hotspotda cavab verir.';

  @override
  String get urShareNeedsVpn =>
      'Əvvəlcə VPN-i qoşun; paylaşılan cihazlar onun tunelindən keçir.';

  @override
  String get urShareSteps =>
      '1. Telefonun hotspotunu yandırın\n2. Digər cihazı hotspota qoşun\n3. O cihazda Wi-Fi şəbəkəsinin proksisini açıb Manual seçin\n4. Serverə yuxarıdakı ünvanı qoyun — eyni ünvan SOCKS5-ə də cavab verir';

  @override
  String get urShareNote =>
      'VPN qoşulu olduğu müddətdə işləyir. Nüvənin proksisi eyni portda həm HTTP, həm SOCKS5-ə cavab verir; paylaşım söndükdə port yenidən yalnız özünə qulaq aspırır.';

  @override
  String get wn71Nav =>
      'Naviqasiya indi yalnız klassik alt zolaqdır — hərəkətli həb, neon parıltısı, qabarcıqlar və kapsul öz seçicisiylə gedir.';

  @override
  String get wn71Stats =>
      'Çəkmənin statistikası orijinalın dəqiqliyiylə danışır: mərkəz oxuna güzgülənmiş ötürmə qrafiki, hər istiqamətin zirvəsi öz yerində, hər sürət 2.50 KiB/s kimi.';

  @override
  String get wn71Drawer =>
      'Yuxarı çəkilən çekmece naviqasiyanın altında dayanır və sürətli seçimlər alır: kill açarı, bildirişin sürəti və bayrağı, tətbiqə görə marşrut, hotspot paylaşımı.';

  @override
  String get wn71Share =>
      'Hotspot paylaşımı: telefonu hotspotundakı cihazlar üçün VPN darvazasına çevirin — bir açar proksini açır, səhifə ünvanı və addımları deyir.';

  @override
  String get wn72Sheet =>
      'Yuxarı çəkilən çekməcə ilə alt zolaq arasındakı qara qat gedib: çekməc indi zolağa toxunur, yer kartı isə kənarın arxasında gizlənmək əvəzinə tam yerində dayanır.';

  @override
  String get wn72Settings =>
      'Parametrlər səhifəsi indi bütün seçimləri daşıyır: qoruma sətirləri (kill açarı və sistemin daimi rejimi), telefonun açılmasında qoşulma və avtomatik quraşdırma, sürət vahidi, fəaliyyətsizlikdə kəsmə və data limiti, diaqnostika, şəbəkə və keçmə bölmələri, hər tətbiqin istifadəsi və batareya bələdçisi.';

  @override
  String get wn73Appearance =>
      'Parametrlərdə indi «Görünüş» bölməsi var: ana səhifənin dizaynı — klassik düzümlər və URnetwork görünüşü, hər biri bir klik qonşudur —, temanın rejimi, vurğu rəngi və xəritənin növü və üslubu.';

  @override
  String get wn73Notifications =>
      'Bildirişin öz açarları da parametrlərə qoşuldu: bildirişdə canlı sürət və adın yanında ölkənin bayrağı.';

  @override
  String get publicEngine =>
      'Ümumi qoşulma';

  @override
  String get publicEngineHint =>
      'Mozilla relesinin əvəzinə öz serverlərin üzərindən qoşul: abunə linki əlavə et və ya server linklərini yapışdır (ss, vmess, vless, trojan), sonra birini seç.';

  @override
  String get pubEngineFirefox =>
      'Firefox';

  @override
  String get pubEnginePublic =>
      'Ümumi';

  @override
  String get pubServersEmpty =>
      'Hələ server yoxdur: abunə əlavə et və ya link yapışdır.';

  @override
  String get pubAddSubscription =>
      'Abunə əlavə et';

  @override
  String get pubPasteLinks =>
      'Linkləri yapışdır';

  @override
  String get pubPingAll =>
      'Hamısını yoxla';

  @override
  String get pubProbe =>
      'Qoşulmanı yoxla';

  @override
  String get pubProbePass =>
      'Trafik serverdən keçir.';

  @override
  String get pubAdd =>
      'Əlavə et';

  @override
  String get pubImportHint =>
      'Hər sətirdə bir link: ss://… vmess://… vless://… trojan://…';

  @override
  String get pubSubscriptionUrl =>
      'https://example.com/subscription';

  @override
  String get pubDeleteServer =>
      'Bu serveri sil';

  @override
  String get pubDown =>
      'əlçatmaz';

  @override
  String get xrayTitle =>
      'X-ray';

  @override
  String get xrayEntryHint =>
      'İctimai qoşulmanın öz səhifəsi: standart mənbə hazırdır — öz abunəliklərinizi və ya linklərinizi əlavə edin, serverləri sınayın və ən sürətlini seçin.';

  @override
  String get engineFirefoxNote =>
      'Hazırkı bağlantı «Ümumi» mühərriki ilə gedir; bu bölmənin seçimləri yalnız Firefox bağlantısına aiddir və Ümumi mühərrikə təsir etmir.';

  @override
  String get urTransports => 'Daşımalar';

  @override
  String get urTransportUnused => 'İstifadə olunmayan';

  @override
  String get urIpFamilyDual => 'Dualstack';

  @override
  String get urIpFamilyV4 => 'IPv4';

  @override
  String get urIpFamilyV6 => 'IPv6';

  @override
  String get urSplitStarter => '0 bölünmüş tətbiq';

  @override
  String urSplitRulesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bölmə qaydası',
      one: '1 bölmə qaydası',
    );
    return '$_temp0';
  }

  @override
  String get urStatsLocal => 'Yerli statistika';

  @override
  String get urDirectTraffic => 'Birbaşa trafik';

  @override
  String get urDnsCard => 'Xüsusi DNS';

  @override
  String get urDnsRowDoh => 'DNS over HTTPS';

  @override
  String get urDnsRowDot => 'DNS over TLS';

  @override
  String get urDnsRowPlain => 'Şifrələnməmiş DNS';

  @override
  String get urDnsRowLocal => 'Yerli DNS';

  @override
  String get urOn => 'Aktiv';

  @override
  String get urOff => 'Sönlü';

  @override
  String get urDnsAdguard => 'AdGuard (reklam bloklayıcısı)';

  @override
  String get urDnsBlocker => 'Reklam və izləyici bloklayıcısı';

  @override
  String get urDnsBlockerNote =>
      'Hər adı blok siyahısı ilə yoxlayır, istənilən DNS seçimi ilə birlikdə.';

  @override
  String get wn74 =>
      'Çəkmə cədvəli orijinalın statistika bölmələrini daşıyır: canlı qrafik altında daşıyma zolağı və ünvan ailələri, bölünmüş tətbiqlər sətri, yerli trafik kartı və öz səhifəsi olan xüsusi DNS kartı — hazır seçimlər, əl ilə siyahı və reklam bloklayıcısı.';

  @override
  String get urNotConnectedMap => 'Qoşulu deyil';

  @override
  String get urProfile => 'Hesab';

  @override
  String get urUsageUsed => 'İstifadə olunan';

  @override
  String get urUsageAvailable => 'Qalan';

  @override
  String get wn75 =>
      'Ur dizayn artıq tətbiqin öz üzüdür: üzən şüşə kapsul susmaya görə naviqasiyanı daşıyır, parametrlərdə yanında sürüşən kapsul və klassik zolaq durur; kürə, tunelin durduğu ölkəyə döner; cədvəl hesabı istifadə zolağı ilə geyinir; və hər kartın yazısı tam oxunur — artıq kəsilmiş söz yoxdur.';

  @override
  String get wn76Mark =>
      'Tətbiqin yeni nişanı: piksel kürə — ur dizaynının dünyanı çəkdiyi kvadrat şəbəkə üstündə, tunelin dayandığı yerdə bir mavi piksel — başladıcı ikonunda, masaüstü ikonlarında və «Haqqında» səhifəsində.';

  @override
  String get wn76Nav =>
      'Naviqasiya klassik zolağa qayıdır, əvvəldən təmiz: zolağın üst kənarının altında incə çəhrayı xal seçilmiş vərəqə sürüşür. Üzən görüntülər gedib, öz ayarlar sırası ilə birlikdə.';

  @override
  String get wn76Button =>
      'Qoşulma düyməsi formasını saxlayır və təfərrüatlarını qazanır: dolğun üst kənarında bir qıraş işıq, altında yumşaq halə, vəziyyətlər arasında hamar keçid, və tunel dayanarkən sözün yanında canlı yaşıl nöqtə.';

  @override
  String get wn77Mark =>
      'Tətbiqin öz rəsmi nişanı qayıtdı: bir buraxılış piksel kürə onun yerində durmuşdu, yenidən yazı işarəsi gecə daşının üstündə — başladıcıda, masaüstü ikonalarında və sənədlərdə.';

  @override
  String get wn77Notes =>
      'Tətbiqin bildirişləri yenə bildiriş kimi oxunur: nişan öz sakit dairəsində, sözlər tətbiqin öz şriftində mərkəzdə, altdan nə altxəttir nə yad üslub sızır.';

  @override
  String get wn77Button =>
      'Qoşma düyməsi tunel qalxdığı anda cavab verir: artıq təsdiq testinin arxasında gözləmir. Bloklanıb qayıdan yol yenə «qoşulur» deyir.';

  @override
  String get wn77Globe =>
      'Kürə indi kamerasını tunelin ölkəsinə aparır: kiçik ölkə dərin yaxınlaşır, geniş ölkə yerində qalır, tunel sönəndə kamera geri çəkilir.';

  @override
  String get wn77Bar =>
      'Klassik panelin işığı seçilmiş vərəqin arxasınca gedir: ikonanın arxasında yumşaq bir işığ sürüşür, ikona öz haləsində qalxır.';

  @override
  String get wn78Globe =>
      'Kürə yenə özüdür: tam kürə, tunelın ölkəsi üzükli nöqtəsinin altında — onu düz xəritəyə çevirən dərin yaxınlaşma getdi.';

  @override
  String get wn78Sections =>
      'Ana çekmecenin hər bölməsi öz gedişi ilə gəlir: hər kart üstündəkindən bir vuruş sonra öz yerinə oturur.';

  @override
  String get wn78Servers =>
      'Serverlər səhifəsi dizaynın öz kartlarını geyir: saç xətti kənarlı yaxın-qara plitələr, seçilmiş ölkə ətrafında çəhrayı üzük, iki avtomatik seçim isə təmiz vektor işarələri ilə.';

  @override
  String get wn78Notes =>
      'Üzən bildirişlər özünü çəkən iki yeni işarə aldı: yeniləmənin bir-birini qovan oxları və yadda saxlama səbətinə enən ox.';

  @override
  String get wn78Nav =>
      'Panelin işığı nəfəs alır: seçilmiş yerin haləsi şişib sakinləşir, ikona xəttini dolmasına təhvil verir, çəhrayı saç yumşaq yayla sürüşür.';

  @override
  String get urWifiGuard => 'Wi-Fi qarovçusu';

  @override
  String get urWifiGuardDesc =>
      'Tunel telefonun öz şəbəkələrinə uyar: icazə verdiyiniz yerlərdə özü qoşulur, etibar etdiyiniz şəbəkələrdə kənarlaşır.';

  @override
  String get urWifiGuardNow => 'İndiki şəbəkə';

  @override
  String get urWifiGuardNetCell => 'Mobil data';

  @override
  String get urWifiGuardHidden => 'Adı sistem gizlədib';

  @override
  String get urWifiGuardTunnelOn => 'Tunel yanandır';

  @override
  String get urWifiGuardTunnelOff => 'Tunel sönülüdür';

  @override
  String get urWifiGuardWillConnect => 'Qarovçu burada özü qoşulacaq.';

  @override
  String get urWifiGuardOn => 'Tunel burada dayanıb.';

  @override
  String get urWifiGuardLeaving => 'Qarovçu tuneli burada söndürəcək.';

  @override
  String get urWifiGuardStaysOff => 'Tunel bu şəbəkədən kənar durur.';

  @override
  String get urWifiGuardIdle => 'Heç bir qayda burada iş istəmir.';

  @override
  String get urWifiGuardRules => 'Qaydalar';

  @override
  String get urWifiRuleWifi => 'Wi-Fi-də qoşulmaq';

  @override
  String get urWifiRuleWifiHint =>
      'Telefon etibarlanmamış Wi-Fi-yə qoşulanda tunel özü qalxır.';

  @override
  String get urWifiRuleCell => 'Mobil datada qoşulmaq';

  @override
  String get urWifiRuleCellHint =>
      'Telefon mobil dataya qayıtanda tunel özü qalxır.';

  @override
  String get urWifiRuleLeave => 'Etibarlı şəbəkələrdə kənarlaşmaq';

  @override
  String get urWifiRuleLeaveHint =>
      'Aşağıda etibarlı işarəsi alan şəbəkədə tunel kənarlaşır — ev evdir.';

  @override
  String get urWifiGuardTrusted => 'Etibarlı şəbəkələr';

  @override
  String get urWifiGuardTrustedEmpty =>
      'Hələ heç nə etibarlı deyil. Güvəndiyiniz Wi-Fi-yə qoşulub burada işarələyin.';

  @override
  String get urWifiGuardAdd => 'Bu şəbəkə etibarlıdır';

  @override
  String get urWifiGuardLocation =>
      'Android icazə olmayanda şəbəkənin adını gizlədir — qarovçu şəbəkələri ayırd etmək üçün ona ehtiyac duyur. Məkan heç vaxt oxunmur.';

  @override
  String get urWifiGuardAllow => 'Məkana icazə';

  @override
  String get urWifiGuardNote =>
      'Qarovçu tətbiq yaşadıqca dinləyir: tunel yananda həmişə oyaqdır, tunel sönülü olanda tətbiq açıq və ya son işlərdə qalanda cavab verir. Tətbiqin yenidən açılışı qaydaları indiki şəbəkəyə bağlayır. Tətbiqin öz əli ilə söndürmə yarım saat eyni şəbəkədə qoşulma qaydalarını sakit saxlayır.';

  @override
  String get wn79Guard =>
      'Wi-Fi qarovçusu: tunel telefonun öz şəbəkələrinə uyar — işarələnməmiş Wi-Fi-də özü qoşulur, mobil datada istəyinizlə qalxır, etibarlı şəbəkələrdə kənarlaşır.';

  @override
  String get wn79Nav =>
      'Panel yürüyür: seçim saçı komet kimi öz yerindən yollanır — yolda uzanan çəhrayı lent kimi gəlib düz saç kimi qonur — ev sekmesində tunelin öz nöqtəsi deyir (yaşıl oturanda, kəhrəba yolda), səhifələr isə indi barmağın seçdiyi tərəfdən gəlir.';

  @override
  String get wn80Charts =>
      'Sessiyanın qrafikləri yenidən hərəkət edir: göndərmə-qəbul pəncərəsi və birbaşa ötürmənin öz qrafiki indi saniyələrlə irəliləyir — əvvəllər ilk çərçivədə donmuşdular.';

  @override
  String get wn80Home =>
      'Ana səhifə yüngül oxunur və hamar gəzir: vəziyyət nöqtəsi bağlantı qurularkən nəfəs alır, canlı sürətlər işarələri arasında sürüşür, kvota zolağı öz yerinə yürüyür, qrafiklər gedən dolğu və işıqlı kənar geyir, hər səhifə bir yumşaq hərəkətlə açılır.';

  @override
  String get wn81Fixes =>
      'Batareya bələdçisi və tətbiq istifadəsi artıq qayıdışı eşidir: icazəni verin, qayıdın və səhifə dərhal deyir — səhifəni yenidən açmaq lazım deyil. Jurnal səhifəsi nüvə uzaqda olanda boş qutu əvəzinə bunu deyir, sessiyanın son sətirlərini saxlayır, və jurnalı telefondan bütöv paylaşmaq olar.';

  @override
  String get wn81Nav =>
      'Zolaq enmə qığılcımı qazandı: seçim kometası seçilmiş oturacağa toxunanda kiçik halqa şüaları ilə açılıb sönür. Və sağdan-sola dillərdə komet indi barmağın əsl seçdiyi oturacağa enir — saç və işıq orada razı deyildi.';

  @override
  String get wn81About =>
      '«Haqqında» səhifəsi öz otağını geyindi: loqo temanın rəngində halqanın içində nəfəs alır, ad nümayişin səsi ilə oxunur, buraxılış nişanda oturur, Play Protect qeydi öz qalxanı arxasında dayanıb.';

  @override
  String get wn81Font =>
      'Sözlər yeni səs geyindi: Rubik yuvarlaq səsi ilə latın dillərini və rus dilini daşıyır, Lalezar isə — plakatın səsi — fars və ərəb başlıqlarını. Hər dil yenə tətbiqin özü ilə gətirdiyi şriftlə tam oxunur.';

  @override
  String get urShareFailed =>
      'Paylaşım qurulmadı — nüvə cavab vermədi. VPN-i qoşub yenidən cəhd edin.';

  @override
  String get urWifiGuardLocationOff =>
      'İcazə var, amma sistemin məkan xidmətləri söndür — Android Wi-Fi-nin adını onlar yanana qədər gizlədir. Məkanı yandırıb geri qayıdın.';

  @override
  String get urWifiGuardOpenLocation => 'Məkan parametrlərini aç';

  @override
  String get wn82Fixes =>
      'İstifadə səhifəsi artıq sistemin öz siyahısında dayanır: manifest İstifadəyə giriş icazəsini bəyan edir, ona görə tətbiq «İstifadəyə giriş olan tətbiqlər» siyahısında görünür və açarı nəhayət keçirmək olar. Hotspot paylaşımı və Wi-Fi qoruyucusu istisna mətnləri əvəzinə sözlə danışır, qoruyucu Wi-Fi adı arxasında gizləndikdə məkan xidmətlərinin qapısını da saxlayır. İstifadə səhifəsi indi icazəni addım-addım aparır — mağazadan kənar quraşdırılmış tətbiqlər üçün Android-un məhdud parametrlər divarının öz iki addımlı bələdçisi var və sistemin qapıları bir toxunuş qədər yaxındadır. Wi-Fi qarovulunun qeydləri sıxılmış sütun əvəzinə kartın bütün enində oxunur, seçim halqası tablar arasında yol alır və ana səhifə vərəqi ondan bir nəfəs uzaq durur, haqqında səhifəsi isə hər şeyə öz sakit kartını geyindirir.';

  @override
  String get wn82Improved =>
      'Haqqında səhifəsi yaradıcının öz düzümünü geyinir: ağ lövhə üstündə söz nişanı — halə halqası getdi — ad, versiya çipi və qeyd bir təmiz sütunda. Naviqasiya indi üzən: ekranın dibi üstündə dok, seçilmiş oturacaq tətbiqin öz qradiyentinin halqasını geyir.';

  @override
  String get wn82Added =>
      'İşıq rejimi hər səhifəyə çatır: ur dizaynının gündüzü gecesinin kağızda yenidən oxunuşudur — solğun zəmin üstündə ağ kartlar, eyni çəhrayı və göy oxunuşu saxlamaq üçün kifayət qədər dərinləşib. Tema parametrlərindəki İşıq seçimi indi dediyini edir.';

  @override
  String get urShareHint => 'Tuneli hotspotdakı cihazlara ötürün';

  @override
  String get urShareHotspotOn => 'Hotspot aktivdir';

  @override
  String get urShareHotspotOff => 'Hotspot söndürülüb';

  @override
  String get urShareNoAddress =>
      'Hotspotu yandırın — ünvan dərhal burada görünəcək';

  @override
  String get urSharePort => 'Port';

  @override
  String get urShareQr => 'Digər cihazın kamerasını bura tutun';

  @override
  String get urShareCopySocks => 'SOCKS5 kimi köçürün';

  @override
  String get urShareSend => 'Ünvanı göndərin';

  @override
  String get accountsGuideUnlimited =>
      'Firefox hesablarının hal-hazırda limitsiz trafiki var.';

  @override
  String get delayFromLastTest => 'Əvvəlki testdən';

  @override
  String get signInDns =>
      'DNS cavab vermədi. Ayarlarda sistem DNS-ini yandırın və ya ayarları sıfırlayın.';

  @override
  String get settingsNoMatch => 'Heç nə tapılmadı';

  @override
  String get noLocationAnswered =>
      'Serverlər bu internetdə bloklanıb. Əsas səhifədə qoşulma düyməsinə basın; tətbiq bloku keçməyin yolunu özü tapacaq. Sonra yenidən yoxlayın.';

  @override
  String get dataUsage => 'Məlumat istifadəsi';

  @override
  String get usageYesterday => 'Dünən';

  @override
  String get usageNone => 'Hələ heç nə istifadə olunmayıb.';

  @override
  String get usageDown => 'Endirmə';

  @override
  String get usageUp => 'Yükləmə';

  @override
  String get usageVpn => 'VPN trafiki';

  @override
  String get usageDirect => 'Birbaşa trafik';

  @override
  String get usageReset => 'Məlumat istifadəsini sıfırla';

  @override
  String get usageResetTitle => 'Məlumat istifadəsini sıfırla';

  @override
  String get usageResetBody =>
      'Bütün günlərin istifadə statistikası silinəcək və bunu geri qaytarmaq mümkün deyil.';

  @override
  String get usageResetConfirm => 'Sıfırla';

  @override
  String get usageAll => 'Hamısı';

  @override
  String usagePage(int page, int pages) {
    return 'Səhifə $page / $pages';
  }

  @override
  String get usageNewer => 'Daha yeni günlər';

  @override
  String get usageOlder => 'Daha köhnə günlər';

  @override
  String delayProgress(int done, int total) {
    return '$total yerdən $done yoxlanıldı';
  }

  @override
  String get stopDelayTest => 'Dayandır';

  @override
  String get showAppModeSwitch => 'Sürətli VPN rejimi dəyişimi';

  @override
  String get autostartShowsWindow => 'Proqramın pəncərəsini göstər';

  @override
  String get monthlyData => 'Trafik';

  @override
  String get appClipboardImport => 'Mübadilə buferindən idxal et';

  @override
  String get appClipboardExport => 'Mübadilə buferinə köçür';

  @override
  String get appClipboardUnavailable =>
      'Mübadilə buferinə daxil olmaq mümkün olmadı.';

  @override
  String get appClipboardNoMatches =>
      'Mübadilə buferindəki paket adlarına uyğun quraşdırılmış tətbiq yoxdur.';

  @override
  String get appClipboardMerge => 'Birləşdir';

  @override
  String get appClipboardReplace => 'Əvəz et';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Quraşdırılmış $count tətbiq tapıldı. Onları cari seçimə əlavə etmək, yoxsa seçimi əvəz etmək istəyirsiniz?',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tətbiq idxal edildi.',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paket adı kopyalandı.',
    );
    return '$_temp0';
  }

  @override
  String get modeAllApps => 'Bütün tətbiqlər';

  @override
  String get modeAllAppsHint => 'Bütün tətbiqlər VPN-dən keçir';

  @override
  String get modeSelectedApps => 'Seçilmiş tətbiqlər';

  @override
  String get modeSelectedAppsHint => 'Yalnız seçilmiş tətbiqlər';

  @override
  String selectedAppsCount(String count) {
    return 'Seçilmiş tətbiqlər  $count';
  }

  @override
  String get autoSelectApps => 'İran tətbiqlərini avtomatik seç';

  @override
  String get autoSelectTitle => 'İran tətbiqləri tapıldı';

  @override
  String get autoSelectExplain => 'Bunlar İran xidmətlərinə bənzəyir: tanınan adlar, İranın .ir domenindəki paketlər və farsca adlı tətbiqlər. İstəmədiklərinizi çıxarın.';

  @override
  String autoSelectConfirm(int count) {
    return '$count ədəd seç';
  }

  @override
  String get autoSelectNone => 'Bu telefonda İran tətbiqi tapılmadı';

  @override
  String autoSelectSelected(int count) {
    return '$count İran tətbiqi seçildi';
  }

  @override
  String get wn241Bar => 'Əsas səhifənin tətbiq zolağı, əsl tətbiqin özü: bütün tətbiqlər, seçilmişlər və proksi; seçilmişlərin sayı səhifələrini açır.';

  @override
  String get wn241Auto => 'Avtomatik seçim: İran tətbiqləri tapılır və bir toxunuşla seçilir.';

  @override
  String get wn241Cards => 'Kartların düzülüşü və girişi bütün dizaynlarda yüngül və təmiz oldu; mətnlər tam sözləri ilə.';

  @override
  String get wn241Lag => 'Tətbiq yüngül gəzir: ləngidən boş sorğular və yenidən çəkilişlər silindi.';

  @override
  String get wn241Engine => 'Ümumi mühərrik bölməsi silindi; tətbiq yalnız Mozillanın relesində gəzir.';

  @override
  String get allTrafficThroughVpn => 'Telefonun bütün trafiki VPN-dən keçir.';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'Şəbəkəniz Mozilla-nı bloklayanda bağlantı Cloudflare-in WARP-ı üzərindən gedir.';

  @override
  String get warpUnavailable => 'WARP bu versiyada yoxdur.';

  @override
  String get warpServer => 'WARP serveri';

  @override
  String get warpSitesSee => 'Saytların gördüyü';

  @override
  String get warpLog => 'WARP jurnalı';

  @override
  String get warpHelped => 'WARP vasitəsilə qoşulub';

  @override
  String get warpNetwork => 'Şəbəkəniz';

  @override
  String get warpTest => 'WARP-ı yoxla';

  @override
  String get warpTesting => 'Yoxlanılır…';

  @override
  String get warpTestFailed => 'İşləmədi';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'WARP-ın öz çıxışı';

  @override
  String get warpLogCopy => 'Jurnalı kopyala';

  @override
  String get warpLogClear => 'Jurnalı təmizlə';

  @override
  String get warpPath => 'Bağlantı yolu';

  @override
  String get warpOnlyWarnTitle => 'Yalnız WARP istifadə edilsin?';

  @override
  String get warpOnlyWarn =>
      'Mozilla istifadə olunmayacaq və bütün bağlantılar WARP vasitəsilə gedəcək. Əminsiniz?';

  @override
  String get warpOnlyConfirm => 'Aç';

  @override
  String get failWarp => 'WARP qoşulma yolu axtarır. Zəhmət olmasa gözləyin.';

  @override
  String get upstreamProxyTest => 'Yoxla';

  @override
  String get upstreamProxyWorks => 'Proksi işləyir';

  @override
  String get upstreamProxyNoAnswer =>
      'Bu proksi vasitəsilə heç bir cavab gəlmədi. Ünvanı, portu və girişi yoxlayın.';

  @override
  String get warpMode => 'WARP rejimi';

  @override
  String get warpModeAuto => 'Avtomatik';

  @override
  String get warpModeAutoHint =>
      'Əvvəlcə Mozilla-ya birbaşa qoşulur, alınmasa WARP vasitəsilə.';

  @override
  String get warpModeAlways => 'Həmişə WARP vasitəsilə';

  @override
  String get warpModeAlwaysHint =>
      'Mozilla-ya qoşulma həmişə WARP vasitəsilə gedir.';

  @override
  String get warpModeOnly => 'Yalnız WARP';

  @override
  String get warpModeOnlyHint =>
      'Mozilla kənarda qalır və hər şey WARP vasitəsilə gedir.';

  @override
  String get warpModeOff => 'Söndürülüb';

  @override
  String get warpModeOffHint => 'WARP istifadə olunmur.';

  @override
  String get failWarpGaveUp => 'WARP qoşula bilmədi. Yenidən cəhd edin.';

  @override
  String get resetSettings => 'Ayarları sıfırla';

  @override
  String get resetSettingsText =>
      'Standart ayarlara qayıtmaq istədiyinizə əminsiniz?';

  @override
  String get reset => 'Sıfırla';

  @override
  String get resetSettingsDone => 'Ayarlar sıfırlandı';

  @override

  @override

  @override
  String get profileTitle => 'Bağlantı profili';

  @override
  String get profileCustom => 'Fərdi';

  @override
  String get profileStandard => 'Standart';

  @override
  String get profileStandardHint => 'Tətbiqin öz standart qurğuları — hər şey balanslaşdırılıb';

  @override
  String get profileGaming => 'Oyun';

  @override
  String get profileGamingHint => 'Ana səhifədə canlı gecikmə, təzə pinglər və ekranın yanması';

  @override
  String get profileStability => 'Maksimum sabitlik';

  @override
  String get profileStabilityHint => 'Tunnel öz-özünə yenidən qoşulur və pinglər təzə qalır';

  @override
  String get profileSaver => 'Batareya qənaəti';

  @override
  String get profileSaverHint => 'Animasiyalar və nabizlər yavaşıyır, batareya daha uzun davam edir';

  @override
  String get urSectionNotifications => 'Bildirişlər və rəy';

  @override
  String get urSectionSession => 'Sessiya';

  @override

  @override
  String get wn243Profiles => 'Bağlantı profilləri: standart, oyun, maksimum sabitlik və batareya qənaəti — hər paket bir toxunuşla tətbiq olunur';

  @override

  @override
  String get wn243UrSections => 'Qurğuların düzəlişi: ümumi açarlar öz bölmələrinə ayrılır — bildirişlər və rəy, sessiya — yenidən qoşulma qoruma bölməsinə qoşulur';

  @override
  String get wn244Pause => 'Tunnelin dayandırılması: 15 dəqiqə, 30 və ya bir saat — bağlantı kəsilir və müddət bitəndə öz-özünə qayıdır; yenidən başlatma dayandırmanı ləğv etmir';

  @override
  String get wn244HeadsUp => 'Veri həddinin xəbərdarlığı: sessiya həddin 85%-i keçəndə bir sətir xəbər verir — qərar üçün hələ vaxt var';

  @override
  String get wn244Map => 'Xəritədə seçilmiş ölkə yalnız sərhəd xətti ilə oxunur — bayraq götürülüb, xəttin altında durum rənginin yumşaq işığı nəfəs alır';

  @override
  String get wn244Arrival => 'Bağlantının öz işığı: gözləyən söz yürüyən parlaq daşıyır, təsdiqlənən bağlantı kapsuldan bir halqa yayılır, əsas səhifənin kartları barmağın basmasına yay ilə cavab verir';

  @override
  String get wn244Look => '«İfadəli» görünüm təqaüdə çıxdı: pixel dizaynının Material You dilini daşıyırdı, indi onu geyənlər pixel geyir';

}
