// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Homa VPN';

  @override
  String get slideToConnect => 'اسحب للاتصال';

  @override
  String get slideToDisconnect => 'اسحب للفصل';

  @override
  String get navOverview => 'نظرة عامة';

  @override
  String get navAccounts => 'الحسابات';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get stateConnected => 'متصل';

  @override
  String get stateConnecting => 'جارٍ الاتصال…';

  @override
  String get stateWaiting => 'في الانتظار';

  @override
  String get waitingForAccount =>
      'أضف Firefox Account من صفحة الحسابات للاتصال.';

  @override
  String get waitingForEnabledAccount =>
      'كل الحسابات متوقفة. شغّل أحدها من صفحة الحسابات.';

  @override
  String get stateError => 'خطأ';

  @override
  String get stateUnknown => 'غير معروف';

  @override
  String get restartProxy => 'إعادة تشغيل البروكسي';

  @override
  String copied(String value) {
    return 'تم نسخ $value';
  }

  @override
  String get activeAccount => 'الحساب النشط';

  @override
  String get noActiveAccount => 'لا يوجد حساب نشط';

  @override
  String get quotaNotRead => 'لم يُعرف الرصيد بعد';

  @override
  String get unlimited => 'غير محدود';

  @override
  String usedOf(String used, String limit) {
    return 'استُخدم $used من $limit';
  }

  @override
  String resets(String date) {
    return 'يُصفَّر في $date';
  }

  @override
  String switchAt(int percent) {
    return 'يُبدَّل الحساب عند $percent%';
  }

  @override
  String get publicIp => 'عنوان IP العام';

  @override
  String get testConnection => 'اختبار الاتصال';

  @override
  String get testing => 'جارٍ الاختبار…';

  @override
  String get testFailed => 'فشل';

  @override
  String milliseconds(int value) {
    return '$value مللي ثانية';
  }

  @override
  String get justNow => 'الآن';

  @override
  String minutesAgo(int n) {
    return 'منذ $n دقيقة';
  }

  @override
  String hoursAgo(int n) {
    return 'قبل $n ساعة';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count يومًا',
      few: 'قبل $count أيام',
      two: 'قبل يومين',
      one: 'قبل يوم',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return 'في $time';
  }

  @override
  String durationDays(int d, int h) {
    return '$d ي $h س';
  }

  @override
  String durationHours(int h, int m) {
    return '$h س $m د';
  }

  @override
  String durationMinutes(int m, int s) {
    return '$m د $s ث';
  }

  @override
  String durationSeconds(int s) {
    return '$s ث';
  }

  @override
  String accountsGuide(String size) {
    return 'لكل Firefox Account رصيد $size شهريًا. يمكنك إضافة عدة حسابات: عندما ينفد أحدها، ينتقل التطبيق إلى التالي تلقائيًا.';
  }

  @override
  String accountsOrderNote(int percent) {
    return 'بترتيب هذه القائمة: كل حساب حتى $percent٪، والحساب الأخير حتى نفاد بياناته.';
  }

  @override
  String get addAccount => 'إضافة حساب';

  @override
  String lowQuotaNotice(String size) {
    return 'رصيد هذا الحساب على وشك النفاد. أضف حسابًا آخر لتحصل على $size إضافية.';
  }

  @override
  String get noAccounts => 'لا توجد حسابات بعد';

  @override
  String get noAccountsHint => 'أضف Firefox Account للاتصال.';

  @override
  String get delayTestFailed => 'تعذّر قياس تأخير الخوادم. تحقّق من الإنترنت.';

  @override
  String get createAccountTitle => 'ليس لديك Firefox Account؟';

  @override
  String get createAccountHint =>
      'أنشئ حسابًا مجانيًا على accounts.firefox.com، ثم عد واضغط «إضافة حساب».';

  @override
  String get moveUp => 'نقل لأعلى';

  @override
  String get moveDown => 'نقل لأسفل';

  @override
  String get statusActive => 'نشط';

  @override
  String get statusReady => 'جاهز';

  @override
  String get statusNeedsSignIn => 'يلزم تسجيل الدخول';

  @override
  String get statusReserved => 'محجوز';

  @override
  String get statusUnavailable => 'غير متاح';

  @override
  String statusUnavailableUntil(String date) {
    return 'غير متاح حتى $date';
  }

  @override
  String get statusDisabled => 'معطّل';

  @override
  String get statusEnabled => 'مفعّل';

  @override
  String get useNow => 'استخدام الآن';

  @override
  String get signInAgain => 'تسجيل الدخول مجددًا';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'بلغ استهلاك هذا الحساب $percent%، فتولّى الحساب التالي.';
  }

  @override
  String get reasonQuotaExhausted =>
      'نفد رصيد هذا الشهر؛ يُستخدم مجددًا بعد التصفير الشهري.';

  @override
  String get reasonSignInRequired => 'سجّل الدخول مجددًا لاستخدام هذا الحساب.';

  @override
  String get reasonSignInConfirm =>
      'تطلب Mozilla تأكيد تسجيل الدخول: اضغط «تسجيل الدخول مجددًا» (يلزم الرمز فقط).';

  @override
  String reasonSignInFailed(String detail) {
    return 'فشل تسجيل الدخول التلقائي ($detail). سجّل الدخول مجددًا.';
  }

  @override
  String reasonSignInWait(String time) {
    return 'توقف آخر تسجيل دخول تلقائي عن العمل بعد قليل؛ المحاولة التالية الساعة $time.';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'لم يكتمل تسجيل الدخول التلقائي ($detail)؛ ستتم المحاولة مجددًا الساعة $time.';
  }

  @override
  String get reasonNotEntitled =>
      'رفضت Mozilla هذا الحساب؛ ستتم المحاولة لاحقًا.';

  @override
  String get more => 'المزيد';

  @override
  String get refreshQuota => 'تحديث الرصيد';

  @override
  String get remove => 'إزالة';

  @override
  String get removeTitle => 'إزالة الحساب؟';

  @override
  String removeBody(String name) {
    return 'سيُحذف الحساب $name وبيانات دخوله المحفوظة من هذا الكمبيوتر. يمكنك إضافته مرة أخرى لاحقًا.';
  }

  @override
  String get unlimitedQuota => 'رصيد غير محدود';

  @override
  String get signInTitle => 'تسجيل الدخول';

  @override
  String get signInIntro => 'سجّل الدخول باستخدام Firefox Account.';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get emailInvalid => 'أدخل البريد الإلكتروني للحساب';

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordEmpty => 'أدخل كلمة المرور';

  @override
  String get show => 'إظهار';

  @override
  String get hide => 'إخفاء';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get done => 'تم';

  @override
  String get close => 'إغلاق';

  @override
  String get noBrowserTitle => 'لا يوجد متصفح على هذا الجهاز';

  @override
  String get noBrowserText => 'افتح هذا العنوان على هاتفك أو حاسوبك:';

  @override
  String get cancel => 'إلغاء';

  @override
  String get tryAgain => 'إعادة المحاولة';

  @override
  String get signingIn => 'جارٍ تسجيل الدخول…';

  @override
  String get accountReady => 'الحساب جاهز';

  @override
  String get accountReadyHint => 'أُضيف في آخر قائمة الحسابات.';

  @override
  String get captchaLabel => 'الأحرف في الصورة';

  @override
  String get codeLabel => 'الرمز';

  @override
  String get captchaBroken => 'تعذّر عرض صورة CAPTCHA.';

  @override
  String stepEmailCode(String email) {
    return 'أرسلت Mozilla رمزًا إلى $email. أدخله هنا.';
  }

  @override
  String get stepTotp => 'أدخل الرمز من تطبيق المصادقة.';

  @override
  String stepUnblockCode(String email) {
    return 'رصدت Mozilla تسجيل دخول غير معتاد، وأرسلت رمز إلغاء الحظر إلى $email. أدخله هنا.';
  }

  @override
  String get stepCaptcha => 'اكتب الأحرف الظاهرة في الصورة.';

  @override
  String stepEmailLink(String email) {
    return 'افتح رابط التأكيد الذي أرسلته Mozilla إلى $email. ستستمر العملية تلقائيًا.';
  }

  @override
  String get signInFailed => 'لم تتم إضافة الحساب.';

  @override
  String get signInCancelled => 'أُلغي تسجيل الدخول.';

  @override
  String get signInNoAccount =>
      'لا يوجد Firefox Account بهذا البريد الإلكتروني.';

  @override
  String get signInNoAccountHint =>
      'تحقق من البريد الإلكتروني، أو أنشئ به Firefox Account مجانيًا على موقع Mozilla، وأكّده من بريدك، ثم أضفه هنا.';

  @override
  String get createAccountButton => 'إنشاء Firefox Account';

  @override
  String get signInWrongPassword => 'كلمة المرور غير صحيحة.';

  @override
  String get signInNoPassword =>
      'هذا الحساب بلا كلمة مرور: أُنشئ عبر تسجيل الدخول بـ Google أو Apple. عيّن كلمة مرور، ثم سجّل الدخول بها هنا.';

  @override
  String get setPasswordButton => 'تعيين كلمة مرور';

  @override
  String get signInTooManyAttempts =>
      'محاولات كثيرة جدًا. انتظر قليلًا ثم أعد المحاولة.';

  @override
  String get signInUnblockRejected =>
      'لم يُقبل رمز إلغاء الحظر. استخدم الرمز من أحدث رسالة من Mozilla.';

  @override
  String get signInWrongCode =>
      'الرمز خاطئ أو منتهي الصلاحية. استخدم الرمز من أحدث رسالة من Mozilla؛ يتوقف الرمز القديم عن العمل عند إرسال رمز جديد.';

  @override
  String get signInWrongTotp =>
      'الرمز خاطئ. أدخل الرمز الذي يعرضه تطبيق المصادقة الآن.';

  @override
  String get signInTooManyCodes =>
      'رموز خاطئة كثيرة جدًا. ابدأ تسجيل الدخول من جديد.';

  @override
  String get signInTimedOut =>
      'استغرق تسجيل الدخول وقتًا طويلًا. ابدأه من جديد.';

  @override
  String get signInNetwork =>
      'تعذّر الوصول إلى Mozilla. تحقق من الإنترنت وأعد المحاولة.';

  @override
  String get coreConnecting => 'جارٍ الاتصال بالنواة…';

  @override
  String get coreLost => 'انقطع الاتصال بالنواة. جارٍ إعادة المحاولة…';

  @override
  String get cantReachCore => 'تعذّر الوصول إلى النواة';

  @override
  String get startingCore => 'جارٍ تشغيل النواة…';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String errNoCore(String path) {
    return 'لم يُعثر على برنامج النواة بجوار التطبيق ($path).';
  }

  @override
  String errCoreExited(String detail) {
    return 'توقفت النواة: $detail';
  }

  @override
  String get errNotAnswering => 'النواة لا تستجيب.';

  @override
  String get errRefused =>
      'رفضت النواة الاتصال بالتطبيق؛ ربما تعود لنسخة أخرى منه.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get sectionGeneral => 'عام';

  @override
  String get language => 'اللغة';

  @override
  String get languageSystem => 'لغة النظام';

  @override
  String get theme => 'المظهر';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get closeBehavior => 'عند إغلاق النافذة';

  @override
  String get closeAsk => 'السؤال في كل مرة';

  @override
  String get closeTray => 'الإخفاء بجوار الساعة';

  @override
  String get closeQuit => 'إنهاء التطبيق';

  @override
  String get sectionConnection => 'الاتصال';

  @override
  String get localProxy => 'البروكسي المحلي';

  @override
  String get systemProxy => 'بروكسي النظام';

  @override
  String get sectionRouting => 'التوجيه';

  @override
  String get routingDirect => 'اتصال مباشر للمواقع المحلية';

  @override
  String get routingDirectHint =>
      'مواقع البلد المختار وعناوين IP الخاصة به تتصل مباشرةً دون VPN، فتُفتح أسرع وتوفّر من رصيدك.';

  @override
  String get region => 'البلد';

  @override
  String get regionIr => 'إيران';

  @override
  String get regionCn => 'الصين';

  @override
  String get regionRu => 'روسيا';

  @override
  String get regionAf => 'أفغانستان';

  @override
  String get regionTr => 'تركيا';

  @override
  String get regionId => 'إندونيسيا';

  @override
  String get regionBr => 'البرازيل';

  @override
  String get regionNone => 'لا شيء';

  @override
  String get saved => 'تم الحفظ';

  @override
  String get dataFolder => 'مجلد البيانات';

  @override
  String get openFolder => 'فتح المجلد';

  @override
  String get unofficialNote => 'عميل غير رسمي. لا صلة له بـ Mozilla.';

  @override
  String get closeTitle => 'إغلاق النافذة؟';

  @override
  String get closeBody =>
      'عند الإخفاء بجوار الساعة يبقى VPN متصلًا، أما الإنهاء فيقطعه.';

  @override
  String get rememberChoice => 'تذكّر اختياري';

  @override
  String get minimizeToTray => 'إخفاء بجوار الساعة';

  @override
  String get quit => 'إنهاء';

  @override
  String get trayOpen => 'فتح';

  @override
  String get trayQuit => 'إنهاء';

  @override
  String get trayProxyOnly => 'خدمة البروكسي فقط';

  @override
  String get traySetSystemProxy => 'تعيين بروكسي النظام';

  @override
  String errPortInUse(String port) {
    return 'المنفذ $port يستخدمه برنامج آخر، لذا لا يستطيع التطبيق الوصول إلى نواته.';
  }

  @override
  String proxyPortInUse(String port) {
    return 'تعذّر تشغيل البروكسي لأن برنامجًا آخر يستخدم المنفذ $port.';
  }

  @override
  String get changePort => 'تغيير المنفذ';

  @override
  String get portDialogTitle => 'اختر منفذًا';

  @override
  String portDialogBody(String port) {
    return 'المنفذ $port مشغول. نقترح أدناه منفذًا متاحًا؛ ويمكنك كتابة منفذ آخر.';
  }

  @override
  String get portChangeBody =>
      'تتصل التطبيقات بهذا المنفذ. اختر منفذًا بين 1024 و65535.';

  @override
  String get portLabel => 'المنفذ';

  @override
  String get portInvalid => 'أدخل منفذًا من 1024 إلى 65535';

  @override
  String get portBusy => 'هذا المنفذ مستخدم أيضًا';

  @override
  String get portInUse => 'برنامج آخر يستخدم هذا المنفذ';

  @override
  String get save => 'حفظ';

  @override
  String get proxyPort => 'منفذ البروكسي';

  @override
  String get appPort => 'منفذ التطبيق';

  @override
  String get welcomeTitle => 'مرحبًا';

  @override
  String get welcomeBody =>
      'اختر لغتك وبلدك. تُفتح مواقع بلدك مباشرةً دون VPN، فتكون أسرع وتوفّر من رصيدك.';

  @override
  String get start => 'ابدأ';

  @override
  String routingSuggestTitle(String country) {
    return 'فتح مواقع $country مباشرةً؟';
  }

  @override
  String routingSuggestBody(String country) {
    return 'ستُفتح مواقع وعناوين IP الخاصة بـ $country مباشرةً دون VPN. يمكنك تغيير ذلك في التوجيه.';
  }

  @override
  String get yes => 'نعم';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get navServers => 'الخوادم';

  @override
  String get navLogs => 'السجلات';

  @override
  String get realDelay => 'التأخير الفعلي';

  @override
  String get statElapsed => 'المدة';

  @override
  String get statDown => 'تنزيل';

  @override
  String get statUp => 'إرسال';

  @override
  String noticePort(String port) {
    return 'بروكسي Mozilla لا يتصل بالمنفذ $port. لا تمر عبر VPN إلا المنافذ 80 و443 و8080 و8443.';
  }

  @override
  String get noticeCommand => 'هذا النوع من الاتصال غير مدعوم في VPN.';

  @override
  String noticeTimes(int count, String time) {
    return '$count مرة، آخرها $time';
  }

  @override
  String get dismiss => 'تجاهل';

  @override
  String get modeRecommended => 'مُوصى به';

  @override
  String get modeFastest => 'الأسرع';

  @override
  String get modeRecommendedHint => 'تختار Mozilla الموقع نيابةً عنك.';

  @override
  String get modeFastestHint => 'الموقع الأقل تأخيرًا عند كل اتصال.';

  @override
  String get testDelay => 'اختبار التأخير الفعلي';

  @override
  String get testingDelay => 'جارٍ القياس…';

  @override
  String get search => 'بحث';

  @override
  String get noAnswer => 'لا استجابة';

  @override
  String testedAgo(String ago) {
    return 'اختُبر $ago';
  }

  @override
  String delaySummary(int answered, int total) {
    return 'استجاب $answered من $total';
  }

  @override
  String get noServers =>
      'لا توجد خوادم بعد. ستظهر بمجرد وصول النواة إلى Mozilla.';

  @override
  String get levelAll => 'الكل';

  @override
  String get filter => 'تصفية';

  @override
  String get follow => 'تمرير تلقائي';

  @override
  String get clear => 'مسح';

  @override
  String get copyAll => 'نسخ';

  @override
  String get logsCopied => 'تم نسخ السجلات';

  @override
  String get noLogs => 'السجل فارغ حتى الآن.';

  @override
  String get logsCoreOff =>
      'النواة لا تجيب — سجلّها حيّ فقط ما دام النفق يعمل. تُعرض آخر أسطر هذه الجلسة.';

  @override
  String get logsShare => 'مشاركة';

  @override
  String get sectionAccounts => 'تبديل الحساب تلقائيًا';

  @override
  String get switchThreshold => 'تبديل الحساب عند';

  @override
  String get switchThresholdHint =>
      'ينتقل التطبيق إلى الحساب التالي عند استهلاك هذه النسبة من الرصيد.';

  @override
  String get signInMethod => 'طريقة تسجيل الدخول';

  @override
  String get signInMethodBrowser => 'تسجيل الدخول عبر المتصفح';

  @override
  String get signInMethodApi => 'تسجيل الدخول المباشر';

  @override
  String get browserSignInBroken => 'تعذّر فتح صفحة تسجيل الدخول.';

  @override
  String get browserSignInBlocked =>
      'لم تُكمل Mozilla الخطوة الأخيرة لإضافة الحساب (خطأ HTTP 406).';

  @override
  String get browserSignInFallback => 'تسجيل الدخول بالبريد وكلمة المرور';

  @override
  String get backupExport => 'حفظ نسخة احتياطية';

  @override
  String get backupImport => 'استيراد نسخة احتياطية';

  @override
  String backupSaved(String name) {
    return 'تم الحفظ: $name';
  }

  @override
  String get backupImportTitle => 'إضافة هذه الحسابات؟';

  @override
  String get backupAccountExists => 'مضاف من قبل؛ سيؤخذ تسجيل دخوله من الملف';

  @override
  String get backupImportAction => 'إضافة';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إضافة $count حسابات',
      one: 'تمت إضافة حساب واحد',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'خوادم DNS';

  @override
  String get dnsSystem => 'النظام';

  @override
  String get dnsAuto => 'تلقائي (Cloudflare وGoogle وQuad9)';

  @override
  String get dnsCustom => 'مخصص';

  @override
  String get dnsCustomHint =>
      'واحد في كل سطر: https://…/dns-query أو tls://… أو عنوان IP.';

  @override
  String get dnsFallback => 'الرجوع إلى DNS النظام';

  @override
  String get testDns => 'اختبار DNS';

  @override
  String get transport => 'البروتوكول';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'إصدار IP';

  @override
  String get ipVersionAuto => 'تلقائي (IPv4 أولًا ثم IPv6)';

  @override
  String get ipVersionDual => 'كلاهما معًا (Dual-Stack)';

  @override
  String get ipVersionV6First => 'IPv6 أولًا ثم IPv4';

  @override
  String get ipVersionV4 => 'IPv4 فقط';

  @override
  String get ipVersionV6 => 'IPv6 فقط';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint => 'حجم حزم واجهة VPN، من 1280 إلى 9000. فارغ: تلقائي.';

  @override
  String get tunMtuInvalid => 'رقم من 1280 إلى 9000، أو فارغ';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'مباشر';

  @override
  String get directRulesHint =>
      'تُفتح المواقع والعناوين في هذه القائمة دون VPN، مباشرةً عبر اتصالك بالإنترنت. قواعد البلد الذي اخترته موجودة هنا مسبقًا: يمكنك إضافة أسطر أو تعديلها أو حذفها. اختيار بلد آخر يستبدلها بقواعده.';

  @override
  String get restoreRegionRules => 'استعادة قواعد البلد';

  @override
  String get blockRules => 'حظر';

  @override
  String get blockRulesHint =>
      'لا تُفتح المواقع والعناوين في هذه القائمة إطلاقًا، لا مباشرةً ولا عبر VPN: للإعلانات أو للمواقع التي لا تريد الوصول إليها أبدًا.';

  @override
  String get rulesTitle => 'القواعد';

  @override
  String get ruleSyntaxTitle => 'طريقة كتابة القواعد';

  @override
  String get resolveDomains => 'تطبيق قواعد IP على النطاقات';

  @override
  String get routingLists => 'ملفات geo';

  @override
  String get listSource => 'مصدر القوائم';

  @override
  String get listSourceCustom => 'مضبوط يدويًا';

  @override
  String listsUpdatedAgo(String ago) {
    return 'آخر تحديث: $ago';
  }

  @override
  String get updateLists => 'تحديث ملفات geo';

  @override
  String get listsUpdated => 'تم تحديث ملفات geo.';

  @override
  String get testDestination => 'فحص المسار';

  @override
  String get destinationHint => 'اسم نطاق أو عنوان IP أو رابط';

  @override
  String get check => 'فحص';

  @override
  String get routeDirect => 'يمر مباشرةً';

  @override
  String get routeProxy => 'يمر عبر VPN';

  @override
  String get routeBlock => 'محظور';

  @override
  String ruleMatched(String rule) {
    return 'القاعدة: $rule';
  }

  @override
  String get portRefusedNote => 'بروكسي Mozilla لا يتصل بهذا المنفذ.';

  @override
  String get sectionAdvanced => 'متقدم';

  @override
  String get tlsFragment => 'تجزئة TLS';

  @override
  String get tlsFragmentOff => 'معطّل';

  @override
  String get tlsFragmentFirstByte => 'البايت الأول';

  @override
  String get tlsFragmentSni => 'اسم الخادم (SNI)';

  @override
  String get tlsFragmentFirstByteHint =>
      'يفصل ترويسة TLS عند البايت الأول (0x16)';

  @override
  String get tlsFragmentSniHint => 'يقسّم اسم الخادم (SNI) على عدة حزم TCP';

  @override
  String get tlsFragmentRecord => 'سجل TLS';

  @override
  String get tlsFragmentRecordHint => 'يقسّم اسم الخادم (SNI) على سجلَّي TLS';

  @override
  String get tlsFragmentOffHint => 'اتصال TLS عادي';

  @override
  String get sectionBypass => 'إذا كانت Mozilla محجوبة';

  @override
  String get sharedRelay => 'الترحيل المشترك';

  @override
  String get sharedRelayHint =>
      'استخدم خوادم الترحيل المشتركة إذا حظرت موزيلا منطقتك. لخادم الترحيل الشخصي المفعّل الأولوية.';

  @override
  String get personalRelay => 'الترحيل الشخصي';

  @override
  String get apiRelay => 'خادم الترحيل';

  @override
  String get apiRelayUse => 'استخدام خادم الترحيل';

  @override
  String get apiRelayHint =>
      'Cloudflare Worker الخاص بك، أو relay.php على استضافتك.\nيُستخدم فقط عندما لا تجيب Mozilla مباشرة: يمر عبره تسجيل الدخول والحسابات وقائمة الخوادم، لا حركة VPN.';

  @override
  String get upstreamProxy => 'بروكسي المنبع';

  @override
  String get upstreamProxyOn => 'بروكسي المنبع قيد التشغيل';

  @override
  String get upstreamProxyAddress => 'عنوان البروكسي';

  @override
  String get upstreamProxyPort => 'المنفذ';

  @override
  String get upstreamProxyHint =>
      'يمر الاتصال بـ Mozilla عبر هذا البروكسي، للشبكات التي تحجب Mozilla أو تبطئها.\nإذا كان البروكسي يعمل على هذا الجهاز، فاستثنِه من VPN.';

  @override
  String get upstreamProxyInvalid => 'أدخل عنوان البروكسي، مثل 127.0.0.1.';

  @override
  String get upstreamProxyInvalidPort => 'أدخل منفذًا من 1 إلى 65535.';

  @override
  String get upstreamProxyOwn =>
      'هذا هو بروكسي هذا التطبيق نفسه. أدخل بروكسيًا آخر.';

  @override
  String get apiRelayInvalid => 'يجب أن يكون عنوان https://.';

  @override
  String get listenAddress => 'الوصول إلى البروكسي';

  @override
  String get listenLocal => '127.0.0.1 · هذا الجهاز فقط';

  @override
  String get listenAll => '0.0.0.0 · كل الشبكات (LAN)';

  @override
  String get proxyUsername => 'اسم مستخدم البروكسي';

  @override
  String get proxyPassword => 'كلمة مرور البروكسي';

  @override
  String get proxyLoginHint =>
      'يجب على التطبيقات إدخال هذه البيانات للاتصال بالبروكسي. اتركهما فارغين للاتصال دونها.';

  @override
  String get loginBothOrNone => 'املأ الحقلين معًا، أو اترك كليهما فارغين.';

  @override
  String get proxyLogin => 'مصادقة البروكسي';

  @override
  String get idleSleep => 'السكون بعد الخمول لمدة';

  @override
  String get sleepNever => 'أبدًا';

  @override
  String sleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get sleepHour => 'ساعة واحدة';

  @override
  String get showPublicIp => 'إظهار عنوان IP العام';

  @override
  String get hapticFeedback => 'اهتزاز عند تغيير الاتصال';

  @override
  String get keepScreenOn => 'إبقاء الشاشة مضاءة أثناء الاتصال';

  @override
  String get showTraffic => 'إظهار حركة المرور المباشرة في الصفحة الرئيسية';

  @override
  String get speedInNotification => 'عرض السرعة في الإشعار';

  @override
  String get liveTraffic => 'السرعة الآن';

  @override
  String get totalTraffic => 'إجمالي البيانات';

  @override
  String get verboseLogs => 'سجلات مفصّلة';

  @override
  String get webDashboard => 'لوحة التحكم عبر الويب';

  @override
  String get webDashboardOpen => 'فتح';

  @override
  String get webDashboardHint => 'إعدادات متقدمة وأدوات إضافية';

  @override
  String numberInvalid(int min, int max) {
    return 'أدخل رقمًا من $min إلى $max';
  }

  @override
  String get notifySwitchedTitle => 'تم تبديل الحساب';

  @override
  String notifySwitchedBody(String name) {
    return 'يُستخدم الآن $name.';
  }

  @override
  String get notifySignInTitle => 'يلزم تسجيل الدخول';

  @override
  String get notifySignInBody =>
      'أحد الحسابات يحتاج إلى تسجيل الدخول مجددًا من صفحة الحسابات.';

  @override
  String get navAbout => 'حول';

  @override
  String get appVersionLabel => 'إصدار التطبيق';

  @override
  String get coreVersionLabel => 'إصدار النواة';

  @override
  String get checkUpdates => 'التحقق من التحديثات';

  @override
  String get checkingUpdates => 'جارٍ التحقق…';

  @override
  String get upToDate => 'لديك أحدث إصدار.';

  @override
  String updateAvailable(String version) {
    return 'الإصدار $version متاح.';
  }

  @override
  String updateRequired(String version) {
    return 'يرجى التحديث إلى الإصدار $version. هذا التحديث ضروري.';
  }

  @override
  String get download => 'تنزيل';

  @override
  String updateCheckFailed(String error) {
    return 'تعذّر التحقق من التحديثات: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'تعذّر الوصول إلى GitHub. تحقّق من اتصالك بالإنترنت وحاول مرة أخرى.';

  @override
  String get updateNow => 'تحديث';

  @override
  String updateDownloading(String version) {
    return 'جارٍ تنزيل الإصدار $version…';
  }

  @override
  String updateReady(String version) {
    return 'الإصدار $version جاهز للتثبيت.';
  }

  @override
  String updateInstalling(String version) {
    return 'جارٍ تثبيت الإصدار $version. سيُغلق التطبيق ثم يُفتح من جديد.';
  }

  @override
  String updateFailed(String version) {
    return 'تعذّر التحديث إلى الإصدار $version.';
  }

  @override
  String updateDone(String version) {
    return 'تم التحديث إلى الإصدار $version.';
  }

  @override
  String updateRolledBack(String version) {
    return 'لم يكتمل التحديث إلى الإصدار $version، فعاد التطبيق إلى الإصدار السابق.';
  }

  @override
  String get repoNotSet => 'لم يُحدَّد مستودع GitHub بعد.';

  @override
  String get sourceCode => 'الشيفرة المصدرية';

  @override
  String get tapToConnect => 'انقر للاتصال';

  @override
  String get tapToDisconnect => 'انقر لقطع الاتصال';

  @override
  String get startOnBoot => 'التشغيل عند بدء النظام';

  @override
  String get connectOnStartup => 'الاتصال تلقائيًا عند بدء التشغيل';

  @override
  String get proxyServiceActive => 'خدمة البروكسي تعمل';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get groupApp => 'التطبيق';

  @override
  String get groupNetwork => 'الشبكة';

  @override
  String get stateOff => 'غير متصل';

  @override
  String get tapToConnectPhone => 'اضغط للاتصال';

  @override
  String get tapToDisconnectPhone => 'اضغط لقطع الاتصال';

  @override
  String get tapToConnectTv => 'اضغط OK للاتصال';

  @override
  String get tapToDisconnectTv => 'اضغط OK لقطع الاتصال';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => 'الموقع المُوصى به';

  @override
  String dataLeftOf(String limit) {
    return 'من $limit';
  }

  @override
  String get homeLocation => 'الموقع';

  @override
  String get connectedTo => 'متصل بـ';

  @override
  String get vpnNotAllowed => 'يحتاج VPN إلى إذنك. اضغط الزر مجددًا واسمح به.';

  @override
  String get dataUsedTitle => 'البيانات المستخدمة';

  @override
  String get bypassApps => 'بروكسي لكل تطبيق';

  @override
  String get connectRetrying => 'تعذّر الاتصال. تحقّق من الإنترنت.';

  @override
  String get failUnreachable =>
      'تعذّر الوصول إلى خوادم Mozilla. جرّب اتصال إنترنت آخر.';

  @override
  String get failUpstreamProxy =>
      'تعذّر الوصول إلى Mozilla عبر بروكسي المنبع. تأكد من أنه يعمل.';

  @override
  String get failInsideVpn => 'هذا الإنترنت يمر بالفعل عبر VPN. أوقفه.';

  @override
  String get failRefused =>
      'رفض خادم Mozilla الاتصال. حاول مجددًا بعد بضع دقائق.';

  @override
  String get failLocationRefused =>
      'هذه الدولة غير متاحة لحسابك. اختر دولة أخرى.';

  @override
  String get useRecommendedLocation => 'استخدام الموقع المُوصى به';

  @override
  String exitMismatch(String exit, String chosen) {
    return 'اخترت $chosen، لكن عنوان IP الخاص بك في $exit.';
  }

  @override
  String get failSignIn =>
      'انتهت صلاحية تسجيل دخول هذا الحساب. سجّل الدخول مجددًا من صفحة الحسابات.';

  @override
  String get failQuota => 'نفدت بيانات هذا الشهر. أضف حسابًا آخر.';

  @override
  String get failNotEntitled =>
      'لا تسمح Mozilla لهذا الحساب باستخدام VPN. أضف حسابًا آخر.';

  @override
  String get failRegion => 'لا تقدّم Mozilla خدمتها في بلدك.';

  @override
  String get failServer =>
      'خدمة Mozilla بها مشكلة مؤقتة. سيعيد التطبيق المحاولة تلقائيًا.';

  @override
  String get failNoAccount => 'لا يوجد حساب جاهز. افتح صفحة الحسابات.';

  @override
  String get failTestSite =>
      'تم الاتصال بالخادم، لكن المواقع لا تفتح. جرّب دولة أخرى.';

  @override
  String get failOther => 'تعذّر الاتصال. حاول مجددًا.';

  @override
  String get failNoInternet =>
      'لا يوجد اتصال بالإنترنت. تحقّق من Wi-Fi أو بيانات الجوال.';

  @override
  String get waitingForNetwork => 'في انتظار الاتصال بالإنترنت…';

  @override
  String proxyStartFailed(String port) {
    return 'تعذّر تشغيل البروكسي على المنفذ $port. اختر منفذًا آخر.';
  }

  @override
  String get connectionSettings => 'إعدادات الاتصال';

  @override
  String get appModeExclude => 'استثناء التطبيقات المحددة';

  @override
  String get appModeInclude => 'تمرير التطبيقات المحددة فقط';

  @override
  String get appModeExcludeHint =>
      'تتصل التطبيقات المحددة مباشرةً، لا عبر VPN: مثل تطبيقات البنوك التي ترفض العناوين الأجنبية.';

  @override
  String get appModeIncludeHint =>
      'تمر التطبيقات المحددة فقط عبر VPN؛ وتتصل البقية مباشرةً.';

  @override
  String fromRegionList(String region) {
    return 'مقترح: من قائمة $region';
  }

  @override
  String get modeProxy => 'بروكسي';

  @override
  String get connectionMode => 'وضع الاتصال';

  @override
  String get modeProxyHint =>
      'تمر عبره فقط التطبيقات المضبوطة على استخدام البروكسي.';

  @override
  String get modeSystemProxyHint => 'يمر Windows ومعظم التطبيقات عبر البروكسي.';

  @override
  String get modeSystemProxyHintOther =>
      'تمر المتصفحات ومعظم التطبيقات عبر البروكسي.';

  @override
  String get suggestedApps => 'التطبيقات المقترحة';

  @override
  String get showSystemApps => 'عرض تطبيقات النظام';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديد $count تطبيق مقترح',
      many: 'تم تحديد $count تطبيقًا مقترحًا',
      few: 'تم تحديد $count تطبيقات مقترحة',
      two: 'تم تحديد تطبيقين مقترحين',
      one: 'تم تحديد تطبيق مقترح واحد',
      zero: 'التطبيقات المقترحة محددة بالفعل',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'تلقائي';

  @override
  String get locationsSection => 'المواقع';

  @override
  String get dnsSummaryOk => 'DNS المشفّر يعمل';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعذّر حل $count اسم',
      many: 'تعذّر حل $count اسمًا',
      few: 'تعذّر حل $count أسماء',
      two: 'تعذّر حل اسمين',
      one: 'تعذّر حل اسم واحد',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return 'عبر $server';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أعاد DNS شبكتك عنوان حجب لـ $count اسم، ولا يستخدمه هذا التطبيق.',
      many:
          'أعاد DNS شبكتك عنوان حجب لـ $count اسمًا، ولا يستخدمه هذا التطبيق.',
      few: 'أعاد DNS شبكتك عنوان حجب لـ $count أسماء، ولا يستخدمه هذا التطبيق.',
      two: 'أعاد DNS شبكتك عنوان حجب لاسمين، ولا يستخدمه هذا التطبيق.',
      one: 'أعاد DNS شبكتك عنوان حجب لاسم واحد، ولا يستخدمه هذا التطبيق.',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'الإجابة:';

  @override
  String get dnsNetworkAnswer => 'DNS الشبكة:';

  @override
  String get dnsFiltered => 'محجوب';

  @override
  String get rulesSyntaxTitle => 'قاعدة واحدة في كل سطر';

  @override
  String get ruleDomain => 'الموقع ونطاقاته الفرعية';

  @override
  String get ruleFull => 'هذا الاسم بالضبط';

  @override
  String get ruleKeyword => 'الأسماء التي تحتوي على الكلمة';

  @override
  String get ruleGeosite => 'مواقع فئة من ملفات geo';

  @override
  String get ruleGeoip => 'عناوين IP لبلد من ملفات geo';

  @override
  String get ruleIp => 'عنوان IP أو نطاق شبكة';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'البروكسي فقط';

  @override
  String get noNetwork =>
      'لا يوجد اتصال بالإنترنت. شغّل Wi-Fi أو بيانات الجوال.';

  @override
  String get blockAds => 'حظر الإعلانات';

  @override
  String systemProxyTakenBy(String address) {
    return 'غيّر برنامج آخر بروكسي النظام إلى $address، لذا لا تمر حركة المرور عبر VPN.';
  }

  @override
  String get systemProxyTakenOff =>
      'أوقف برنامج آخر بروكسي النظام، لذا لا تمر حركة المرور عبر VPN.';

  @override
  String get setSystemProxyAgain => 'اضبطه مرة أخرى';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return 'تمر كل حركة بيانات $os عبر VPN.';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting => 'بانتظار الإذن لتثبيت خدمة TUN…';

  @override
  String get tunInstallCancelled =>
      'يحتاج وضع TUN إلى إذن المسؤول مرة واحدة. لم يُمنح الإذن، فلم يتغير الوضع.';

  @override
  String tunInstallFailed(String error) {
    return 'تعذّر تثبيت خدمة TUN: $error';
  }

  @override
  String get tunStarting => 'جارٍ تشغيل وضع TUN…';

  @override
  String get tunFailed => 'تعذّر تشغيل وضع TUN. جارٍ المحاولة مرة أخرى…';

  @override
  String get tunLost => 'توقف وضع TUN فجأة. جارٍ المحاولة مرة أخرى…';

  @override
  String get tunNotRunning => 'خدمة TUN لا تعمل. جارٍ المحاولة مرة أخرى…';

  @override
  String get tunMissing => 'خدمة TUN غير مثبّتة.';

  @override
  String get tunOutdated =>
      'خدمة TUN أقدم من هذا التطبيق. ثبّتها مرة أخرى لاستخدام وضع TUN.';

  @override
  String get tunAppOutdated =>
      'خدمة TUN أحدث من هذا التطبيق. حدّث التطبيق لاستخدام وضع TUN.';

  @override
  String get tunBusy => 'نسخة أخرى من Homa VPN تستخدم وضع TUN.';

  @override
  String get tunNoDriver =>
      'برنامج تشغيل TUN في النظام غير متوفر. أعد تشغيل الكمبيوتر وحاول مرة أخرى.';

  @override
  String get tunInstall => 'تثبيت';

  @override
  String get tunInstallAgain => 'إعادة التثبيت';

  @override
  String get trayTunMode => 'وضع TUN (جميع التطبيقات)';

  @override
  String get removeTunService => 'إزالة خدمة TUN';

  @override
  String get removeTunServiceHint =>
      'يزيل خدمة النظام التي يستخدمها وضع TUN. اختيار TUN مرة أخرى يثبّتها من جديد.';

  @override
  String get tunServiceRemoved => 'أُزيلت خدمة TUN.';

  @override
  String get tunInstallPrompt => 'يريد Homa VPN تثبيت الخدمة لوضع TUN.';

  @override
  String get tunRemovePrompt => 'يريد Homa VPN إزالة خدمة وضع TUN.';

  @override
  String tunRemoveFailed(String error) {
    return 'تعذّرت إزالة خدمة TUN: $error';
  }

  @override
  String get sectionTun => 'إعدادات TUN';

  @override
  String get tunPrograms => 'برامج تتجاوز VPN';

  @override
  String get tunProgramsHint =>
      'تتصل مباشرةً، لا عبر Mozilla. فقط للبرامج التي تعمل دون VPN.';

  @override
  String get tunProgramsEmpty => 'لا توجد برامج بعد.';

  @override
  String get addProgram => 'إضافة برنامج';

  @override
  String get programFiles => 'البرامج';

  @override
  String get tunProgramAll => 'كل الحركة';

  @override
  String get tunProgramAllHint => 'يتصل البرنامج كله مباشرةً.';

  @override
  String get tunProgramUdp => 'حركة UDP فقط';

  @override
  String get tunProgramUdpHint =>
      'يتصل UDP الخاص به فقط مباشرةً؛ والباقي عبر VPN.';

  @override
  String get udpNoticeSetting => 'تنبيه عند حظر UDP';

  @override
  String udpNoticeBody(String program) {
    return 'حركة UDP للبرنامج $program لا تمر عبر VPN.';
  }

  @override
  String get dontShowAgain => 'عدم الإظهار مجددًا';

  @override
  String get addRunningProgram => 'من البرامج قيد التشغيل';

  @override
  String get addProgramFile => 'اختيار ملف…';

  @override
  String get addProgramName => 'كتابة اسم…';

  @override
  String get programNameHint =>
      'اسم ملف البرنامج، مثل steam.exe؛ والعلامة * تعني أي نص (steam* هي كل برامج Steam).';

  @override
  String get runningProgramsEmpty => 'لا توجد برامج أخرى قيد التشغيل.';

  @override
  String get tabLog => 'السجل';

  @override
  String get tabConnections => 'الاتصالات';

  @override
  String get connectionsEmpty => 'لا توجد اتصالات بعد.';

  @override
  String connectionsOpen(int count) {
    return 'مفتوح: $count';
  }

  @override
  String get connTime => 'الوقت';

  @override
  String get connRoute => 'القاعدة';

  @override
  String get connDestination => 'الوجهة';

  @override
  String get connInbound => 'الوارد';

  @override
  String get connProtocol => 'البروتوكول';

  @override
  String get connColumns => 'الأعمدة';

  @override
  String get connTraffic => 'حركة البيانات';

  @override
  String get connDuration => 'المدة';

  @override
  String get connRouteVpn => 'بروكسي';

  @override
  String get connRouteDirect => 'مباشر';

  @override
  String get connRouteBlocked => 'محظور';

  @override
  String get connRoutePort => 'منفذ مرفوض';

  @override
  String get connRouteFailed => 'فشل';

  @override
  String get testRelay => 'اختبار سلامة المرحّل';

  @override
  String get relayTestTitle => 'اختبار سلامة المرحّل';

  @override
  String get relayTestHint =>
      'يتم فحص المرحّل فقط، دون إرسال طلب إلى Mozilla أو معلومات الحساب.';

  @override
  String get relayTestPassed => 'المرحّل جاهز';

  @override
  String get relayTestFailed => 'تعذّر تأكيد سلامة المرحّل';

  @override
  String get relayTestCopy => 'نسخ التقرير';

  @override
  String get relayTestInterrupted => 'انتهى الاختبار قبل استلام نتيجة كاملة.';

  @override
  String get searchLocations => 'البحث عن المواقع';

  @override
  String locationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موقع',
      many: '$count موقعًا',
      few: '$count مواقع',
      two: 'موقعان',
      one: 'موقع واحد',
    );
    return '$_temp0';
  }

  @override
  String get autoInstallApk => 'التحديث التلقائي';

  @override
  String get autoInstallApkHint =>
      'تُنزَّل النسخ الجديدة تلقائيًا؛ ويسألك المُثبِّت قبل التثبيت.';

  @override
  String get installNow => 'تثبيت';

  @override
  String get updateAllowInstall =>
      'لتثبيت التحديث، اسمح لهذا التطبيق بتثبيت التطبيقات.';

  @override
  String get allowInstall => 'السماح';

  @override
  String get noResults => 'لا موقع يطابق البحث.';

  @override
  String get accentColor => 'اللون المميز';

  @override
  String get accentMono => 'أحادي اللون (افتراضي)';

  @override
  String get accentCustom => 'لون مخصص';

  @override
  String get accentEmber => 'جمري';

  @override
  String get accentGold => 'ذهبي';

  @override
  String get accentEmerald => 'زمردي';

  @override
  String get accentSapphire => 'لازوردي';

  @override
  String get accentAmethyst => 'بنفسجي';

  @override
  String get accentRose => 'وردي';

  @override
  String get autoReconnect => 'إعادة الاتصال تلقائيًا';

  @override
  String get autoReconnectHint =>
      'يعيد الاتصال من تلقاء نفسه إذا انقطع من غير طلبك.';

  @override
  String get androidOnlyHint => 'على الهاتف فقط.';

  @override
  String get idleDisconnect => 'قطع الاتصال عند السكون';

  @override
  String get idleDisconnectHint => 'ينهي الجلسة إذا لم يمر أي بيان لفترة.';

  @override
  String get idleTimeout => 'مدة السكون';

  @override
  String get minutes5 => '5 دقائق';

  @override
  String get minutes10 => '10 دقائق';

  @override
  String get minutes15 => '15 دقيقة';

  @override
  String get minutes30 => '30 دقيقة';

  @override
  String get minutes60 => 'ساعة واحدة';

  @override
  String get dataLimit => 'حد بيانات الجلسة';

  @override
  String get dataLimitHint => 'ينهي الجلسة عندما يصل بيانها إلى الحد.';

  @override
  String get dataLimitAmount => 'الحد';

  @override
  String get dataLimitClose => 'قريب من حد البيانات';

  @override
  String dataLimitCloseHint(int percent) {
    return 'تم استخدام ${percent}% من حد البيانات — تنتهي الجلسة من نفسها عند بلوغ الحد';
  }

  @override
  String get pausedTitle => 'النفق متوقف مؤقتًا';

  @override
  String pausedResumeHint(String duration) {
    return 'يعيد الاتصال بعد ${duration}';
  }

  @override
  String get pauseHint => 'يُغلق الآن ويعيد الاتصال عند انتهاء الإيقاف المؤقت';

  @override
  String pauseMinutes(int minutes) {
    return '${minutes} دقيقة';
  }

  @override
  String get pauseTitle => 'إيقاف النفق مؤقتًا';

  @override
  String get resumeNow => 'اتصل الآن';

  @override
  String get mb256 => '256 ميجابايت';

  @override
  String get mb512 => '512 ميجابايت';

  @override
  String get mb1024 => '1 جيجابايت';

  @override
  String get mb2048 => '2 جيجابايت';

  @override
  String get mb5120 => '5 جيجابايت';

  @override
  String get mb10240 => '10 جيجابايت';

  @override
  String autoStoppedIdle(int minutes) {
    return 'لم يمر أي بيان لمدة $minutes دقيقة، فُصل الاتصال.';
  }

  @override
  String autoStoppedData(int mb) {
    return 'بلغت بيانات الجلسة حد $mb ميجابايت، فُصل الاتصال.';
  }

  @override
  String get protection => 'الحماية';

  @override
  String get killSwitch => 'مفتاح الإيقاف';

  @override
  String get killSwitchHint =>
      'إذا توقف VPN يُحجز الترافيك — دون أي تسريب — حتى يعود الاتصال.';

  @override
  String get alwaysOnVpn => 'VPN دائم التشغيل';

  @override
  String get alwaysOnVpnHint => 'حماية أندرويد نفسه: لا اتصال بدون VPN.';

  @override
  String get floatingIsland => 'الجزيرة العائمة';

  @override
  String get floatingIslandHint =>
      'يعرض حالة الاتصال فوق التطبيقات الأخرى أثناء غيابك عن التطبيق.';

  @override
  String whatsNewTitle(String version) {
    return 'ما الجديد في الإصدار $version';
  }

  @override
  String get whatsNewContinue => 'حسناً';

  @override
  String get whatsNewMenu => 'تغييرات الإصدار';

  @override
  String get whatsNewView => 'عرض مرة أخرى';

  @override
  String get updateServers => 'تحديث الخوادم';

  @override
  String get updatingServers => 'جارٍ التحديث…';

  @override
  String serversUpdated(int count) {
    return '$count موقعاً من القائمة الرسمية لموزيلا';
  }

  @override
  String get serversUpdateFailed =>
      'تعذر تحديث قائمة الخوادم؛ أُبقيت القائمة السابقة.';

  @override
  String get smartPickTitle => 'الأسرع الآن';

  @override
  String get smartPickUse => 'استخدام';

  @override
  String get connectAtBoot => 'الاتصال بعد تشغيل الهاتف';

  @override
  String get connectAtBootHint =>
      'يتصل تلقائياً عند الإقلاع إذا كان إذن VPN ممنوحاً مسبقاً.';

  @override
  String get gamingProfile => 'وضع الألعاب';

  @override
  String get gamingProfileHint =>
      'يعرض البينغ والجودة الفعلية للاتصال مباشرة؛ ويعمل مع أسرع خادم مقاساً.';

  @override
  String get diagnosticsRun => 'تشغيل التشخيص';

  @override
  String get diagnosticsHint => 'الاتصال و DNS والنفق بنقرة واحدة';

  @override
  String get diagnosticsTunnel => 'النفق';

  @override
  String get diagnosticsTunnelUp => 'قائم وينقل البيانات';

  @override
  String get diagnosticsTunnelDown => 'متوقف';

  @override
  String get diagnosticsExit => 'بلد الخروج';

  @override
  String get diagnosticsMismatch => 'بلد الخروج يختلف عن اختيارك';

  @override
  String get diagnosticsConnection => 'اختبار الاتصال';

  @override
  String get diagnosticsPassed => 'نجح';

  @override
  String get diagnosticsFailed => 'فشل';

  @override
  String get diagnosticsDnsFiltered => 'رد محجوب أو مُرشَّح';

  @override
  String get diagnosticsDnsOk => 'أجاب';

  @override
  String get diagnosticsPrivacy =>
      'لا يُخزَّن شيء من هذا؛ تبقى النتيجة في هذه النافذة وفي سجل النواة نفسه.';

  @override
  String get diagnosticsAgain => 'تشغيل مرة أخرى';

  @override
  String get whatsNewAdded => 'جديد';

  @override
  String get whatsNewImproved => 'تحسينات';

  @override
  String get whatsNewFixed => 'إصلاحات';

  @override
  String get wnWheelImproved =>
      'أعيد رسم دولاب الدول: يقف العلم المختار أكبر داخل إطار زجاجي بتوهج رقيق وهالة ضوء ناعمة خلفه، وتظهر الأعلام الأخرى أصغر بعمق، ويأتي الاسم تحته بانزلاق ناعم.';

  @override
  String get wnLiveImproved =>
      'أثناء الاتصال، يطلب الإشعار من أندرويد 16 ترقيته كـ Live Update كما تفعل التنفيذية المرجعية؛ وتستمر المدة بالعد والسرعات بالعمل.';

  @override
  String get wnL10nFixed =>
      'تتحدث هذه الصفحة الآن لغة التطبيق — كل لغاته الخمس عشرة، وليس الإنجليزية فقط.';

  @override
  String get wnMarkFixed =>
      'شعار موزيلا يستقر نظيفاً على بلاطته، بزوايا دائرية مثل الأعلام.';

  @override
  String get designTitle => 'تصميم الصفحة الرئيسية';

  @override
  String get designHint => 'كيف تُرتَّب الصفحة الرئيسية';

  @override
  String get designWheel => 'العجلة';

  @override
  String get designWheelDesc => 'الأعلام في عجلتها الزجاجية والمفتاح تحتها';

  @override
  String get designBento => 'بنتو';

  @override
  String get designBentoDesc =>
      'تصميم علبة البنتو: الأعلام على لوح ربعاتها، رباعة الاتصال، والأرقام والموقع ربعات في علبة واحدة دافئة';

  @override
  String get designPixel => 'Material You';

  @override
  String get designPixelDesc =>
      'Material You: الأسطح اللونية، البطاقات الممتلئة الكبيرة، شريط المؤشر الكبسولي والعناوين الكبيرة — صوت أندرويد';

  @override
  String get notifFlag => 'علم الدولة في الإشعار';

  @override
  String get notifFlagHint => 'علم الدولة نفسها بجوار اسمها في الإشعار';

  @override
  String get wnDesignAdded =>
      'إعداد لتصميم الصفحة الرئيسية: العجلة أو الربعات أو البطاقة المضغوطة';

  @override
  String get wnMapAdded =>
      'خريطة عالم متجهة حقيقية خلف الصفحة الرئيسية، والدولة المختارة مضاءة';

  @override
  String get wnWheelAdded =>
      'أُعيد رسم عجلة الأعلام: زجاج أعمق وحركة أنعم وعمق أوضح';

  @override
  String get wnFlagNotifAdded =>
      'يمكن للإشعار أن يعرض علم SVG للدولة، ويمكن إيقافه';

  @override
  String get wnColorRemoved =>
      'أُزيلت صفحة اللون المخصص؛ قائمة لون التمييز تحتفظ برمز HEX';

  @override
  String get whatsNewRemoved => 'أُزيل';

  @override
  String get wnCrashFixed =>
      'لم يعد التطبيق يتوقف من تلقاء نفسه على هواتف أندرويد 16: كان الإشعار يطلب من النظام شيئًا لا يملكه الهاتف بعد.';

  @override
  String get wnFlagArtFixed =>
      'لم يعد التطبيق يطرح نفسه عند فتحه: كانت صورة علم الإشعار تعيد قيمة لا يقبلها مُرسِل الرسائل في النظام.';

  @override
  String get statSession => 'الجلسة';

  @override
  String get copiedToClipboard => 'تم النسخ إلى الحافظة';

  @override
  String get wnTotalsAdded =>
      'تعرض الصفحة الرئيسية مجموع ما نقلته الجلسة، وتنسخ اللمسة الواحدة عنوان IP العمومي.';

  @override
  String get wnPolishImproved =>
      'عجلة الأعلام وصفحة الخوادم أكثر ترتيبًا؛ النصوص مضغوطة، وينقل نفق أندرويد البيانات بسرعة أعلى.';

  @override
  String get valueSmart => 'ذكي';

  @override
  String get wnSmartAdded =>
      'اتصال ذكي: يُختار MTU والبروتوكول ونسخة IP وفق الشبكة، اعتمادًا على إجابات حقيقية وبحثًا عن السرعة.';

  @override
  String get wnToastAdded =>
      'تصل تأكيدات كإشعار ناعم بأسلوب iOS، مع علامة ترسم نفسها.';

  @override
  String get wnFlagsImproved =>
      'عجلة الأعلام تجلس نظيفة: لا يُقطع علم عند حافة الشاشة، وتظهر الأعلام كاملة، ويهبط الاختيار بنعومة.';

  @override
  String get wnMapImproved =>
      'تُرسم خريطة العالم أكبر وأوضح: بلا قارات مضغوطة، بسواحل ناعمة، وهالة مضيئة عند المرساة.';

  @override
  String get dnsManual => 'DNS يدوي';

  @override
  String get dnsManualHint =>
      'عنوان واحد في كل سطر: IP بسيط، أو https://‏ (DNS عبر HTTPS)، أو tls://host‏ (DNS عبر TLS). أول إجابة هي الرابحة.';

  @override
  String get dnsManualInvalid =>
      'أحد الأسطر ليس عنوانًا يمكن للنواة استخدامه: IP بسيط، أو https://…، أو tls://host.';

  @override
  String get killSwitchGuarded =>
      'تحت الحماية: لا شيء يغادر الهاتف ما دام النفق مقطوعًا.';

  @override
  String get accountsUsageTitle => 'هذا الشهر';

  @override
  String get accountsCountLabel => 'حساب';

  @override
  String get accountsUsageAverage => 'متوسط الحصص المستهلكة للحسابات';

  @override
  String get wnDesignsAdded =>
      'تصاميم التطبيق: يستطيع التطبيق كله الآن ارتداء النيومورفيزم الناعم أو زجاج الشفق — كل صفحة وكل بطاقة — من الإعدادات ← عام.';

  @override
  String get wnWheelFixed =>
      'نصف العلم في العجلة اختفى: الرف تحت العلم المختار بركة من الضوء لا علم ثانٍ، ولا يُقطع علم عند حافة الشاشة.';

  @override
  String get wnMapReal =>
      'أُعيد رسم خريطة العالم من الحدود الرسمية للدول — كل ساحل وجزيرة وجيب، بأمانة كاملة وبنسب حقيقية.';

  @override
  String get wnGlobeAdded =>
      'العالم صار كرة الآن: الكرة الفضية تدور نحو البلد المختار، دبّوس متوهّج وبطاقة عائمة تحدّدان موقعه، وطرق الاتصال تمتد نحو المحاور.';

  @override
  String get wnWheelGlowImproved =>
      'العلَم المختار أكبر داخل إطار زجاجي بهالة زرقاء، والأعلام المجاورة أصغر بوضوح، والمؤشرات أسفل العجلة تبين موقعك.';

  @override
  String get wnDesignsRemoved =>
      'تمت إزالة منتقي تصميم التطبيق: يعود التطبيق إلى مظهره الأحادي اللون — لون التمييز وسمة التطبيق لديك كما هما.';

  @override
  String get wnDnsAdded =>
      'DNS يدوي: عناوين IP بسيطة، وDNS عبر HTTPS، وDNS عبر TLS — يُعرض نوع كل سطر ويُتحقق منه أثناء الكتابة.';

  @override
  String get wnSmartImproved =>
      'الاتصال الذكي يُظهر الآن ما أجابت به الشبكة: الناقل الذي اختاره ونسخة IP التي أبقاها، مباشرةً.';

  @override
  String get wnProtectionImproved =>
      'مفتاح القطع يخبرك حين تقف حمايته، وصفحة التطبيقات تعرض عدد التطبيقات التي اخترتها.';

  @override
  String get wnWelcomeImproved =>
      'صفحة الترحيب تُفتَح بدرع يتنفس فوق شفق ينساب، وصفحة الحسابات تجمع الشهر في نظرة.';

  @override
  String bypassAppsCount(String n) {
    return 'المختارة: $n';
  }

  @override
  String get sectionAppearance => 'المظهر';

  @override
  String get mapStyle => 'نمط الخريطة';

  @override
  String get mapStyleHint =>
      'كرة الصفحة الرئيسية تُلوَّن بالطريقة التي تختارها. ويبقى ضوء الاتصال كما هو.';

  @override
  String get mapSilver => 'فضي';

  @override
  String get mapMidnight => 'منتصف الليل';

  @override
  String get mapOcean => 'المحيط';

  @override
  String get mapMono => 'أحادي';

  @override
  String get mapAurora => 'الشفق';

  @override
  String get batterySaver => 'موفر البطارية';

  @override
  String get batterySaverHint =>
      'يُسكِن حركة الخريطة أثناء الاتصال — نفَس الكرة وبريق العجلة. الاتصال نفسه يبقى كما هو تمامًا.';

  @override
  String get connectOnOpen => 'الاتصال عند فتح التطبيق';

  @override
  String get connectOnOpenHint => 'يشغّل VPN مع فتح التطبيق، بآخر موقع اخترته.';

  @override
  String get speedTitle => 'السرعة';

  @override
  String get parallelTunnels => 'الأنفاق المتوازية';

  @override
  String get parallelTunnelsHint =>
      'يفتح عدة أنفاق إلى Mozilla دفعة واحدة ويقسم الترافيك بينها، فلم يعد نفَق بطيء واحد يحدّ السرعة. الثمانية هي الأثقل على البطارية.';

  @override
  String get tunnels1 => 'واحد — الأثبت';

  @override
  String get tunnels2 => 'اثنان';

  @override
  String get tunnels4 => 'أربعة — أسرع على الشبكات البطيئة';

  @override
  String get tunnels8 => 'ثمانية — الأسرع';

  @override
  String get connectionCap => 'حد الاتصالات';

  @override
  String get connectionCapHint =>
      'كم عدد التطبيقات التي يجوز لها التحدث عبر VPN في آن واحد؛ الحد الأصغر يوفر البطارية والبيانات على هاتف مزدحم. بلا حد هو الإعداد الافتراضي.';

  @override
  String get capNone => 'بلا حد';

  @override
  String get verboseLogging => 'تشخيص مفصّل';

  @override
  String get verboseLoggingHint =>
      'يكتب كل خطوة في السجل — مفيد عند الإبلاغ عن مشكلة، وأثقل قليلًا على البطارية.';

  @override
  String get wn38MapStylesAdded =>
      'خمسة أنماط للخريطة: الفضي، ومنتصف الليل، والمحيط، والأحادي، والشفق — صفحة «المظهر» الجديدة في الإعدادات تختار بينها، ومعاينة لكل نمط.';

  @override
  String get wn38ZoomAdded =>
      'الخريطة تتكبَّر: اقرصها بإصبعين، أو انقر نقرًا مزدوجًا للدخول والخروج.';

  @override
  String get wn38OptionsAdded =>
      'خيارات عملية: الأنفاق المتوازية لسرعة أكبر، وحد الاتصالات، وموفر البطارية، والاتصال عند فتح التطبيق، والتشخيص المفصّل.';

  @override
  String get wn38SocialAdded =>
      'إنستغرام وتلغرام يسكان الآن أسفل هذه الصفحة أيضًا.';

  @override
  String get wn38FlightImproved =>
      'اختيار بلد هو رحلة صغيرة: تتراجع الكاميرا، وتدور الكرة، ويهبط الدبوس بنطة، وترسم الطرق نفسها نحو المراكز.';

  @override
  String get wn38EffectsImproved =>
      'الخريطة تُقرأ أغنى: نجوم خلف الكرة، وشبكة إحداثيات، وأضواء المراكز نفسها، وهالة حول الحافة، وظل اليابسة.';

  @override
  String get wn38SpeedImproved =>
      'خيار السرعة أصبح حقيقيًا: الأنفاق المتوازية تفتح عدة اتصالات دفعة واحدة، والنواة تقسم الترافيك بينها.';

  @override
  String get wn38NameFixed =>
      'اسم البلد المختار يظهر مرة واحدة — على بطاقة الخريطة العائمة؛ النسخة تحت الأعلام ذهبت.';

  @override
  String get mapKind => 'نوع الخريطة';

  @override
  String get mapKindHint =>
      'كيف يُعرض عالم الصفحة الرئيسية: الخريطة المسطحة كما كانت دائمًا (الافتراضية)، شكلها الحديث، أرض الليل، أرض التضاريس، الكرة المعدنية، أو أرض القمر الصناعي. الحدود في كل نوع هي الحدود الحقيقية الرسمية.';

  @override
  String get mapKindClassic => 'الكلاسيكية';

  @override
  String get mapKindGlobe => 'كرة ثلاثية الأبعاد';

  @override
  String get mapKindSatellite => 'القمر الصناعي';

  @override
  String get mapKindFlat => 'مسطحة ثنائية الأبعاد';

  @override
  String get mapKindHud => 'رادار';

  @override
  String get mapStyleGlobeHint =>
      'الألوان التي ترتديها الكرة ثلاثية الأبعاد. القمر الصناعي يحمل أرضه الخاصة، والخرائط المسطحة حبرها الخاص.';

  @override
  String get aboutVersions => 'الإصدار';

  @override
  String get aboutChannels => 'صفحات التواصل';

  @override
  String get checkUpdatesHint =>
      'البحث عن إصدار أحدث؛ الإصدار الذي يُوجد يُنزَّل ثم يسأل المثبِّت.';

  @override
  String get speedTestTitle => 'اختبار السرعة';

  @override
  String get speedTestRun => 'قِس';

  @override
  String get speedTestFailed => 'لم يكتمل القياس.';

  @override
  String get speedTestThrough => 'قيس عبر النفق.';

  @override
  String get speedTestDirect => 'قيس مباشرة (الوسيط مطفأ).';

  @override
  String get speedTestHint =>
      'تحميل ورفع عبر النفق يقولان ما يحمله فعلاً. منحنى الصفحة الرئيسية يفتح هذه الشاشة أيضاً.';

  @override
  String get speedGraphHint => 'الدقيقة الماضية من النفق · المس للقياس';

  @override
  String get favoritePinned => 'ثُبّت. المس طويلاً مجدداً للإزالة.';

  @override
  String get favoriteUnpinned => 'أُزيلت.';

  @override
  String get shareReport => 'مشاركة التقرير';

  @override
  String get shareReportCopied => 'وُضع التقرير على الحافظة.';

  @override
  String get batteryWizardTitle => 'الإبقاء على قيد الحياة مع البطارية';

  @override
  String get batteryWizardBody =>
      'تقتل شاومي وسامسونغ وهواوي وعليها تطبيقات النفق بعد قفل الشاشة. أخرج هذا التطبيق من تحسين البطارية ليبقى النفق عالياً.';

  @override
  String get batteryWizardSteps =>
      'في إعدادات الشركة الصانعة افتح التشغيل التلقائي وضع التطبيق على بلا قيود (شاومي) أو إزالته من تطبيقات النوم (سامسونغ) أو الإقلاع اليدوي (هواوي).';

  @override
  String get batteryWizardState => 'تحسين البطارية قادر على إيقاف النفق.';

  @override
  String get batteryWizardPermit => 'اسمح';

  @override
  String get batteryWizardOk => 'النفق محمي من البطارية.';

  @override
  String get batteryWizardOpen => 'إعدادات البطارية';

  @override
  String get usageTitle => 'استهلاك التطبيقات';

  @override
  String get usageRowHint => 'كم استهلك كل تطبيق';

  @override
  String get usageGrant => 'فتح إذن الاستخدام';

  @override
  String get usageGrantHint =>
      'أندرويد يحفظ استهلاك كل تطبيق خلف إذن الوصول إلى استخدام البيانات. الصفحة التي يفتحها الزر تعود للنظام؛ هذا التطبيق يقرأ الأرقام فقط.';

  @override
  String get usageRestrictedStepTitle => 'الخطوة ١ — اسمح بالإعداد المقيّد';

  @override
  String get usageRestrictedStepBody =>
      'يرفض أندرويد أذونات التطبيقات المثبَّتة من خارج المتجر حتى تسمح بها مرة واحدة. افتح صفحة معلومات هذا التطبيق، وانقر على قائمة النقاط الثلاث أعلى اليمين، ثم اختر «السماح بالإعداد المقيّد».';

  @override
  String get usageAccessStepTitle => 'الخطوة ٢ — شغِّل الوصول إلى الاستخدام';

  @override
  String get usageAccessStepBody =>
      'في القائمة التي تفتح، انقر على Homa VPN وشغّل مفتاحها. بمجرد عودتك تقرأ الصفحة الإذن بنفسها.';

  @override
  String get usageOpenAppInfo => 'افتح معلومات التطبيق';

  @override
  String get usageGrantReturn =>
      'حين يصبح الإذن مفعّلاً تفتح القائمة بنفسها — وتعيد الصفحة قراءة الإذن كل عودة.';

  @override
  String get usageEmpty => 'لا استهلاك مسجل في هذه الفترة.';

  @override
  String get usageToday => 'اليوم';

  @override
  String get usageWeek => 'آخر 7 أيام';

  @override
  String get usageMonth => 'آخر 30 يوماً';

  @override
  String get usageTotal => 'إجمالي البيانات';

  @override
  String usageAppsCount(int count) {
    return 'التطبيقات: $count';
  }

  @override
  String get playProtectTitle => 'حماية Google Play';

  @override
  String get playProtectBody =>
      'يُثبَّت التطبيق من خارج متجر Google، لذا قد يطلب Play Protect فحصه عند أول تثبيت. اضغط «فحص التطبيق» مرة واحدة — الفحص السليم يُحفَظ، وتُثبَّت التحديثات بعده دون هذا الطلب.';

  @override
  String get smartLocation => 'أسرع موقع';

  @override
  String get smartLocationHint =>
      'كل اتصال يقف على الخادم الذي يقيسه اختبار التأخير للنواة بأنه الأسرع.';

  @override
  String get quicPass => 'تمرير QUIC';

  @override
  String get quicPassHint =>
      'QUIC التطبيقات (UDP 443) يمر عبر النفق: المكالمات والألعاب تحافظ على سرعتها بدل العودة إلى TCP.';

  @override
  String get accountRename => 'تغيير اسم الحساب';

  @override
  String get accountRenameLabel => 'اسم الحساب';

  @override
  String get accountProfile => 'الصورة الشخصية';

  @override
  String get avatarReset => 'العودة إلى العلامة البسيطة';

  @override
  String get accountSecurity => 'كلمة سر التطبيق';

  @override
  String get appPasswordOn => 'التطبيق يُفتح خلف كلمة سر.';

  @override
  String get appPasswordOff => 'لا كلمة سر: من يفتح التطبيق يدخل.';

  @override
  String get appPasswordSet => 'تعيين كلمة سر';

  @override
  String get appPasswordChange => 'تغيير كلمة السر';

  @override
  String get appPasswordRemove => 'إزالة كلمة السر';

  @override
  String get appPasswordCurrent => 'كلمة السر الحالية';

  @override
  String get appPasswordNew => 'كلمة سر جديدة (٤ أحرف أو أكثر)';

  @override
  String get appPasswordConfirm => 'أعد كتابة كلمة السر الجديدة';

  @override
  String get appPasswordShort => '٤ أحرف على الأقل.';

  @override
  String get appPasswordMismatch => 'الكلمتان ليستا نفسهما.';

  @override
  String get appPasswordWrong => 'كلمة السر خاطئة';

  @override
  String get appPasswordSetDone =>
      'كلمة السر قائمة — التطبيق يطلبها من البداية القادمة.';

  @override
  String get appPasswordRemoved => 'كلمة السر ذهبت؛ التطبيق يُفتح بحرية.';

  @override
  String get appPasswordUnlock => 'التطبيق مقفل';

  @override
  String get appPasswordUnlockHint => 'أدخل كلمة سر التطبيق للمتابعة.';

  @override
  String get wn39MapKinds =>
      'الخريطة تعود بأنواعها: المسطحة كما كانت دائمًا (الافتراضية)، الكرة ثلاثية الأبعاد، أرض القمر الصناعي، ومسطحة ثنائية حديثة.';

  @override
  String get wn39EyeIp =>
      'بطاقة الموقع تحمل عينًا: المسها لترى عنوان خروج الترافيك وتنسخه.';

  @override
  String get wn39Profile =>
      'لكل حساب اسمه وصورته الشخصية، والتطبيق يمكن أن يُفتح خلف كلمة سر.';

  @override
  String get wn39Smart =>
      'الاتصال الذكي اكتمل: أسرع موقع بزمن استجابة حقيقي، وتمرير QUIC للمكالمات والألعاب.';

  @override
  String get wn39Flight =>
      'تغيير البلد يطير بنعومة أكبر — الكاميرا تسير على الدائرة الكبيرة — وعلامات عجلة الأعلام أقرب إلى الأعلام.';

  @override
  String get wn39ToastEverywhere =>
      'الإشعار الديناميكي في كل مكان الآن: كل «تم الحفظ» و«تم النسخ» و«فشل» يلبس نفس الكبسولة الزجاجية المتحركة.';

  @override
  String get wn39Updates =>
      'التحديثات تحفظ المساحة نظيفة: المثبِّت يستبدل الإصدار القديم ولا تُترك أي حزمة.';

  @override
  String get mapKindNight => 'الليل';

  @override
  String get mapKindTerrain => 'التضاريس';

  @override
  String get wn40MapKindsNew =>
      'شكلان جديدان للخريطة: أرض الليل وأرض التضاريس.';

  @override
  String get wn40Flight =>
      'الكرة ثلاثية الأبعاد تطير إلى البلد الجديد في دوران واحد سلس — بلا قفزة أبدًا.';

  @override
  String get wn40Mercator =>
      'الخرائط المسطحة تُرسم بإسقاط ميركاتور القياسي: نسب حقيقية وحدود قياسية دون أي ضغط.';

  @override
  String get wn40NameBack =>
      'اسم البلد المختار عاد تحت الأعلام على الخرائط المسطحة.';

  @override
  String get wn40Speed =>
      'النفق يفتح جلستين متوازيتين افتراضيًا الآن — خط أقوى وأكثر ثباتًا.';

  @override
  String get wn40LockFixed => 'قفل زر الاتصال لم يعد يختفي بين حالاته.';

  @override
  String get wn40IpRemoved => 'نافذة IP على بطاقة الموقع أُزيلت.';

  @override
  String get soundFeedback => 'المؤثرات الصوتية';

  @override
  String get soundFeedbackHint =>
      'أصوات ناعمة للمس، للمفاتيح، وتشغيل الاتصال وإيقافه';

  @override
  String get rateUnit => 'وحدة السرعة';

  @override
  String get lockInBackground => 'القفل بعد المغادرة';

  @override
  String get lockBgNever => 'أبدًا';

  @override
  String get lockBgNow => 'فورًا';

  @override
  String get lockBgMin5 => 'بعد ٥ دقائق';

  @override
  String get lockBgMin15 => 'بعد ١٥ دقيقة';

  @override
  String get mb25600 => '25 جيجابايت';

  @override
  String get mb51200 => '50 جيجابايت';

  @override
  String get mb102400 => '100 جيجابايت';

  @override
  String get wn41Sound =>
      'صوت الاتصال يرافق الاهتزاز: تُصدر الشبكة الخاصة نغمة قصيرة عند تشغيلها أو إيقافها (الإعدادات ← عام).';

  @override
  String get wn41RateUnit =>
      'تُقرأ السرعة بالوحدة التي تختارها: الكيلوبايت في الثانية المألوف أو الميجابت في الثانية.';

  @override
  String get wn41BackgroundLock =>
      'يمكن للتطبيق أن يقفل نفسه في غيابك: يُسأل كلمة السر فورًا، أو بعد ٥ أو ١٥ دقيقة.';

  @override
  String get wn41BiggerLimits =>
      'سقف بيانات الجلسة يصل إلى ٢٥ أو ٥٠ أو ١٠٠ جيجابايت.';

  @override
  String get wn41Motion =>
      'حركة جديدة: الكرة المتصلة تتنفس، علامة الصح ترسم نفسها، كلمة الحالة تنزلق بين قيمها، وكلمة السر الخطأ تهز الحقل.';

  @override
  String get wn41AboutFixed =>
      'صفحة حول تنتظم: الصفحتان جنبًا إلى جنب، كل شرح في سطره، دون أي ضغط.';

  @override
  String get wn41HapticFixed =>
      'إعداد الاهتزاز يستجيب ثانية: تشغيل وإيقاف كل اتصال يتبعه، لا زر التمرير فقط.';

  @override
  String get copyIp => 'نسخ عنوان IP';

  @override
  String get wn42Fonts =>
      'كل لغة تقرأ بخطوط التطبيق نفسه: نوتو سانس للغتين الصينيتين والبنغالية، وإنتر للاتينية والسيريلية — لم تعد أي لغة تعتمد على خطوط الهاتف.';

  @override
  String get wn42Sounds =>
      'أصوات التطبيق حقيقية الآن: لمسة ناعمة في كل قسم، نغمتان للمفاتيح، نغمة صاعدة ونازلة عند تشغيل الاتصال وإيقافه، ونبضة للقفل — ومفتاح الصوت يتحكم بها جميعًا.';

  @override
  String get wn42AboutFixed =>
      'صفحة حول تضع شعارها واسمها وملاحظتها في الوسط، وتُبقي معرفات التواصل سليمة على سطر واحد مهما كان عرض الهاتف.';

  @override
  String get wn42Gaming =>
      'الملف اللعبي حقيقي الآن: صفحة الخوادم تقيس التأخيرات من جديد كل نصف دقيقة وتُبرز الأسرع قياسًا بلون التمييز.';

  @override
  String get avatarPhoto => 'صورتك';

  @override
  String get avatarPhotoFailed => 'تعذّر استخدام هذه الصورة';

  @override
  String get tlsFragmentAuto => 'تلقائي';

  @override
  String get tlsFragmentAutoHint =>
      'الترحيب الكامل أولاً؛ الشبكة التي تقطع TLS باستمرار يُقطع اسمها تلقائياً نصف ساعة';

  @override
  String get accentDesign => 'ضوء التصميم ذاته';

  @override
  String get wn45Designs =>
      'أربعة تصاميم جديدة للرئيسية — أورورا، نيون، الشفق والمريمية — كلٌّ يلبس كل الصفحات بلوحة ألوانه';

  @override
  String get wn45HelloAuto =>
      'مُجزِّئ TLS تعلّم: الشبكة التي تقتل المصافحة باستمرار يُقطع اسمها تلقائياً، فيمر النفق';

  @override
  String get wn45RelayRace =>
      'استرداد المُرحِّل يختبر الآن ثلاثة أطراف دفعة واحدة، فتجد الشبكة المُصفّاة طريقها أسرع';

  @override
  String get wn45AccentFixed =>
      'منتقي اللون يضيء التطبيق من جديد — كان لونه قد توقف عن بلوغ الصفحات';

  @override
  String get wn45WhatsNewFixed =>
      'صفحة «ما الجديد» تعرض كلماتها من جديد — كانت تفتح فارغة';

  @override
  String get wn46Designs =>
      'مظهران جديدان من التصاميم المرجعية: بطاقة حالة iOS للإيثير وكرة التدرج اللوني لزد — كلٌّ يلبّس التطبيق كله، والمظاهر الأربعة السابقة رحلت.';

  @override
  String get wn46Sounds =>
      'نما الأصوات مجموعة احترافية: موجة لبداية الاتصال، ووتر عند برقراره، وأثناء هابط عند انقطاعه، ونغمة خافتة للطريق المسدود — صوت واحد في كل مرة.';

  @override
  String get wn47Designs =>
      'المنظران المرجعيان يكسوان التطبيق كله الآن — كل صفحة، لا الصفحة الرئيسية فقط: يرتدي «أثير» بنية المرجع الأول (الشريط المقوس، الجداول المجمّعة، الشارات الملونة، ألوان حالة النظام)، و«زد» يرتدي بنية المرجع الثاني التعبيرية (الرصيف العائم، البطاقات شديدة الاستدارة، فقاعات الأدوات القابلة للسحب).';

  @override
  String get wn47Fixes =>
      'صف الإعدادات الذي كان يفيض على الشاشات الضيقة يُقرأ الآن حتى نهايته.';

  @override
  String get wn48Bars =>
      'عاد شريطا الأسفل في التصميمين إلى مكانهما: دائرة aether الزرقاء تستقر في محراب تبويبها، ودائرة zed لم تعد تغطي الاسم تحتها.';

  @override
  String get wn48Fit =>
      'الصفحات الرئيسية تتسع لشاشاتها من جديد: بطاقة aether تقرأ Disconnected إلى آخرها، وكرة zed تتراجع خطوة حين تضيق الصفحة، وأثناء الاتصال لا يقول مسارٌ «اسحب للاتصال» ولا يقول تلميحٌ «اقطع» في وقت واحد.';

  @override
  String get wn48Wheel =>
      'عجلة الأعلام تذيب أي بطاقة قبل أن يقطعها حافة الشاشة، والمكان الموصى به يلبس علامة Mozilla بحجم مقروء، وحافة الخريطة المسطحة الجنوبية تذوب في الصفحة بدل أن تنتهي بخط.';

  @override
  String get wn49States =>
      'يستوي تصميما المرجعين بتفاصيلهما كما رُسما: بطاقة aether تحمل معدّلات الجلسة كما في AetherST، وزرّ الطاقة يتنفّس بهالة المرجع وينخفض تحت الإصبع، وحبّة zed تتحوّل بين أشكالها ومحتوى مركزها يتبدّل بتلاشٍ متقاطع.';

  @override
  String get wn49Words =>
      'لكلمة «جارٍ الاتصال» الآن مكان في كل مكان: أثناء بناء النفق يحمل مسار المفتاح «جارٍ الاتصال…»، وتتلاشى علامة المقبض بين حالاتها، ويتنفّس المسار بإيقاع الاتصال نفسه — لا شيء يختفي تحت الإصبع.';

  @override
  String get wn49Sooner =>
      'محرك الاتصال يعود إلى ما هو في النسخة الأصلية: مُجمّع المرحّلات، والمسارات البديلة وذاكرتهما، وحارس الطلبات المكررة تحمل النفق — ينهض أسرع ويثبت.';

  @override
  String get wn49Mark =>
      'الموقع الموصى به يحمل علامة Mozilla VPN الحقيقية، وأزرار التحديث تحمل رمز التحديث الخاص بها.';

  @override
  String get wn50Notch =>
      'ثوب التصميمين يخرج من الفوضى التي كان يحتفظ بها: شريط محراب aether يقرأ مركز الدائرة نفسها، واسم التبويب المختار يرتدي حبر الصفحة في المنظرين معاً، وهالة الدائرة تبقى للدائرة فلا تغسل الاسم.';

  @override
  String get wn50Cards =>
      'بيت zed يطوي معدّلاته في البنتو: بطاقة المعدّلات تلتحم بخلّيتي البنتو وصفّ الجلسة، وآخر بطاقات الصفحة تُفرغ مقعد الرصيف، ولا شيء يبقى نصفه تحت الرصيف حين تنتهي الصفحة من انزلاقها.';

  @override
  String get wn50Veil =>
      'شريط الحالة يرتدي حجابه: المحتوى المنزلق يتلاشى تحت الساعة بدل أن يصطدم بها، وصفحات zed المدفوعة لم تعد تبدأ تحت الساعة، وأدواته العائمة تُبقي مقعد الرصيف خالياً.';

  @override
  String get wn50Ping =>
      'شريحة ping في aether تقيس من جديد بلمسة واحدة، كما تجيب شريحة المرجع نفسه.';

  @override
  String get tapToChangeServer => 'انقر لتغيير الخادم';

  @override
  String get wn51Smooth =>
      'عجلة والشريط يتحركان كما تتحرك عجلة حقيقية: السحب وتغيير البلد يسافران الآن في المُركِّب — لا شيء يعيد ترتيب نفسه ولا هالة تعيد رسم نفسها بينما تدور الأعلام، فتدور العجلة بنعومة وتنزلق الصفحة معها بسلاسة.';

  @override
  String get wn51Zed =>
      'بيت zed يرتدي بنية المرجع نفسه: بطاقتا المعدّلات تقفان تحت العلامة (تستريحان على صفريهما حين يستريح النفق)، وتأتي كلمة الحالة بوجه display الكبير تحت الحبّة، والمكان يسكن بطاقة الخادم المضيئة فوق الرصيف — الشريحة الصغيرة والاسم المكرر رحلا.';

  @override
  String get wn51Aether =>
      'بيت aether يقول المكان مرة واحدة: سطر الاسم المكرر في الشريط يستريح، وبطاقة الحالة وزر الطاقة يحفظان مقعديهما، وتُقرأ الصفحة كعمود نظيف واحد.';

  @override
  String get wn51Veil =>
      'حجاب الساعة طال نفَساً ويحمل لونه عبر شريط الساعة كله: المحتوى الذي ينزلق تحته يتلاشى بكامله، وكلماته لا تصل إلى الساعة أبداً.';

  @override
  String get wn52Speed =>
      'يعود النفق إلى سرعة الشبكة نفسها: واجهة VPN تتحدث بحجم حزمة الخط (MTU 1500) بدلاً من حجم متضخّم، فتستعيد التنزيلات سرعتها الكاملة وتبقى المكالمات مستقرة — وعلى بيانات الجوّال خصوصاً.';

  @override
  String get wn52Smart =>
      'يختار «أسرع موقع» والخدمة الموصى بها بصدق من جديد: في كل تشغيل تُقاس المواقع من جديد ويُؤخذ الأفضل الآن، بدلاً من ركوب المكان المختار سابقاً بصمت.';

  @override
  String get wn52Motion =>
      'ثلاثون حركة جديدة في كلّ التطبيق: كل صفحة وبطاقة تهبط بنعومة، والبلاطات المضغوطة تنخفض وتعود، ونقطة حالة الاتصال تتنفس، والصفحات المفتوحة تنزلق بنعومة — وكلها تسكن حين يطلب النظام تقليل الحركة.';

  @override
  String get wn52Pages =>
      'الصفحات المفتوحة تصل بانزلاقة ناعمة والعنوان من حدّه الخاص؛ وحين يُحفظ إعداد يجري خطٌّ هادئ في القسم.';

  @override
  String get wn56Button =>
      'يحتفظ زر الاتصال المنزلق بكلمته طوال المسار — لم يعد هناك لحظة فارغة بين «جارٍ الاتصال» و«تم الاتصال»: تنزلق الكلمة الآن بين حالاتها، ويتبع التعتيم أثناء العمل بتأنٍّ.';

  @override
  String get wn56Capsule =>
      'تقول الصفحة الرئيسية للعجلة كل حالة مرة واحدة: أُزيلت كلمة الحالة المتكررة فوق الزر — فالمسار نفسه يحملها، وتُقرأ الصفحة أهدأ بسطر واحد.';

  @override
  String get wn56Door =>
      'لاختبار السرعة باب منونه في الصفحة الرئيسية: صف واحد، لمسة واحدة، فينفتح القياس — حتى قبل أول اتصال، لا حين يحمله النفق فقط.';

  @override
  String get wn56Wheel =>
      'تنزلق عجلة الأعلام بانسيابية: رمية واحدة تجلب دولة واحدة، والهبوط يستقر في مكانه بدل أن يرتطم — فيُقرأ السحب ثقيلًا وثابتًا كقرص جيد.';

  @override
  String get designGazette => 'صحيفة';

  @override
  String get designGazetteDesc =>
      'صفحة أولى: الترويسة والأعمدة المخططة وختم الحبر — هدوء الجريدة من ورق وحبر';

  @override
  String get speedTestSizesTitle => 'حجم الاختبار';

  @override
  String get wn61Gta =>
      'تصميم جي تي إيه: واجهة اللعبة نفسها — عجلة الأسلحة للأعلام، النفق الأخضر للرادار، اللوحات الكهرمانية، الخط الثقيل وصوته الخاص';

  @override
  String get wn61Sound =>
      'طقّة العجلة: كل خانة يمرّ بها القرص تجيب في الأذن أيضًا';

  @override
  String get wn62Wheel =>
      'أعيد بناء عجلة الأسلحة: تحافظ المقاعد على تباعد اللعبة مهما بلغ عدد الدول، ويحمل القطاع المختار شبه العجلة المضيء، ونخلة اليد ترمي القرص';

  @override
  String get wn62Map =>
      'خريطة الصفحة الرئيسية الآن تلبس ألوان كل تصميم — الماء واليابسة والشبكة تتبع تصميم الصفحة';

  @override
  String get wn62HudMap =>
      'خريطة تصميم GTA الخاصة: لوحة الواجهة الخاصة باللعبة — ماء عميق، ساحل نيون، شبكة رادار كهرمانية، ومسح يجول في العالم أثناء عمل النفق';

  @override
  String get wn62Aether =>
      'أعيد بناء زر الطاقة في تصميم Aether: القرص يقف في حلقة رفيعة، وقوس الاتصال يدور على الحلقة، والوجه المشغول يلتقط الضوء';

  @override
  String get wn62Gta =>
      'لوحة اتصال GTA تجيب اليد — اللوحة كلها تنحدر قليلا عند الضغط، ورمز الطاقة يتراجع أثناء إجراء الاتصال';

  @override
  String get speedTestSizeLight => 'خفيف';

  @override
  String get speedTestSizeStandard => 'قياسي';

  @override
  String get speedTestSizeFull => 'كامل';

  @override
  String get speedTestJitter => 'التذبذب';

  @override
  String gazetteEdition(int n) {
    return 'العدد $n';
  }

  @override
  String get gazetteBulletin => 'نشرة الأمن';

  @override
  String get gazetteLiveWire => 'الأخبار العاجلة';

  @override
  String get wn56Speed =>
      'اختبار السرعة عاد للحياة: كل اتجاه يقيس على وصله الخاصة ويتكلم HTTP/1.1 الصافي، فلا يموت الرفع عند إغلاق نافذة التنزيل — وتضيف اللوحة تأخير المسار وتذبذبه وحجمًا للاختيار.';

  @override
  String get wn56Gazette =>
      'مظهر رئيسي جديد: الصحيفة — صفحة أولى بترويسة وأعمدة مخططة وشريط أخبار حي وختم حبر يُطبع عند عمل النفق.';

  @override
  String get designIos => 'iOS';

  @override
  String get designIosDesc =>
      'روح النظام: الجداول المجمّعة، خط علامة التبويب الرفيع، بطاقة الحالة وزر الكبسولة — وضوح بصوت النظام';

  @override
  String get gazetteSection => 'القسم';

  @override
  String get wn58Lock =>
      'قفل المقبض يحافظ على حبره حين يعمل النفق: العلامة الآن تقرأ السطح الذي تقف عليه — داكنة على مقبض فاتح، بيضاء على داكن — فلا تختفي الأيقونة ثانيةً.';

  @override
  String get wn58Enter =>
      'قسم الاتصال يتنفس: الأرقام تتلاشى وترتفع بينما يتسع المكان تحتها، وخرجها بالعِطف نفسه — البطاقات لم تعد تقفز بين إطارين.';

  @override
  String get wn58Speed =>
      'اختبار السرعة يجري أخفّ: تعيد اللوحة الرسم عشر مرات في الثانية على الأكثر، إبرة المسار تسير في خط قصير مستقيم، والوجوه تتلاشى بعضها إلى بعض بدل القفز.';

  @override
  String get wn58Ios =>
      'تصميم جديد: iOS — روح النظام نفسه، من الجداول المجمّعة وخط علامة التبويب الرفيع إلى بطاقة الحالة بزرها الكبسولي. كل صفحة وبطاقة ونافذة وأيقونة بصوت النظام، في الوضعين.';

  @override
  String get wn58Pixel =>
      'تصميم جديد: Pixel — روح Material You، الأسطح اللونية، البطاقات الممتلئة الكبيرة، شريط المؤشر الكبسولي والعناوين الكبيرة. كل صفحة وبطاقة ونافذة وأيقونة بصوت أندرويد، في الوضعين.';

  @override
  String get wn58Paper =>
      'الصحيفة الآن صحيفة كاملة: شريط أقسامها الخاص بالعلامة المطبوعة والخط تحته، وترويسة قسم لكل صفحة مستقلة، وصندوق الورق المخطط لكل مجموعة إعدادات — خطوط الطباعة بلغت التطبيق كله.';

  @override
  String get wn59Flags =>
      'الأعلام تتبنى قَصّ كل تصميم: المِيدالية المستديرة في iOS و«اثیر»، والسكويركل في «زد»، واللوحة المسطّرة في «الجريدة»، وزوايا «بكسل» الناعمة الكبيرة — العجلة والشريط وعلم كل صف يتبعها.';

  @override
  String get wn59Map =>
      'تُرسم خريطة العالم بحبر كل تصميم: البني الدافئ للورق في «الجريدة»، ورمادي الليل البنفسجي في «زد»، والأزرق الرمادي اللوني في «بكسل» — عالم كل تصميم ينتمي إلى صفحته.';

  @override
  String get wn59Buttons =>
      'أزرار الاتصال تتحدث بلسان تصميماتها: الحبوبة الكبيرة اللونية بأسلوب Material You في «بكسل»، وتنفّس كبسولة iOS أثناء إنشاء الاتصال، ودخول بطاقات كل صفحة بحركة تصميمها.';

  @override
  String get wn59Scroll =>
      'تتدحرج العجلات والشرائط بفيزياء كل تصميم: ارتداد النظام، وتوقّف Material السريع، وثِقَل الورق الذي ينتهي عند الطية.';

  @override
  String get flagAllPlaces => 'كل الأماكن';

  @override
  String get gazetteRegions => 'المقاصد';

  @override
  String get wn60Flags =>
      'كل تصميم يعرض الدول بطريقته الآن: لوح ربعات البنتو، رقائق الفلتر للبكسل، خيارات الكبسولات للأثير، مجموعة ميداليات iOS، لوح الزد المُصفّح، وفهرس المقاصد للصحيفة مطبوعًا كورقتها — والعجلة تحتفظ بعجلتها.';

  @override
  String get wn60Bento =>
      'تصميم البنتو يقف مكتملًا: لوحته الدافئة الخاصة من البورسلين والفحم، ضوء اليوسفي، رصيف الربعات، رؤوس الصفحات المربعة المستديرة، البطاقات الملوّنة ولوح الأعلام — كل الصفحات، في الحالين.';

  @override
  String get wn60Spacing =>
      'الصفحة الرئيسية تسير بإيقاع واحد: اختفت الأشرطة الميتة بين الأقسام، والبطاقات الختامية تملأ صفوفها، وكل فراغ يتنفس بالتباعد الذي يحفظه التصميم.';

  @override
  String get wn63Retired =>
      'تقاعد تصميَي إيثَر و زيد: ينتقل مستخدموها إلى التصميمات التي تحمل بنيتها — جداول إيثَر إلى iOS، وبنتو زيد إلى بينتو';

  @override
  String get wn63Map =>
      'خريطة جي تي أي تُقرأ الآن كخريطة اللعبة ذاتها: كل حدّ كطريق، ونقطة كهرمانية على كل بلد خادم، والمكان المختار كنقطة وسم بعمود ضوئه واسمه على اللوحة، والبوصلة في الزاوية';

  @override
  String get wn63Servers =>
      'صفحة الخوادم تلبس قائمة كل تصميم — جدول iOS المجمّع، وفهرس الصحيفة المُخطل، ومقاعد HUD، وبطاقات بكسل اللونية، ولوح البينتو';

  @override
  String get wn63Accounts =>
      'صفحة الحسابات تلبس التصميم أيضاً: البطاقات باستدارة التصميم، وزر الإضافة بصوت التصميم، وعناوين الحوارات بقلم العرض، والحقول في إطار التصميم';

  @override
  String get wn63Wheel =>
      'عجلة السلاح أعيدت بقياس اللعبة: دائرة كاملة من خطوط الفصل، والشريحة المضاءة بطبقتين، وقوس عدّاد الشاشة، ونطّة الافتتاح، ونبضة الاختيار';

  @override
  String get wn63Ios =>
      'تصميم iOS يقف أممل: غسالة الحالة على بطاقة الوضع، ونقاط صفحات منصة الميداليات، وتكة كل نقرة';

  @override
  String get wn64Wheel =>
      'ميداليات عجلة جي تي إي تجلس داخل القرص الآن — اثنا عشر مقعدًا بترتيب اللعبة نفسها، لا ميدالية على الحافة ولا واحدة خارج شاشة الهاتف، ولا ميداليتان تلامس إحداهما الأخرى';

  @override
  String get wn64Glass =>
      'العجلة ترتدي زجاج اللعبة: العالم يذوب ناعمًا تحت القرص، واللوحة شبه شفافة وبريقها يجتمع في الأعلى';

  @override
  String get wn64Groups =>
      'مجموعات صفحة iOS الرئيسية: جدول الجلسة — عنوان النفق بلمسة في الحافظة — والإجراءات السريعة: اختبار السرعة وإعدادات الاتصال والحسابات';

  @override
  String get wn64Headers =>
      'رأس كل صفحة يمتد بعرض الصفحة من جديد — سهم الرجوع يقف عند حافته لا في وسط الشاشة';

  @override
  String get wn64Pill =>
      'عنوان كبسولة Material You يحافظ على تنفّسه داخل الأطراف المستديرة';

  @override
  String get wn64Map =>
      'حدود خريطة جي تي إي عادت إلى لباسها الأول — الساحل يحفظ نيونها والأرض حافتها الرفيعة';

  @override
  String get wn64Name => 'تصميم Pixel ينادى باسمه الحقيقي: Material You';

  @override
  String get wn65Gone =>
      'تصميم GTA رحل: صفحته الرئيسية وصفحاته ولوحة ألوانه — تبقى خمسة تصاميم، وملف الإعدادات الذي ما زال يحمل اسمه يقع على العجلة';

  @override
  String get wn65Tight =>
      'الصفحة الرئيسية أصبحت أكثر تراصًا في كل التصاميم: اختفت الأشرطة الفارغة التي كانت تفتحها المساحة الزائدة للشاشة بين البطاقات — العجلة والبلاطات والصحيفة والميداليات والرقائق تتبع بعضها بمسافة نَفَس، والصفحة تمرر حيث كانت تتمدد';

  @override
  String get wn65Radar =>
      'الخريطة التي كان تصميم GTA يحملها تقف الآن باسمها: الرادار — الماء العميق نفسه والشبكة الكهرمانية وخط المسح، هذه المرة باسمها في منتقي الخرائط';

  @override
  String get wn67Port =>
      'خُلع إعداد منفذ الاتصال: الخوادم تجيب فقط على المنفذ الذي تعطيه إياه قائمة الخوادم — فرضُ منفذٍ واحد كان يُغلق كل اتصال، وكل إعدادٍ ما زال يحمله يُسقطه عند أول تشغيل';

  @override
  String get wn67Back =>
      'الاتصال عاد إلى مكانه — وكل ما عدا ذلك بقي حيث تركه 1.0.65: التصاميم الخمسة وخريطة الرادار والنفق المستقر';

  @override
  String get designUr => 'URnetwork';

  @override
  String get designUrDesc =>
      'واجهة URnetwork: زر اتصال دائري وبطاقة موقع ولوحة إحصائيات حية تُفتح بالسحب لأعلى';

  @override
  String get urConnect => 'اتصال';

  @override
  String get urDisconnect => 'قطع الاتصال';

  @override
  String get urChangeLocation => 'تغيير';

  @override
  String get urStatsTitle => 'إحصائيات حية';

  @override
  String get urStatsHint => 'اسحب لأعلى';

  @override
  String get urSpeedUp => 'رفع';

  @override
  String get urSpeedDown => 'تنزيل';

  @override
  String get urSessionTime => 'مدة الاتصال';

  @override
  String get urSessionData => 'بيانات الجلسة';

  @override
  String get urExitLocation => 'موقع الخروج';

  @override
  String get urLastTest => 'آخر اختبار';

  @override
  String get urNoData => 'لا بيانات بعد';

  @override
  String get wn68Ur =>
      'تصميم URnetwork ينضم إلى المنتقي: زر الاتصال الدائري الذي تجتمع نقاطه مع قدوم النفق، وبطاقة الموقع وزر «اتصال» العريض — اختره من «المظهر»';

  @override
  String get wn68Stats =>
      'اسحب الحافة السفلية للصفحة الرئيسية لأعلى: سرعات حية، ومخطط الجلسة، وموقع الخروج، وعنوان IP وآخر اختبار — لا يطلب من النواة شيئًا لا يقوله أصلًا';

  @override
  String get wn68Toast =>
      'الإشعارات العائمة تركت تأثير التمويه: تأثير ثقيل أقل في كل إشعار، والهواتف الضعيفة تحفظ إطاراتها';

  @override
  String get changeUi => 'تغيير الواجهة';

  @override
  String get urReadyToConnect => 'جاهز للاتصال';

  @override
  String get urConnectFailed => 'فشل الاتصال';

  @override
  String get wn69Ur =>
      'شاشة URnetwork منقولة كما هي: وجه اتصال مربع مدرّج، ونبض «انقر للاتصال»، وشبكة النقاط أثناء بناء النفق، وحقول الألوان التي تستقر عند اكتماله';

  @override
  String get wn69Stats =>
      'اللوحة تحتفظ بهندسة الأصل: صف الموقع و«اتصال» عند الحافة، وتحتها السرعات الحية وأرقام الجلسة وموقع الخروج وآخر اختبار';

  @override
  String get urSectionGeneral => 'عام';

  @override
  String get urSectionConnections => 'الاتصالات';

  @override
  String get urSectionAppearance => 'المظهر';

  @override
  String get urSectionAbout => 'حول';

  @override
  String get urBatterySaverNote => 'يهدّئ حركة الصفحة الرئيسية أثناء الاتصال.';

  @override
  String get urUsageTitle => 'استهلاك الجلسة';

  @override
  String get urUsageTotal => 'الإجمالي';

  @override
  String get urWhatsNew => 'الجديد';

  @override
  String get urAboutUpdates => 'التطبيق والتحديثات';

  @override
  String get wn70UrNav =>
      'انضم تنقّل URnetwork إلى التصميم: الشريط العائم المتحوّل ينزلق إبرازه بين علامات التبويب، وتوهّج النيون، والفقاعات، والكبسولة — اختر الشكل من الإعدادات ← المظهر';

  @override
  String get wn70UrCards =>
      'شاشة إعدادات URnetwork: الأقسام والبطاقات، اللغة، نمط التنقل، وشريط استهلاك الجلسة في الدرج';

  @override
  String get urQuickTitle => 'خيارات سريعة';

  @override
  String get urShare => 'مشاركة نقطة الاتصال';

  @override
  String get urShareDesc =>
      'اجعل هذا الهاتف بوابة: الأجهزة على نقطة اتصاله تستطيع استخدام VPN عبره. شغّل نقطة الاتصال، وصِل الجهاز الآخر، ثم اجعل بروكسيه على العنوان أدناه.';

  @override
  String get urShareProxy => 'عنوان البروكسي';

  @override
  String get urShareCopied => 'تم النسخ';

  @override
  String get urShareOpenHotspot => 'فتح إعدادات نقطة الاتصال';

  @override
  String get urShareOn => 'المشاركة تعمل — البروكسي يجيب على نقطة الاتصال.';

  @override
  String get urShareNeedsVpn => 'صِل VPN أولاً؛ الأجهزة المشتركة تمرّ بنفقه.';

  @override
  String get urShareSteps =>
      '1. شغّل نقطة اتصال الهاتف\n2. صِل الجهاز الآخر بنقطة الاتصال\n3. على ذلك الجهاز افتح بروكسي شبكة Wi-Fi واختر يدوي\n4. ضع العنوان أعلاه في الخادم — العنوان نفسه يجيب SOCKS5 أيضاً';

  @override
  String get urShareNote =>
      'تعمل ما دام VPN موصولاً. بروكسي النواة يجيب HTTP و SOCKS5 على المنفذ نفسه؛ عند إيقاف المشاركة يعود المنفذ إلى الحلقة المحلية.';

  @override
  String get wn71Nav =>
      'التنقل الآن شريط سفلي كلاسيكي فقط — الحبة المتحركة وتوهّج النيون والفقاعات والكبسولة رحلت مع منتقيها.';

  @override
  String get wn71Stats =>
      'إحصاءات اللوحة تتكلم بدقة الأصل: مخطط النقل المعكوس على محوروسطي، وذروة كل اتجاه موسومة في مكانها، وكل سرعة تقرأ 2.50 KiB/s.';

  @override
  String get wn71Drawer =>
      'اللوحة المرسومة لأعلى تقف تحت التنقل وتكسب الخيارات السريعة: مفتاح القتل، سرعة الإشعار وعلمه، توجيه كل تطبيق، ومشاركة نقطة الاتصال.';

  @override
  String get wn71Share =>
      'مشاركة نقطة الاتصال: اجعل الهاتف بوابة VPN للأجهزة على نقطة اتصاله — مفتاح واحد يفتح البروكسي، والصفحة تحمل العنوان والخطوات.';

  @override
  String get wn72Sheet =>
      'اختفت الطبقة السوداء بين اللوحة المرسومة لأعلى وشريط الأسفل: اللوحة الآن تلامس الشريط، وبطاقة الموقع كاملة في مكانها بدل أن تختبى خلف الحافة.';

  @override
  String get wn72Settings =>
      'صفحة الإعدادات تحمل كل الخيارات الآن: صفوف الحماية (مفتاح القتل والبدء الدائم للنظام)، الاتصال عند إقلاع الهاتف والتثبيت التلقائي، وحدة السرعة، قطع الخمول وحد البيانات، التشخيص، أقسام الشبكة والتجاوز، استهلاك كل تطبيق، ودليل البطارية.';

  @override
  String get wn73Appearance =>
      'الإعدادات فيها قسم «المظهر» الآن: تصميم الصفحة الرئيسية — التخطيطات الكلاسيكية ومظهر URnetwork، كلٌّ منها بنقرة واحدة عن الآخر —، وضع السمة، لون التمييز، ونوع الخريطة ونمطها.';

  @override
  String get wn73Notifications =>
      'انضمت مفاتيح الإشعارات نفسها إلى الإعدادات: السرعة الحيّة في الإشعار، وعلم الدولة بجانب الاسم.';

  @override
  String get publicEngine =>
      'الاتصال العام';

  @override
  String get publicEngineHint =>
      'اتصل عبر خوادمك بدلاً من مرسل موزيلا: أضف رابط اشتراك أو الصق روابط الخوادم (ss، vmess، vless، trojan)، ثم اختر واحدة.';

  @override
  String get pubEngineFirefox =>
      'فايرفوكس';

  @override
  String get pubEnginePublic =>
      'عام';

  @override
  String get pubServersEmpty =>
      'لا خادم بعد: أضف اشتراكاً أو الصق روابط.';

  @override
  String get pubAddSubscription =>
      'إضافة اشتراك';

  @override
  String get pubPasteLinks =>
      'لصق الروابط';

  @override
  String get pubPingAll =>
      'فحص الكل';

  @override
  String get pubProbe =>
      'اختبار الاتصال';

  @override
  String get pubProbePass =>
      'البيانات تمر عبر الخادم.';

  @override
  String get pubAdd =>
      'إضافة';

  @override
  String get pubImportHint =>
      'رابط لكل سطر: ss://… vmess://… vless://… trojan://…';

  @override
  String get pubSubscriptionUrl =>
      'https://example.com/subscription';

  @override
  String get pubDeleteServer =>
      'حذف هذا الخادم';

  @override
  String get pubDown =>
      'غير متاح';

  @override
  String get xrayTitle =>
      'X-ray';

  @override
  String get xrayEntryHint =>
      'صفحة الاتصال العام المخصصة: المصدر الافتراضي جاهز — أضف اشتراكاتك أو روابطك، واختبر الخوادم، واختر الأسرع.';

  @override
  String get engineFirefoxNote =>
      'الاتصال الحالي يعمل عبر المحرك العام؛ خيارات هذا القسم خاصة بالاتصال عبر فايرفوكس ولا تؤثر في المحرك العام.';

  @override
  String get urTransports => 'النقل';

  @override
  String get urTransportUnused => 'غير مستخدم';

  @override
  String get urIpFamilyDual => 'ثنائي المكدس';

  @override
  String get urIpFamilyV4 => 'IPv4';

  @override
  String get urIpFamilyV6 => 'IPv6';

  @override
  String get urSplitStarter => '٠ تطبيق مفصول';

  @override
  String urSplitRulesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قواعد فصل',
      one: 'قاعدة فصل واحدة',
    );
    return '$_temp0';
  }

  @override
  String get urStatsLocal => 'الإحصاءات المحلية';

  @override
  String get urDirectTraffic => 'المرور المباشر';

  @override
  String get urDnsCard => 'DNS مخصص';

  @override
  String get urDnsRowDoh => 'DNS over HTTPS';

  @override
  String get urDnsRowDot => 'DNS over TLS';

  @override
  String get urDnsRowPlain => 'DNS غير مشفر';

  @override
  String get urDnsRowLocal => 'DNS محلي';

  @override
  String get urOn => 'تشغيل';

  @override
  String get urOff => 'إيقاف';

  @override
  String get urDnsAdguard => 'AdGuard (حجب الإعلانات)';

  @override
  String get urDnsBlocker => 'حاجب الإعلانات والمتتبعات';

  @override
  String get urDnsBlockerNote =>
      'يفحص كل اسم على قائمة الحجب، بجانب أي اختيار DNS.';

  @override
  String get wn74 =>
      'يحمل الدرج أقسام إحصاءات الأصل: شريط النقل وعائلات العناوين تحت المخطط الحي، وصف التطبيقات المفصولة، وبطاقة المرور المحلي، وبطاقة DNS المخصص بصفحته الخاصة — الإعدادات المسبقة والقائمة اليدوية وحاجب الإعلانات.';

  @override
  String get urNotConnectedMap => 'غير متصل';

  @override
  String get urProfile => 'الحساب';

  @override
  String get urUsageUsed => 'المستخدم';

  @override
  String get urUsageAvailable => 'المتاح';

  @override
  String get wn75 =>
      'يصبح تصميم ur واجهة التطبيق نفسها: الكبسولة الزجاجية العائمة تقود التنقل افتراضيًا، وفي الإعدادات بجانبها الكبسولة المنزلقة والشريط الكلاسيكي؛ الكرة تدور إلى البلد الذي يقف فيه النفق؛ ويلبس الدرج الحساب بشريط استخدامه؛ ويُقرأ نص كل بطاقة كاملًا، لا كلمات مقطوعة بعد اليوم.';

  @override
  String get wn76Mark =>
      'شعار جديد للتطبيق: الكرة البكسلية — العالم على شبكة مربّعة كما يرسمه تصميم ur، مع بكسل أزرق حيث يقف النفق — على أيقونة المشغّل والأيقونات المكتبية وصفحة «حول».';

  @override
  String get wn76Nav =>
      'يعود التنقّل إلى الشريط الكلاسيكي، أنظف من قبل: خصلة وردية رقيقة تنزلق تحت الحافة العليا للشريط نحو التبويب المختار. رحلت المظاهر العائمة، ومعها صفّ الإعدادات.';

  @override
  String get wn76Button =>
      'يحتفظ زر الاتصال بشكله ويكسب تفاصيله: خيالٌ من النور على حافته العليا، وهالة ناعمة تحته، وانتقال سلس بين الحالات، ونقطة خضراء حيّة بجانب الكلمة ما دام النفق قائماً.';

  @override
  String get wn77Mark =>
      'أيقونة التطبيق الرسمية عادت: الشعار نفسه على بلاطته الليلية، حيث وقفت الكرة البكسلية إصدارًا واحدًا — في أيقونة المشغّل والأيقونات المكتبية والوثائق.';

  @override
  String get wn77Notes =>
      'إشعارات التطبيق تُقرأ كإشعارات ثانيةً: العلامة في قرصها الهادئ، والكلمات في المنتصف بخط التطبيق نفسه، بلا تسطير ولا خط أجنبي يتسرب من الصفحة تحتها.';

  @override
  String get wn77Button =>
      'زر الاتصال يجيب لحظةما يقوم النفق: لم يعد ينتظر خلف اختبار التأكيد. والطريق الذي يعود محجوبًا ما زال يقول «جارٍ الاتصال».';

  @override
  String get wn77Globe =>
      'الكرة الآن تقود كاميرتها على بلد النفق: الصغير يقترب عميقًا، والواسع يبقى مكانه، وتتراجع الكاميرا حين ينام النفق.';

  @override
  String get wn77Bar =>
      'نور الشريط الكلاسيكي يتبع التبويب المختار: نور ناعم ينزلق خلف الأيقونة، والأيقونة ترتفع في هالتها.';

  @override
  String get wn78Globe =>
      'الكرة الأرضية عادت كما كانت: الكرة كاملة، وببلد النفق تحت نقطتها ذات الحلقة — رحل التكبير العميق الذي حوّلها إلى خريطة مسطّحة.';

  @override
  String get wn78Sections =>
      'كل قسم من درج الرئيسية يصل بمشيته الخاص: كل بطاقة ترتفع إلى مقعدها بعد نظيرتها التي فوقها بلمسة.';

  @override
  String get wn78Servers =>
      'صفحة الخوادم تلبس بطاقات التصميم نفسه: بلاطات شبه سوداء بحافة شعرية، حلقة وردية حول البلد المختار، والاختياران التلقائيان بعلامتين متجهتين نظيفتين.';

  @override
  String get wn78Notes =>
      'الإشعارات العائمة نالت علامتين جديدتين ترسمان نفسيهما: أسهم التحديث المتتبعة، والسهم الذي يهبط في صينية الحفظ.';

  @override
  String get wn78Nav =>
      'نور الشريط يتنفس: هالة الموقع المختار تنتفخ ثم تهدأ، والأيقونة تُسلّم خطّها إلى امتلائها، والشعرة الوردية تنزلق بنطّة ناعمة.';

  @override
  String get urWifiGuard => 'حارس واي فاي';

  @override
  String get urWifiGuardDesc =>
      'النفق يتبع شبكات الهاتف نفسها: يتصل وحده حيث أذنتَ، وينسحب على الشبكات التي تثق بها.';

  @override
  String get urWifiGuardNow => 'الشبكة الآن';

  @override
  String get urWifiGuardNetCell => 'بيانات الجوال';

  @override
  String get urWifiGuardHidden => 'الاسم مخفيّ من النظام';

  @override
  String get urWifiGuardTunnelOn => 'النفق يعمل';

  @override
  String get urWifiGuardTunnelOff => 'النفق متوقف';

  @override
  String get urWifiGuardWillConnect => 'الحارس سيتصل هنا وحده.';

  @override
  String get urWifiGuardOn => 'النفق قائم هنا.';

  @override
  String get urWifiGuardLeaving => 'الحارس سيوقف النفق هنا.';

  @override
  String get urWifiGuardStaysOff => 'النفق يبتعد عن هذه الشبكة.';

  @override
  String get urWifiGuardIdle => 'لا قاعدة تطلب شيئًا هنا.';

  @override
  String get urWifiGuardRules => 'القواعد';

  @override
  String get urWifiRuleWifi => 'الاتصال على واي فاي';

  @override
  String get urWifiRuleWifiHint =>
      'حين يدخل الهاتف واي فاي غير موثوقًا، يقوم النفق وحده.';

  @override
  String get urWifiRuleCell => 'الاتصال على بيانات الجوال';

  @override
  String get urWifiRuleCellHint =>
      'حين يعود الهاتف إلى بيانات الجوال، يقوم النفق وحده.';

  @override
  String get urWifiRuleLeave => 'الانسحاب على الشبكات الموثوقة';

  @override
  String get urWifiRuleLeaveHint =>
      'على شبكة موثوقة وُسمت أدناه، ينقشع النفق — البيت بيت.';

  @override
  String get urWifiGuardTrusted => 'الشبكات الموثوقة';

  @override
  String get urWifiGuardTrustedEmpty =>
      'لا شيء موثوق بعد. ادخل واي فاي الذي تثق به ووسمه هنا.';

  @override
  String get urWifiGuardAdd => 'وثق بهذه الشبكة';

  @override
  String get urWifiGuardLocation =>
      'يخفي أندرويد اسم الشبكة ما لم تقف إذن الموقع — الحارس يحتاجه ليميّز الشبكات. الموقع لا يُقرأ أبدًا.';

  @override
  String get urWifiGuardAllow => 'اسمح بالموقع';

  @override
  String get urWifiGuardNote =>
      'الحارس يصغي ما دام التطبيق حيًّا: مع النفق القائم فهو دائم اليقظة، ومع النفق المتوقف يجيب ما دام التطبيق مفتوحًا أو باقيًا في المستخدم حديثًا. الفتح القادم يطبّق القواعد على الشبكة التي يقف فيها الهاتف. الإطفاء بيد التطبيق نفسه يمسك قواعد الاتصال ساكنة نصف ساعة على الشبكة نفسها.';

  @override
  String get wn79Guard =>
      'حارس واي فاي: النفق يتبع شبكات الهاتف نفسها — يتصل وحده على الواي فاي غير الموسوم، يقوم على بيانات الجوال بطلبك، وينسحب على الشبكات الموثوقة.';

  @override
  String get wn79Nav =>
      'الشريط يركض: شعرة الاختيار تترك مقعدها مذنّبًا — شريط وردي يتمطط مع الرحلة ويهبط شعرةً منسجمة — تبويب البيت يحمل نقطة النفق نفسها (خضراء ما قامت الجلسة، كهرمانية وهي في الطريق)، والصفحات الآن تأتي من الجهة التي اختارها الإصبع.';

  @override
  String get wn80Charts =>
      'رسوم الجلسة تتحرك من جديد: نافذة الإرسال والاستقبال ورسم حركة المرور المباشرة يتقدمان الآن مع الثواني، بعد أن كانا يتوقفان عند الإطار الأول.';

  @override
  String get wn80Home =>
      'الصفحة الرئيسية تُقرأ أخف وتنساب ألسن: نقطة الحالة تتنفس أثناء إجراء الاتصال، والمعدلات الحية تنزلق بين علاماتها، وشريط الحصة يمشي إلى مكانه، والرسوم تلبس تعبئة متلاشية مع حافة مضيئة، وكل صفحة تُفتح بحركة واحدة ناعمة.';

  @override
  String get wn81Fixes =>
      'دليل البطارية واستخدام كل تطبيق يسمعان العودة الآن: امن الإذن، عُد، فيقولك الصفحة فورًا — لا حاجة لإعادة فتحها. وصفحة السجل تقول حين النواة بعيدة بدل صندوق فارغ، وتحتفظ بآخر أسطر الجلسة، ويُمكن مشاركة السجل كاملًا من الهاتف.';

  @override
  String get wn81Nav =>
      'الشريط يكسو شرارة هبوط: حين يلمس مذنّب الاختيار المقعد المختار، تنفتح حلقة صغيرة بأشعتها ثم تتلاشى. وفي اللغات من اليمين إلى اليسار يهبط المذنّب الآن تحت المقعد الذي اختاره الإصبع فعلًا — فالشعرة والضوء كانا مختلفين هناك.';

  @override
  String get wn81About =>
      'صفحة «حول» لبست غرفتها الخاصة: الشعار يتنفس داخل حلقة بلون السمة، الاسم يُقرأ بصوت العرض، الإصدار يجلس شارة، وملاحظة Play Protect واقفة خلف درع خاص بها.';

  @override
  String get wn81Font =>
      'الكلمات لبست صوتًا جديدًا: Rubik بصوته المستدير يحمل اللغات اللاتينية والروسية، وLalezar — صوت الملصقات — يحمل عناوين العربية والفارسية. كل لغة ما زالت تُقرأ كاملة بخط يحمله التطبيق.';

  @override
  String get urShareFailed =>
      'تعذّر إعداد المشاركة — لم يُجب النواة. صِل الشبكة الخاصة الافتراضية وحاول مرة أخرى.';

  @override
  String get urWifiGuardLocationOff =>
      'الإذن قائم، لكن خدمات الموقع في النظام مطفأة — يخفي أندرويد اسم شبكة الواي فاي حتى تُشغَّل. شغّل الموقع ثم عُد.';

  @override
  String get urWifiGuardOpenLocation => 'افتح إعدادات الموقع';

  @override
  String get wn82Fixes =>
      'صفحة الاستخدام تقف الآن في قائمة النظام نفسها: يصرّح ملف التطبيق بإذن الوصول إلى الاستخدام، فيظهر التطبيق في «التطبيقات ذات صلاحية الوصول إلى الاستخدام» ويمكن أخيرًا تشغيل المفتاح. وتتحدث مشاركة نقطة الاتصال وحارس الواي فاي بالكلمات بدل نصوص الاستثناءات، ويحمل الحارس باب خدمات الموقع حين يخفيها اسم الشبكة. أصبحت صفحة الاستخدام تقود بالإذن خطوة بخطوة — جدار الإعدادات المقيّدة في أندرويد للتطبيقات المثبَّتة من خارج المتجر له دليله من خطوتين، وأبواب النظام على بُعد لمسة واحدة. تُقرأ ملاحظات حارس الواي فاي بعرض البطاقة كاملاً بدل عمود مضغوط، وحلقة الاختيار تسافر بين التبويبات، وتحتفظ ورقة الشاشة الرئيسية بنَفَسٍ بينها وبينه، وتلبس صفحة «حول» بطاقة هادئة لكل شيء.';

  @override
  String get wn82Improved =>
      'ترتدي صفحة «حول» تخطيط صانع التطبيق نفسه: العلامة على لوحتها البيضاء — بلا حلقة الهالة — والاسم ورقعة الإصدار والملاحظة في عمود نظيف واحد. وتصبح التنقل عائمًا الآن: شريط يطفو فوق أسفل الشاشة، والمقعد المختار يرتدي حلقة من تدرّج التطبيق.';

  @override
  String get wn82Added =>
      'يصل الوضع الفاتح إلى كل صفحة: نهار تصميم ur هو نفسه ليله معاد قراءته على الورق — بطاقات بيضاء على أرض شاحبة، والوردي والأزرق نفسهان مدفّقان بما يكفي للبقاء مقروءين. خيار «فاتح» في إعدادات السمة يفعل ما يقوله الآن.';

  @override
  String get urShareHint => 'مرّر النفق إلى الأجهزة على نقطة الاتصال';

  @override
  String get urShareHotspotOn => 'نقطة الاتصال مفعّلة';

  @override
  String get urShareHotspotOff => 'نقطة الاتصال متوقفة';

  @override
  String get urShareNoAddress =>
      'شغّل نقطة الاتصال — يظهر العنوان هنا فور عملها';

  @override
  String get urSharePort => 'المنفذ';

  @override
  String get urShareQr => 'وجّه كاميرا الجهاز الآخر إلى هنا';

  @override
  String get urShareCopySocks => 'نسخ كـ SOCKS5';

  @override
  String get urShareSend => 'مشاركة العنوان';

  @override
  String get accountsGuideUnlimited =>
      'حسابات Firefox لديها بيانات غير محدودة حاليًا.';

  @override
  String get delayFromLastTest => 'من الاختبار السابق';

  @override
  String get signInDns =>
      'لم يستجب DNS. شغّل DNS النظام في الإعدادات، أو أعد ضبط الإعدادات.';

  @override
  String get settingsNoMatch => 'لا توجد نتائج';

  @override
  String get noLocationAnswered =>
      'الخوادم محجوبة على هذا الإنترنت. اضغط زر الاتصال في الصفحة الرئيسية؛ سيجد التطبيق بنفسه طريقًا لتجاوز الحجب. ثم أعد الاختبار.';

  @override
  String get dataUsage => 'استهلاك البيانات';

  @override
  String get usageYesterday => 'أمس';

  @override
  String get usageNone => 'لم يُستهلك شيء بعد.';

  @override
  String get usageDown => 'تنزيل';

  @override
  String get usageUp => 'رفع';

  @override
  String get usageVpn => 'حركة VPN';

  @override
  String get usageDirect => 'الحركة المباشرة';

  @override
  String get usageReset => 'تصفير استهلاك البيانات';

  @override
  String get usageResetTitle => 'تصفير استهلاك البيانات';

  @override
  String get usageResetBody =>
      'سيتم حذف إحصاءات الاستهلاك لكل الأيام، ولا يمكن التراجع عن ذلك.';

  @override
  String get usageResetConfirm => 'تصفير';

  @override
  String get usageAll => 'الكل';

  @override
  String usagePage(int page, int pages) {
    return 'الصفحة $page من $pages';
  }

  @override
  String get usageNewer => 'أيام أحدث';

  @override
  String get usageOlder => 'أيام أقدم';

  @override
  String delayProgress(int done, int total) {
    return 'تم اختبار $done من $total';
  }

  @override
  String get stopDelayTest => 'إيقاف';

  @override
  String get showAppModeSwitch => 'تبديل سريع لوضع VPN';

  @override
  String get autostartShowsWindow => 'إظهار نافذة التطبيق';

  @override
  String get monthlyData => 'البيانات';

  @override
  String get appClipboardImport => 'استيراد من الحافظة';

  @override
  String get appClipboardExport => 'تصدير إلى الحافظة';

  @override
  String get appClipboardUnavailable => 'تعذّر الوصول إلى الحافظة.';

  @override
  String get appClipboardNoMatches =>
      'لا توجد تطبيقات مثبّتة تطابق أسماء الحزم في الحافظة.';

  @override
  String get appClipboardMerge => 'دمج';

  @override
  String get appClipboardReplace => 'استبدال';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'عدد التطبيقات المثبّتة المطابقة هو $count. هل تريد إضافتها إلى التحديد الحالي أم استبداله بها؟',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم استيراد $count من التطبيقات.',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم نسخ $count من أسماء الحزم.',
    );
    return '$_temp0';
  }

  @override
  String get modeAllApps => 'كل التطبيقات';

  @override
  String get modeAllAppsHint => 'كل التطبيقات تمر عبر VPN';

  @override
  String get modeSelectedApps => 'التطبيقات المحددة';

  @override
  String get modeSelectedAppsHint => 'التطبيقات المحددة فقط';

  @override
  String selectedAppsCount(String count) {
    return 'التطبيقات المحددة  $count';
  }

  @override
  String get autoSelectApps => 'اختيار التطبيقات الإيرانية تلقائيًا';

  @override
  String get autoSelectTitle => 'التطبيقات الإيرانية المكتشفة';

  @override
  String get autoSelectExplain => 'هذه تبدو خدمات إيرانية: الأسماء المعروفة، والحزم تحت نطاق إيران .ir، والتطبيقات بأسماء فارسية. ألغِ ما لا تريده.';

  @override
  String autoSelectConfirm(int count) {
    return 'اختيار $count';
  }

  @override
  String get autoSelectNone => 'لم يُعثر على تطبيق إيراني في هذا الهاتف';

  @override
  String autoSelectSelected(int count) {
    return 'تم اختيار $count تطبيق إيراني';
  }

  @override
  String get wn241Bar => 'شريط تطبيقات الصفحة الرئيسية كما في التطبيق الأصلي: كل التطبيقات، المختارة، والوكيل؛ وعدد المختارة يفتح صفحتها.';

  @override
  String get wn241Auto => 'الاختيار التلقائي: تُكتشف التطبيقات الإيرانية وتُختار بلمسة واحدة.';

  @override
  String get wn241Cards => 'أصبح ترتيب البطاقات ودخولها أخف وأصفى في كل التصاميم؛ والنصوص بكلماتها الكاملة.';

  @override
  String get wn241Lag => 'يسير التطبيق أخف: حُذف الاستطلاعات الخاملة وإعادة الرسم التي كانت تسبب التعثر.';

  @override
  String get wn241Engine => 'حُذف قسم المحرك العام؛ ويعمل التطبيق عبر مرحل موزيلا وحده.';

  @override
  String get allTrafficThroughVpn => 'كل حركة بيانات الهاتف تمر عبر VPN.';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'عندما تحجب شبكتك Mozilla، يمر الاتصال عبر WARP من Cloudflare.';

  @override
  String get warpUnavailable => 'WARP غير مضمّن في هذا الإصدار.';

  @override
  String get warpServer => 'خادم WARP';

  @override
  String get warpSitesSee => 'ما تراه المواقع';

  @override
  String get warpLog => 'سجل WARP';

  @override
  String get warpHelped => 'متصل عبر WARP';

  @override
  String get warpNetwork => 'شبكتك';

  @override
  String get warpTest => 'اختبار WARP';

  @override
  String get warpTesting => 'جارٍ الاختبار…';

  @override
  String get warpTestFailed => 'لم ينجح';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'مخرج WARP نفسه';

  @override
  String get warpLogCopy => 'نسخ السجل';

  @override
  String get warpLogClear => 'مسح السجل';

  @override
  String get warpPath => 'مسار الاتصال';

  @override
  String get warpOnlyWarnTitle => 'استخدام WARP فقط؟';

  @override
  String get warpOnlyWarn =>
      'لن يُستخدم Mozilla، وستمر كل الاتصالات عبر WARP. هل أنت متأكد؟';

  @override
  String get warpOnlyConfirm => 'تشغيل';

  @override
  String get failWarp => 'يبحث WARP عن طريق للاتصال. يرجى الانتظار.';

  @override
  String get upstreamProxyTest => 'اختبار';

  @override
  String get upstreamProxyWorks => 'البروكسي يعمل';

  @override
  String get upstreamProxyNoAnswer =>
      'لم يصل أي رد عبر هذا البروكسي. تحقق من العنوان والمنفذ وبيانات الدخول.';

  @override
  String get warpMode => 'وضع WARP';

  @override
  String get warpModeAuto => 'تلقائي';

  @override
  String get warpModeAutoHint =>
      'يتصل بـ Mozilla مباشرة أولا، وعبر WARP إذا فشل ذلك.';

  @override
  String get warpModeAlways => 'دائما عبر WARP';

  @override
  String get warpModeAlwaysHint => 'يمر الاتصال بـ Mozilla دائما عبر WARP.';

  @override
  String get warpModeOnly => 'WARP فقط';

  @override
  String get warpModeOnlyHint => 'يتم تجاوز Mozilla ويمر كل شيء عبر WARP.';

  @override
  String get warpModeOff => 'متوقف';

  @override
  String get warpModeOffHint => 'لا يُستخدم WARP.';

  @override
  String get failWarpGaveUp => 'تعذّر اتصال WARP. حاول مرة أخرى.';

  @override
  String get resetSettings => 'إعادة ضبط الإعدادات';

  @override
  String get resetSettingsText =>
      'هل أنت متأكد أنك تريد العودة إلى الإعدادات الافتراضية؟';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get resetSettingsDone => 'أُعيد ضبط الإعدادات';

  @override

  @override

  @override
  String get profileTitle => 'ملف تعريف الاتصال';

  @override
  String get profileCustom => 'مخصص';

  @override
  String get profileStandard => 'قياسي';

  @override
  String get profileStandardHint => 'الإعدادات الافتراضية للتطبيق — كل شيء متوازن';

  @override
  String get profileGaming => 'الألعاب';

  @override
  String get profileGamingHint => 'التأخير الحي في الصفحة الرئيسية وفحص أحدث وترك الشاشة مضاءة';

  @override
  String get profileStability => 'أقصى ثبات';

  @override
  String get profileStabilityHint => 'يعود النفق للاتصال وحده وتبقى الفحوصات حديثة';

  @override
  String get profileSaver => 'موفر البطارية';

  @override
  String get profileSaverHint => 'تخف الحركات والنبضات فتدوم البطارية أطول';

  @override
  String get urSectionNotifications => 'الإشعارات والاستجابة';

  @override
  String get urSectionSession => 'الجلسة';

  @override

  @override
  String get wn243Profiles => 'ملفات الاتصال الجاهزة: قياسي، الألعاب، أقصى ثبات وموفر البطارية — كل حزمة بضغطة واحدة من الإعدادات';

  @override

  @override
  String get wn243UrSections => 'ترتيب الإعدادات: توزّع المفاتيح العامة على أقسامها — الإشعارات والاستجابة، الجلسة — وينضم إعادة الاتصال إلى الحماية والفحص إلى التطبيق';

  @override
  String get wn244Pause => 'إيقاف النفق مؤقتًا: 15 دقيقة أو 30 أو ساعة — يُغلق الاتصال ويعود وحده عند انتهاء المدة، وإعادة التشغيل لا تلغي الإيقاف';

  @override
  String get wn244HeadsUp => 'تنبيه حد البيانات: سطر هادئ واحد عندما تتجاوز الجلسة 85% من حدّها — يبقى وقت للقرار';

  @override
  String get wn244Map => 'الدولة المختارة على الخريطة تُقرأ بخطّها الحدودي وحده — أُزيل العلم وتتنفس هالة ناعمة بلون الحالة تحت الخط';

  @override
  String get wn244Arrival => 'ضوء الاتصال: كلمة الانتقال تحمل بريقًا متحركًا، والاتصال المؤكد يتمدد حلقةً من الكبسولة، وبطاقات الصفحة الرئيسية ترد على الضغطة بنابض';

  @override
  String get wn244Look => 'المظهر «التعبيري» تقاعد: كان يعيد لغة Material You لتصميم pixel، ومن كان يلبسه يلبس pixel الآن';

}
