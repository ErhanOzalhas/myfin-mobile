// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'MyFin';

  @override
  String get home => 'Ana Sayfa';

  @override
  String get portfolio => 'Portföy';

  @override
  String get transaction => 'İşlem';

  @override
  String get settings => 'Ayarlar';

  @override
  String get closeTransactionMenu => 'İşlem menüsünü kapat';

  @override
  String get account => 'Hesap';

  @override
  String get preferences => 'Tercihler';

  @override
  String get securityAndPrivacy => 'Güvenlik ve gizlilik';

  @override
  String get myFinUser => 'MyFin kullanıcısı';

  @override
  String get emailNotConnected => 'E-posta bağlı değil';

  @override
  String get viewAndEditProfile => 'Profili görüntüle ve düzenle';

  @override
  String get portfolioProfiles => 'Portföy profilleri';

  @override
  String activeProfile(String name) {
    return 'Aktif: $name';
  }

  @override
  String get activeProfileLabel => 'Aktif profil:';

  @override
  String get personal => 'Kişisel';

  @override
  String get primaryCurrency => 'Ana para birimi';

  @override
  String get primaryCurrencyDescription =>
      'Yeni özet ve raporlarda kullanılacak tercih.';

  @override
  String get loading => 'Yükleniyor...';

  @override
  String get notifications => 'Bildirimler';

  @override
  String get checkingPermission => 'İzin kontrol ediliyor...';

  @override
  String get allowPriceAlertNotifications => 'Fiyat alarmları için izin ver';

  @override
  String get notificationPermissionGranted =>
      'Bildirim izni açık. Fiyat alarmları bildirim gönderebilir.';

  @override
  String get notificationPermissionDenied =>
      'Bildirim izni verilmedi. İzni cihaz ayarlarından açabilirsin.';

  @override
  String get appearance => 'Görünüm';

  @override
  String get premiumLightTheme => 'Premium açık tema';

  @override
  String get language => 'Dil';

  @override
  String get languageDescription => 'Uygulama dilini seç';

  @override
  String get systemLanguage => 'Sistem dili';

  @override
  String get turkish => 'Türkçe';

  @override
  String get english => 'English';

  @override
  String get german => 'Deutsch';

  @override
  String get french => 'Français';

  @override
  String get spanish => 'Español';

  @override
  String get changePassword => 'Şifremi yenile';

  @override
  String get sendSecureLink => 'E-postana güvenli bağlantı gönder';

  @override
  String get passwordReset => 'Şifre yenileme';

  @override
  String sendPasswordResetQuestion(String email) {
    return '$email adresine şifre yenileme bağlantısı gönderilsin mi?';
  }

  @override
  String get cancel => 'Vazgeç';

  @override
  String get send => 'Gönder';

  @override
  String get passwordResetSent => 'Şifre yenileme e-postası gönderildi.';

  @override
  String emailCouldNotBeSent(String error) {
    return 'E-posta gönderilemedi: $error';
  }

  @override
  String get privacySummary => 'Gizlilik özeti';

  @override
  String get privacySummarySubtitle => 'Verilerinin nasıl kullanıldığını gör';

  @override
  String get privacySummaryBody =>
      'Portföy ve işlem verilerin hesabına bağlı olarak saklanır. Fiyat alarmları bu cihazda tutulur. MyFin Intelligence verileri yalnızca talep ettiğin analizleri oluşturmak için kullanır.';

  @override
  String get privacyPolicy => 'Gizlilik Politikası';

  @override
  String get termsOfService => 'Kullanıcı Sözleşmesi';

  @override
  String get ok => 'Tamam';

  @override
  String get deleteAccount => 'Hesabı sil';

  @override
  String get deleteAccountSoon => 'Güvenli veri silme altyapısıyla yakında';

  @override
  String get intelligenceSubtitle => 'AI analiz ve sohbet merkezi';

  @override
  String get aboutApp => 'Uygulama hakkında';

  @override
  String get signOut => 'Çıkış Yap';

  @override
  String get signOutQuestion => 'Çıkış yapılsın mı?';

  @override
  String get signOutDescription => 'Bu cihazdaki oturumun kapatılacak.';

  @override
  String get tryCurrency => 'Türk Lirası';

  @override
  String get usdCurrency => 'ABD Doları';

  @override
  String get eurCurrency => 'Euro';

  @override
  String get loginSubtitle => 'Hesabına giriş yap';

  @override
  String get email => 'E-posta';

  @override
  String get password => 'Şifre';

  @override
  String get forgotPassword => 'Şifremi unuttum';

  @override
  String get login => 'Giriş Yap';

  @override
  String get registerPrompt => 'Hesabın yok mu? Kayıt ol';

  @override
  String get fillEmailAndPassword =>
      'Lütfen e-posta ve şifre alanlarını doldurun.';

  @override
  String get emailNotVerified =>
      'E-posta adresin henüz doğrulanmamış. Doğrulama bağlantısını yeniden gönderdik; gelen kutunu ve spam klasörünü kontrol et.';

  @override
  String get verificationMayBeDelayed =>
      'Bağlantı birkaç dakika gecikebilir. Doğruladıktan sonra yeniden giriş yapabilirsin.';

  @override
  String get unexpectedLoginError =>
      'Giriş yapılırken beklenmeyen bir hata oluştu.';

  @override
  String get invalidEmail => 'E-posta adresi geçerli değil.';

  @override
  String get userDisabled => 'Bu kullanıcı hesabı devre dışı bırakılmış.';

  @override
  String get wrongCredentials =>
      'E-posta veya şifre hatalı. Şifreni unuttuysan aşağıdaki bağlantıyı kullanabilirsin.';

  @override
  String get tooManyAttempts =>
      'Çok fazla deneme yapıldı. Biraz bekleyip tekrar dene.';

  @override
  String get networkError => 'İnternet bağlantısı kurulamadı.';

  @override
  String loginFailed(Object error) {
    return 'Giriş başarısız: $error';
  }

  @override
  String get joinMyFin => 'MyFin’e Katıl';

  @override
  String get registerSubtitle =>
      'Finansal geleceğini tek yerde yönetmeye başla';

  @override
  String get fullName => 'Ad soyad';

  @override
  String get repeatPassword => 'Şifre tekrar';

  @override
  String get fillAllFields => 'Lütfen tüm alanları doldurun.';

  @override
  String get passwordsDoNotMatch => 'Şifreler aynı değil.';

  @override
  String get passwordMinLength => 'Şifre en az 6 karakter olmalı.';

  @override
  String accountCreated(Object email) {
    return 'Hesabın oluşturuldu. $email adresine gönderdiğimiz bağlantıyla hesabını doğrula. E-posta görünmüyorsa Spam veya Gereksiz klasörünü de kontrol et.';
  }

  @override
  String get unexpectedRegisterError =>
      'Kayıt oluşturulurken beklenmeyen bir hata oluştu.';

  @override
  String get emailAlreadyInUse => 'Bu e-posta adresi zaten kayıtlı.';

  @override
  String get weakPassword => 'Şifre çok zayıf.';

  @override
  String registerFailed(Object error) {
    return 'Kayıt başarısız: $error';
  }

  @override
  String get register => 'Kayıt Ol';

  @override
  String get backToLogin => 'Giriş ekranına dön';

  @override
  String get resetYourPassword => 'Şifreni Yenile';

  @override
  String get resetPasswordSubtitle =>
      'Hesabına yeniden erişmen için bağlantı gönderelim';

  @override
  String get enterValidEmail => 'Geçerli bir e-posta adresi yaz.';

  @override
  String get resetLinkSent =>
      'Şifre yenileme bağlantısı gönderildi. Gelen kutunu ve spam klasörünü kontrol et.';

  @override
  String get tooManyRequests =>
      'Çok fazla istek gönderildi. Biraz bekleyip tekrar dene.';

  @override
  String get resetLinkFailed =>
      'Bağlantı gönderilemedi. E-posta adresini kontrol et.';

  @override
  String get sendResetLink => 'Yenileme Bağlantısı Gönder';

  @override
  String get smartInvestmentTracking => 'Akıllı yatırım takibi';

  @override
  String get portfolioSummary => 'Portföy Özeti';

  @override
  String get totalPortfolio => 'Toplam Portföy';

  @override
  String costWithValue(Object value) {
    return 'Maliyet: $value';
  }

  @override
  String get financialAssets => 'Finansal Varlıklar';

  @override
  String get cashManagement => 'Nakit yönetimi';

  @override
  String get investments => 'Yatırımlar';

  @override
  String get tryCash => 'TL Nakit';

  @override
  String get totalAssets => 'Toplam Varlık';

  @override
  String get currentValue => 'Güncel değer';

  @override
  String get investmentAndCash => 'Yatırım + nakit';

  @override
  String get askMyFinAi => 'MyFin AI’ye Sor';

  @override
  String get talkAboutPortfolioOrMarket =>
      'Portföyün veya piyasa hakkında konuş';

  @override
  String get aiPoweredPortfolioCenter => 'AI destekli portföy merkezi';

  @override
  String get quickPerformance => 'Hızlı Performans';

  @override
  String get detail => 'Detay';

  @override
  String get lastSevenDaysPerformance => 'Son 7 Gün Performansı';

  @override
  String get trend => 'Trend';

  @override
  String get portfolioDistribution => 'Portföy Dağılımı';

  @override
  String get portfolioPulse => 'Portföy Nabzı';

  @override
  String get smartInsights => 'Akıllı İçgörüler';

  @override
  String get watchlist => 'Takip Listesi';

  @override
  String get watch => 'İzle';

  @override
  String get transactions => 'İşlemler';

  @override
  String get all => 'Tümü';

  @override
  String get newItem => 'Yeni';

  @override
  String get market => 'Piyasa';

  @override
  String get history => 'Geçmiş';

  @override
  String get best => 'En İyi';

  @override
  String get weakest => 'En Zayıf';

  @override
  String get noData => 'Veri Yok';

  @override
  String get momentum => 'Momentum';

  @override
  String get risk => 'Risk';

  @override
  String get dailyTrend => 'Günlük Trend';

  @override
  String get positive => 'Pozitif';

  @override
  String get low => 'Düşük';

  @override
  String get waiting => 'Bekleniyor';

  @override
  String get distributionNoData => 'Dağılım için veri yok';

  @override
  String get distributionNoDataDescription =>
      'Dağılımı görmek için portföyüne varlık ekle.';

  @override
  String get portfolioPulseWaiting => 'Portföy nabzı beklemede';

  @override
  String get portfolioPulseWaitingDescription =>
      'Portföy dengesi analizi için varlık ekle.';

  @override
  String get smartInsightsWaiting => 'Akıllı içgörü beklemede';

  @override
  String get smartInsightsWaitingDescription =>
      'Portföy verileri oluştuğunda içgörüler burada görünecek.';

  @override
  String get portfolioBalanceStrong => 'Portföy dengesi güçlü';

  @override
  String get portfolioBalanceWatch => 'Portföy dengesi izlenmeli';

  @override
  String get highRiskConcentration => 'Risk yoğunluğu yüksek';

  @override
  String get other => 'Diğer';

  @override
  String get aiPositiveOutlook => 'AI görünümü pozitif';

  @override
  String get aiAttentionAlert => 'AI dikkat uyarısı';

  @override
  String get aiBalancedOutlook => 'AI görünümü dengeli';

  @override
  String get newTransaction => 'Yeni İşlem';

  @override
  String get transactionHistory => 'İşlem Geçmişi';

  @override
  String get priceAlert => 'Fiyat Alarmı';

  @override
  String get liveMarket => 'Canlı Piyasa';

  @override
  String get profitLoss => 'Kâr / Zarar';

  @override
  String get cost => 'Maliyet';

  @override
  String get diversity => 'Çeşitlilik';

  @override
  String get sector => 'Sektör';

  @override
  String get currency => 'Para birimi';

  @override
  String get gold => 'Altın';

  @override
  String get stock => 'Hisse';

  @override
  String get foreignCurrency => 'Döviz';

  @override
  String get crypto => 'Kripto';

  @override
  String get current => 'Güncel';

  @override
  String get reportCreate => 'Rapor oluştur';

  @override
  String get searchAsset => 'Varlık ara...';

  @override
  String get myFinUserFallback => 'MyFin kullanıcısı';

  @override
  String get notSignedIn => 'Giriş yapılmadı';

  @override
  String get guestUser => 'Misafir kullanıcı';

  @override
  String get myAccountSettings => 'Hesap ayarlarım';

  @override
  String get signIn => 'Giriş yap';

  @override
  String get portfolioEmpty => 'Portföy boş.';

  @override
  String get refresh => 'Yenile';

  @override
  String get performanceHistoryBuilding =>
      'Gerçek performans geçmişi oluşturuluyor.';

  @override
  String get distributionWaiting => 'Dağılım verisi bekleniyor.';

  @override
  String assetCountDistributionTracked(Object count) {
    return '$count varlık • Dağılım izleniyor';
  }

  @override
  String get fund => 'Fon';

  @override
  String get index => 'Endeks';

  @override
  String get commodity => 'Emtia';

  @override
  String get trendChartWaiting => 'Trend grafiği beklemede';

  @override
  String get trendChartWaitingDescription =>
      'Portföye varlık eklediğinde 7 günlük performans geçmişi oluşacak.';

  @override
  String get historyBuilding => 'Geçmiş oluşturuluyor';

  @override
  String get directionPositive => 'Gidişat olumlu';

  @override
  String get directionWeakening => 'Gidişat zayıflıyor';

  @override
  String get actualSevenDayCloses => 'Son 7 günün gerçek portföy kapanışları.';

  @override
  String get firstDailyCloseSaved => 'İlk günlük kapanış kaydedildi.';

  @override
  String dominantControlledStrong(Object category) {
    return '$category ağırlığı kontrol altında. Genel AI görünümü güçlü.';
  }

  @override
  String dominantPercentWatch(Object category, Object percent) {
    return '$category ağırlığı %$percent seviyesinde. Dağılımı düzenli takip et.';
  }

  @override
  String get portfolioWatchBalanced =>
      'Portföy genel olarak izlenebilir seviyede. Yeni alımlarda dengeyi koru.';

  @override
  String dominantCategoryHigh(Object category) {
    return '$category portföyde baskın. Yeni alımlarda çeşitlendirme düşünebilirsin.';
  }

  @override
  String get portfolioRiskSignalHigh =>
      'Portföyde risk sinyali yüksek. Dağılımı ve pozisyon büyüklüklerini gözden geçir.';

  @override
  String aiEvidence(
    Object category,
    Object count,
    Object percent,
    Object score,
  ) {
    return '$category %$percent • $count varlık • AI skoru $score';
  }

  @override
  String actionReduceConcentration(Object category, Object percent) {
    return '$category ağırlığı %$percent seviyesinde. Yeni eklemelerde dengeyi artırmayı düşün.';
  }

  @override
  String get actionKeepDiversification =>
      'Dağılım dengeli görünüyor. Mevcut çeşitlendirmeyi koruyarak izlemeye devam et.';

  @override
  String get actionReviewProfitTargets =>
      'Kâr bölgesi güçlü. En çok yükselen varlıkları ve hedef kâr seviyelerini gözden geçir.';

  @override
  String get actionReviewLossRisk =>
      'Zarar baskısı oluşmuş. Ortalama maliyet, stop seviyesi ve pozisyon büyüklüğünü yeniden kontrol et.';

  @override
  String get actionWaitForDirection =>
      'Performans nötr bölgede. Ani karar yerine piyasa yönünü birkaç gün daha izle.';

  @override
  String get actionAddAlternatives =>
      'Portföyde az sayıda varlık var. Takip listesine yeni alternatifler eklemek riski azaltabilir.';

  @override
  String actionCompareWeekly(Object count) {
    return '$count varlık izleniyor. Haftalık performans grafiğiyle gidişat değişimini karşılaştır.';
  }

  @override
  String get strong => 'Güçlü';

  @override
  String get attention => 'Dikkat';

  @override
  String get balanced => 'Dengeli';

  @override
  String get aiHealthyMessage =>
      'Portföy hem performans hem dağılım açısından sağlıklı sinyal üretiyor.';

  @override
  String aiConcentrationMessage(Object category) {
    return '$category tarafındaki yoğunluk ve performans birlikte izlenmeli.';
  }

  @override
  String get aiBalancedMessage =>
      'Portföyde net bir alarm yok; takip ve dağılım kontrolü yeterli görünüyor.';

  @override
  String get addFirstAssetForAnalysis =>
      'İlk varlığını eklediğinde MyFin portföyünü analiz etmeye başlayacak.';

  @override
  String get portfolioConcentrationHighSummary =>
      'Portföy konsantrasyonu yüksek. Çeşitlendirme tarafında iyileştirme alanı var.';

  @override
  String get portfolioHealthySummary =>
      'Portföy dengesi sağlıklı görünüyor. Risk dağılımı kontrol altında.';

  @override
  String get portfolioMediumSummary =>
      'Portföy dengesi orta seviyede. Ana yoğunlukları takip etmek faydalı olur.';

  @override
  String get todayFocusReduceConcentration =>
      'Bugünün odağı: Yoğunluğu dengele';

  @override
  String get todayFocusKeepBalance => 'Bugünün odağı: Dengeni koru';

  @override
  String get largestShare => 'En büyük pay';

  @override
  String get whatsOnYourMind => 'Aklındaki Ne?';

  @override
  String get riskAnalysis => 'Risk analizi';

  @override
  String get reviewDistribution => 'Dağılımı incele';

  @override
  String get marketAgenda => 'Piyasa gündemi';

  @override
  String get balancePlan => 'Denge planı';

  @override
  String get riskAnalysisQuestion =>
      'Portföyümdeki en önemli riskleri ve azaltmak için atabileceğim 3 adımı açıklar mısın?';

  @override
  String get distributionQuestion =>
      'Portföy dağılımımı incele; yoğunlaşan alanları ve dengelemek için alternatifleri anlat.';

  @override
  String get marketAgendaQuestion =>
      'Bugünün piyasa gündemini ve portföyümü etkileyebilecek önemli gelişmeleri özetler misin?';

  @override
  String get balancePlanQuestion =>
      'Portföyümdeki bozuk dağılımı iyileştirmek için öncelik sırasına göre kısa bir denge planı hazırlar mısın?';

  @override
  String get addFavoriteFromLiveMarket =>
      'Canlı Piyasa ekranından favori varlık ekleyebilirsin.';

  @override
  String get recentTransactionsError =>
      'Son işlemler alınırken bir sorun oluştu.';

  @override
  String get noTransactionsYet => 'Henüz işlem yok';

  @override
  String get noTransactionsDescription =>
      'Alış veya satış işlemi eklediğinde burada görünecek.';

  @override
  String unitsWithDate(Object date, Object quantity) {
    return '$quantity adet • $date';
  }

  @override
  String get buy => 'Alış';

  @override
  String get sell => 'Satış';

  @override
  String confidencePercent(Object percent) {
    return 'Güven %$percent';
  }

  @override
  String get myAssets => 'Varlıklarım';

  @override
  String get asset => 'Varlık';

  @override
  String get assets => 'Varlıklar';

  @override
  String get portfolioAssets => 'Portföy Varlıkları';

  @override
  String get pdfReport => 'PDF Raporu';

  @override
  String get excelReport => 'Excel Raporu';

  @override
  String get reportDataWaiting => 'Rapor için portföy verisi bekleniyor.';

  @override
  String get reportCouldNotBeCreated => 'Rapor oluşturulamadı.';

  @override
  String get portfolioLoadError => 'Portföy verisi alınırken bir hata oluştu.';

  @override
  String get clear => 'Temizle';

  @override
  String get clearSearch => 'Aramayı temizle';

  @override
  String get sort => 'Sırala';

  @override
  String get selectSort => 'Sıralama seç';

  @override
  String get assetsTitle => 'Varlıklar';

  @override
  String get allAssets => 'Tüm Varlıklar';

  @override
  String get noMatchingAssets => 'Aramana uygun varlık bulunamadı.';

  @override
  String get noPortfolioAssets => 'Henüz portföy varlığı yok.';

  @override
  String get noAssetsInCategory => 'Bu kategoride varlık bulunamadı.';

  @override
  String get quantity => 'Miktar';

  @override
  String get livePrice => 'Canlı fiyat';

  @override
  String get assetDetails => 'Varlık Detayları';

  @override
  String get category => 'Kategori';

  @override
  String get purchaseDate => 'Alış tarihi';

  @override
  String get unitCost => 'Birim maliyet';

  @override
  String get totalCost => 'Toplam maliyet';

  @override
  String get paymentSource => 'Ödeme kaynağı';

  @override
  String get tryCashSource => 'TL Nakit';

  @override
  String get externalSource => 'Dış Kaynak';

  @override
  String get unspecified => 'Belirtilmemiş';

  @override
  String get viewTransactionHistory => 'İşlem geçmişini görüntüle';

  @override
  String get dateUnavailable => 'Tarih bilgisi yok';

  @override
  String get marketOpen => 'Piyasa açık';

  @override
  String get marketClosed => 'Piyasa kapalı';

  @override
  String get preMarket => 'Seans öncesi';

  @override
  String get afterHours => 'Seans sonrası';

  @override
  String get alwaysOpen => '7/24 açık';

  @override
  String get marketStatusUnknown => 'Piyasa durumu bilinmiyor';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get lastUpdate => 'Son güncelleme';

  @override
  String get cashTitle => 'TL Nakit';

  @override
  String get availableCash => 'Kullanılabilir TL Nakit';

  @override
  String get cashDescription =>
      'Yatırım performansından ayrı, toplam finansal varlığa dahildir.';

  @override
  String get addMoney => 'Para Ekle';

  @override
  String get withdrawMoney => 'Para Çek';

  @override
  String get cashMovements => 'Nakit Hareketleri';

  @override
  String get deposit => 'Para Ekleme';

  @override
  String get withdrawal => 'Para Çekme';

  @override
  String get assetPurchase => 'Varlık Alımı';

  @override
  String get assetSale => 'Varlık Satışı';

  @override
  String get balanceAdjustment => 'Bakiye Düzeltme';

  @override
  String get edit => 'Düzenle';

  @override
  String get delete => 'Sil';

  @override
  String get saveChanges => 'Değişiklikleri Kaydet';

  @override
  String get enterValidAmount => 'Geçerli bir tutar girin.';

  @override
  String get movementActions => 'Hareket işlemleri';

  @override
  String get deleteCashMovement => 'Nakit hareketini sil';

  @override
  String get deleteCashMovementQuestion =>
      'Bu nakit hareketi silinsin mi? Bakiye yeniden hesaplanacaktır.';

  @override
  String get cashMovementEdited => 'Düzenlendi';

  @override
  String get editCashMovement => 'Nakit Hareketini Düzenle';

  @override
  String get addTryCash => 'TL Nakit Ekle';

  @override
  String get withdrawTryCash => 'TL Nakit Çek';

  @override
  String get amount => 'Tutar';

  @override
  String get optionalNote => 'Not (isteğe bağlı)';

  @override
  String get addToBalance => 'Bakiyeye Ekle';

  @override
  String get withdrawFromBalance => 'Bakiyeden Çek';

  @override
  String get noCashMovements =>
      'Henüz nakit hareketi yok. İlk TL bakiyenizi “Para Ekle” ile oluşturabilirsiniz.';

  @override
  String get mixed => 'Karma';

  @override
  String get liveMarketDataLoading => 'Canlı piyasa verisi alınıyor...';

  @override
  String get livePriceUnavailable =>
      'Bu varlık için canlı fiyat henüz alınamadı.';

  @override
  String get currencyMismatch =>
      'Maliyet ve canlı fiyat farklı para birimlerinde.';

  @override
  String get priceLoading => 'Fiyat alınıyor...';

  @override
  String get noLivePrice => 'Canlı fiyat yok';

  @override
  String get sevenDays => '7 Gün';

  @override
  String get oneMonth => '1 Ay';

  @override
  String get threeMonths => '3 Ay';

  @override
  String get sixMonths => '6 Ay';

  @override
  String get custom => 'Özel';

  @override
  String get dateRange => 'Tarih Aralığı Seç';

  @override
  String get start => 'Başlangıç';

  @override
  String get end => 'Bitiş';

  @override
  String get notSelected => 'Seçilmedi';

  @override
  String get applyDateRange => 'Tarih Aralığını Uygula';

  @override
  String transactionRecordsFound(Object count) {
    return '$count işlem kaydı bulundu.';
  }

  @override
  String get noTransactionRecords => 'İşlem kaydı bulunamadı.';

  @override
  String get view => 'Görüntüle';

  @override
  String get transactionAmount => 'İşlem Tutarı';

  @override
  String get unitPrice => 'Birim Fiyat';

  @override
  String get transactionDate => 'İşlem Tarihi';

  @override
  String get transactionType => 'İşlem Türü';

  @override
  String get note => 'Not';

  @override
  String get editTransaction => 'İşlemi Düzenle';

  @override
  String get deleteTransaction => 'İşlemi Sil';

  @override
  String get deleteTransactionQuestion =>
      'Bu işlem kalıcı olarak silinecek. Devam etmek istiyor musunuz?';

  @override
  String get transactionDeleted => 'İşlem silindi.';

  @override
  String get changeHistory => 'Değişiklik Geçmişi';

  @override
  String get lastEdit => 'Son düzenleme';

  @override
  String get editedWithoutHistory =>
      'Bu işlem düzenlendi. Önceki değişiklik ayrıntısı kaydedilmemiş.';

  @override
  String get previousTransactionVersion => 'İşlemin Önceki Hali';

  @override
  String get newTransactionVersion => 'İşlemin Yeni Hali';

  @override
  String get transactionDetail => 'İşlem Detayı';

  @override
  String get myPortfolio => 'Portföyüm';

  @override
  String get assetSearchLabel => 'Varlık ara';

  @override
  String get assetSearchHint => 'Örn: ASELS, USD, Altın...';

  @override
  String get clearAsset => 'Varlığı temizle';

  @override
  String get requiredField => 'Bu alan zorunlu.';

  @override
  String get enterValidNumber => 'Geçerli bir sayı gir.';

  @override
  String get salesProceeds => 'Satış geliri';

  @override
  String get transferToTryCash => 'TL Nakde Aktar';

  @override
  String get outsidePortfolio => 'Portföy Dışına';

  @override
  String get currentTryCash => 'Güncel TL nakit';

  @override
  String get insufficient => 'Yetersiz';

  @override
  String get afterTransaction => 'Sonra';

  @override
  String get externalSourceNoCashImpact =>
      'Dış kaynak seçildi; TL nakit etkilenmez.';

  @override
  String get calculatingTryEquivalent =>
      'Güncel kurla TL karşılığı hesaplanıyor…';

  @override
  String get approximateCashDeduction => 'TL nakitten düşecek yaklaşık tutar';

  @override
  String get addNoteHint => 'Not ekleyin...';

  @override
  String get saving => 'Kaydediliyor...';

  @override
  String get transactionSaved => 'İşlem kaydedildi';

  @override
  String get saveTransaction => 'Yeni İşlemi Kaydet';

  @override
  String get transactionCouldNotBeSaved => 'İşlem kaydedilemedi';

  @override
  String get selectTransactionDate => 'İşlem Tarihi Seç';

  @override
  String get applyDate => 'Tarihi Uygula';

  @override
  String get priceAlerts => 'Fiyat Alarmları';

  @override
  String get deleteAlertQuestion => 'Alarm silinsin mi?';

  @override
  String get deleteAlertDescription => 'Bu varlığın fiyat alarmı kaldırılacak.';

  @override
  String get checkPricesNow => 'Fiyatları şimdi kontrol et';

  @override
  String get noPriceAlerts => 'Henüz fiyat alarmın yok';

  @override
  String get noPriceAlertsDescription =>
      'Bir varlık seçip üst ve alt fiyat seviyeleri için ayrı alarmlar oluşturabilirsin.';

  @override
  String get addFirstAlert => 'İlk Alarmı Ekle';

  @override
  String get myAlerts => 'Alarmlarım';

  @override
  String get alertCheckingInfo =>
      'Alarmlar uygulama açıldığında ve fiyatlar yenilendiğinde kontrol edilir. Kesintisiz arka plan takibi ileride sunucu bildirimiyle etkinleştirilecek.';

  @override
  String get addAlert => 'Alarm Ekle';

  @override
  String get priceTracking => 'Fiyat Takibi';

  @override
  String get activeAlerts => 'aktif';

  @override
  String get totalAlerts => 'toplam alarm';

  @override
  String get aboveTarget => 'Üstüne çıkarsa';

  @override
  String get belowTarget => 'Altına inerse';

  @override
  String get once => 'Tek seferlik';

  @override
  String get everyThresholdCrossing => 'Her yeni eşik geçişinde';

  @override
  String get deleteAlert => 'Alarmı sil';

  @override
  String get newPriceAlert => 'Yeni Fiyat Alarmı';

  @override
  String get selectAssetFromList => 'Listeden bir varlık seç.';

  @override
  String get checkAssetAndTargetPrice =>
      'Varlık ve hedef fiyat alanlarını kontrol et.';

  @override
  String get alertCouldNotBeSaved => 'Alarm kaydedilemedi';

  @override
  String get livePriceLoading => 'Canlı fiyat alınıyor...';

  @override
  String get manualTargetPrice =>
      'Canlı fiyat alınamadı; hedefi elle girebilirsin.';

  @override
  String get currentPrice => 'Güncel fiyat';

  @override
  String get targetPrice => 'Hedef fiyat';

  @override
  String get enterValidTargetPrice => 'Geçerli bir hedef fiyat gir.';

  @override
  String get notificationFrequency => 'Bildirim sıklığı';

  @override
  String get notifyOnceAndDisable => 'Bir kez bildir ve alarmı kapat';

  @override
  String get notifyEveryCrossing => 'Her yeni eşik geçişinde bildir';

  @override
  String get saveAlert => 'Alarmı Kaydet';

  @override
  String get categories => 'kategori';

  @override
  String get totalCategoryValue => 'Toplam kategori değeri';

  @override
  String get quantityDescending => 'Adet ↓: Azalan';

  @override
  String get quantityAscending => 'Adet ↑: Yükselen';

  @override
  String get costDescending => 'Maliyet ↓: Azalan';

  @override
  String get costAscending => 'Maliyet ↑: Yükselen';

  @override
  String get liveData => 'Canlı veri';

  @override
  String get catalogReady => 'Katalog hazır';

  @override
  String get comingSoon => 'Yakında';

  @override
  String get marketsMoving => 'Piyasalar hareket halinde';

  @override
  String get marketInformationNotice =>
      'Bu ekran bilgilendirme amaçlıdır. Daha fazla yatırım aracı bulmak ve işlem eklemek için İşlem ekranındaki aramayı kullanabilirsiniz.';

  @override
  String get dataUpdating => 'Veriler güncelleniyor';

  @override
  String get refreshMarket => 'Piyasayı yenile';

  @override
  String get favorites => 'Favoriler';

  @override
  String get usa => 'ABD';

  @override
  String get metal => 'Metal';

  @override
  String get removeFromFavorites => 'Favorilerden çıkar';

  @override
  String get addToFavorites => 'Favorilere ekle';

  @override
  String get portfolioAiScore => 'Portföy AI Skoru';

  @override
  String get attentionRequired => 'Dikkat Gerekli';

  @override
  String get good => 'İyi';

  @override
  String get stable => 'Stabil';

  @override
  String get aiStrongMessage => 'AI bugün portföyünü güçlü buluyor.';

  @override
  String get aiImprovementMessage =>
      'AI portföyünde iyileştirilebilecek alanlar görüyor.';

  @override
  String get aiRiskMessage =>
      'AI portföyünde dikkat edilmesi gereken riskler görüyor.';

  @override
  String get reviewPortfolioTogether => 'Portföyünü birlikte değerlendirelim';

  @override
  String get distributionBalance => 'Dağılım Dengesi';

  @override
  String get askAiToBalancePortfolio =>
      'Portföyünü dengelemek için MyFin AI’ye sor';

  @override
  String get reduceConcentrationQuestion => 'Yoğunluğu nasıl azaltabilirim?';

  @override
  String get balancedDistributionQuestion => 'Daha dengeli dağılım nasıl olur?';

  @override
  String get searchResults => 'Arama Sonuçları';

  @override
  String get minimumTwoCharacters => 'Aramak için en az 2 harf yazın.';

  @override
  String get noAssetsToDisplay => 'Bu bölümde gösterilecek varlık bulunamadı.';

  @override
  String get marketMood => 'Market Mood';

  @override
  String get marketRiskAppetite => 'Küresel ve yerel piyasa risk iştahı';

  @override
  String get marketIndicatorsLoading => 'Piyasa göstergeleri yükleniyor...';

  @override
  String get marketBreadth => 'Piyasa genişliği';

  @override
  String get dataConfidence => 'Veri güveni';

  @override
  String get coverage => 'Kapsam';

  @override
  String indicatorCount(int count) {
    return '$count gösterge';
  }

  @override
  String get featuredIndicators => 'Öne çıkan göstergeler';

  @override
  String get limitedDataNotice =>
      'Veri kapsamı sınırlı; sonuç ön değerlendirme niteliğindedir.';

  @override
  String get marketMoodMethod =>
      'BIST, küresel endeksler, kripto, altın ve kur sinyallerinden hesaplanır.';

  @override
  String get aiDecision => 'AI Kararı';

  @override
  String get strengths => 'Güçlü Yönler';

  @override
  String get riskLevel => 'Risk Seviyesi';

  @override
  String get investmentStyle => 'Yatırım Stili';

  @override
  String get aiTimeline => 'AI Zaman Çizelgesi';

  @override
  String get noTimelineData => 'Henüz zaman çizelgesi verisi yok.';

  @override
  String get aiRecommendations => 'AI Önerileri';

  @override
  String get noRecommendations => 'Öneri bulunmuyor.';

  @override
  String get priceUnavailable => 'Fiyat bulunamadı';

  @override
  String get dataUnavailable => 'Veri alınamadı';

  @override
  String get marketDataLoadError => 'Piyasa verileri alınamadı.';

  @override
  String anomalousDataExcluded(String indicators) {
    return '$indicators için anormal günlük veri algılandı; skora dahil edilmedi.';
  }

  @override
  String get strongRiskAppetite => 'Güçlü Risk İştahı';

  @override
  String get riskAppetite => 'Risk İştahı';

  @override
  String get neutral => 'Nötr';

  @override
  String get cautious => 'Temkinli';

  @override
  String get riskOff => 'Riskten Kaçış';

  @override
  String get insufficientData => 'Yetersiz Veri';

  @override
  String get myProfile => 'Profilim';

  @override
  String get emailNotFound => 'E-posta bulunamadı';

  @override
  String get standardMembership => 'Standart üyelik';

  @override
  String get personalInformation => 'Kişisel bilgiler';

  @override
  String get profileUpdated => 'Profil bilgilerin güncellendi.';

  @override
  String get profileUpdateFailed =>
      'Profil güncellenemedi. Lütfen tekrar dene.';

  @override
  String get fullNameTooShort => 'Ad soyad en az 2 karakter olmalı.';

  @override
  String get fullNameTooLong => 'Ad soyad en fazla 60 karakter olabilir.';

  @override
  String get emailIdentityDescription =>
      'E-posta adresi hesap kimliğin olarak kullanılır.';

  @override
  String get newPortfolioProfile => 'Yeni portföy profili';

  @override
  String get editProfile => 'Profili düzenle';

  @override
  String get profileName => 'Profil adı';

  @override
  String get profileNameExample => 'Örn. Eşimin Hesabı';

  @override
  String get icon => 'İkon';

  @override
  String get color => 'Renk';

  @override
  String get lockThisProfile => 'Bu profili kilitle';

  @override
  String get optionalSixDigitPin => 'İsteğe bağlı 6 haneli PIN';

  @override
  String get sixDigitPin => '6 haneli PIN';

  @override
  String get repeatPin => 'PIN’i tekrar girin';

  @override
  String get allowBiometricUnlock => 'Biyometriyle açmaya izin ver';

  @override
  String get pinMustBeSixDigits => 'PIN 6 haneli olmalıdır.';

  @override
  String get pinsDoNotMatch => 'PIN’ler eşleşmiyor.';

  @override
  String get createProfile => 'Profil Oluştur';

  @override
  String get save => 'Kaydet';

  @override
  String get portfolioProfilesDescription =>
      'Her profilin portföyü, nakdi, işlemleri ve analizleri tamamen ayrıdır.';

  @override
  String get defaultProfile => 'Varsayılan profil';

  @override
  String get activeProfileStatus => 'Aktif profil';

  @override
  String get independentPortfolio => 'Bağımsız portföy';

  @override
  String get profileLock => 'Profil Kilidi';

  @override
  String get createNewProfile => 'Yeni Profil Oluştur';

  @override
  String get performanceReport => 'Performans Raporu';

  @override
  String get today => 'Bugün';

  @override
  String get threeDays => '3 Gün';

  @override
  String get sevenDayRange => '7 Gün';

  @override
  String get oneMonthRange => '1 Ay';

  @override
  String get performanceDateRange => 'Performans tarih aralığı';

  @override
  String reportCreateFailed(String error) {
    return 'Rapor oluşturulamadı: $error';
  }

  @override
  String rangePerformance(String range) {
    return '$range performansı';
  }

  @override
  String get actualDailyPortfolioCloses => 'Gerçek günlük portföy kapanışları.';

  @override
  String get totalProfitLoss => 'Toplam Kâr / Zarar';

  @override
  String get returnRate => 'Getiri Oranı';

  @override
  String get netCapitalMovement => 'Net Sermaye Hareketi';

  @override
  String get trackedAssets => 'İzlenen Varlık';

  @override
  String get smartFinanceChat => 'Akıllı finans sohbeti';

  @override
  String get smartFinanceChatDescription =>
      'Portföyünü yorumlat, riskleri gör, piyasa gelişmelerini sadeleştir ve kararlarını daha bilinçli al.';

  @override
  String get scanPortfolioNews => 'Portföy haberlerini tara';

  @override
  String get tapToAsk => 'Sormak için dokun';

  @override
  String get distributionChart => 'Dağılım grafiği';

  @override
  String get profitLossChart => 'Kâr/zarar grafiği';

  @override
  String get askMyFinAiHint => 'MyFin AI’ya sor...';

  @override
  String get profitLossDetail => 'Kâr / Zarar Detayı';

  @override
  String get portfolioDataUnavailable => 'Portföy verisi alınamadı.';

  @override
  String get noAssetsForPerformance =>
      'Performansı gösterilecek varlık bulunmuyor.';

  @override
  String get winners => 'Kazandıran';

  @override
  String get losers => 'Kaybettiren';

  @override
  String get assetPerformance => 'Varlık Performansı';

  @override
  String get price => 'Fiyat';

  @override
  String get sortHighestToLowest => 'En yüksekten en düşüğe';

  @override
  String get sortLowestToHighest => 'En düşükten en yükseğe';

  @override
  String get noAssetsForFilter => 'Bu filtreye uygun varlık bulunmuyor.';

  @override
  String currentPortfolioValue(String value) {
    return 'Güncel portföy değeri $value';
  }

  @override
  String get edited => 'Düzenlendi';

  @override
  String profileSaveFailed(String error) {
    return 'Profil kaydedilemedi: $error';
  }

  @override
  String deleteProfileQuestion(String name) {
    return '$name silinsin mi?';
  }

  @override
  String get deleteProfileWarning =>
      'Bu profile ait portföy, işlemler, nakit ve geçmiş verileri silinir. Bu işlem geri alınamaz.';

  @override
  String get deleteProfile => 'Profili Sil';

  @override
  String profileLockTitle(String name) {
    return '$name profil kilidi';
  }

  @override
  String get profileLockDescription =>
      'PIN’i değiştirebilir veya bu profil için kilidi kaldırabilirsiniz.';

  @override
  String get forgotPin => 'PIN’i Unuttum';

  @override
  String get removeLock => 'Kilidi Kaldır';

  @override
  String get changePin => 'PIN’i Değiştir';

  @override
  String get profileLockRemoved => 'Profil kilidi kaldırıldı.';

  @override
  String get setNewPin => 'Yeni PIN belirle';

  @override
  String get addProfileLock => 'Profil kilidi ekle';

  @override
  String setPinForProfile(String name) {
    return '$name için 6 haneli bir PIN belirleyin.';
  }

  @override
  String get saveLock => 'Kilidi Kaydet';

  @override
  String get profileLockEnabled => 'Profil kilidi etkinleştirildi.';

  @override
  String profileLocked(String name) {
    return '$name kilitli';
  }

  @override
  String get invalidPin => 'PIN hatalı.';

  @override
  String get profilePin => 'Profil PIN’i';

  @override
  String get unlockProfile => 'Profili Aç';

  @override
  String get resetPin => 'PIN’i Sıfırla';

  @override
  String quantityWithUnit(String quantity) {
    return '$quantity adet';
  }

  @override
  String get couldNotCalculate => 'Hesaplanamadı';

  @override
  String get contactUs => 'Bize Ulaşın';

  @override
  String get contactSettingsSubtitle => 'Soru, öneri veya sorununu bize ilet';

  @override
  String get contactTitle => 'Nasıl yardımcı olabiliriz?';

  @override
  String get contactDescription =>
      'Mesajını ekibimize güvenli biçimde ilet. Yanıtı aşağıda belirttiğin e-posta adresine göndereceğiz.';

  @override
  String get contactReplyEmail => 'Yanıt e-postası';

  @override
  String get contactSubject => 'Konu';

  @override
  String get contactCategoryFeedback => 'Genel geri bildirim';

  @override
  String get contactCategoryTechnical => 'Teknik sorun';

  @override
  String get contactCategoryAccount => 'Hesap ve güvenlik';

  @override
  String get contactCategorySuggestion => 'Öneri ve özellik talebi';

  @override
  String get contactMessage => 'Mesajın';

  @override
  String get contactNameRequired => 'Lütfen adını ve soyadını yaz.';

  @override
  String get contactMessageRequired => 'Mesaj en az 10 karakter olmalı.';

  @override
  String get contactPrivacyNote =>
      'İletişim bilgilerin yalnızca bu talebi yanıtlamak için kullanılır. Alıcı adresi güvenlik nedeniyle uygulamada gösterilmez.';

  @override
  String get contactSend => 'Mesajı Gönder';

  @override
  String get contactSending => 'Gönderiliyor...';

  @override
  String get contactSent =>
      'Mesajın bize ulaştı. En kısa sürede dönüş yapacağız.';

  @override
  String get contactSendFailed =>
      'Mesaj gönderilemedi. Bağlantını kontrol edip tekrar dene.';

  @override
  String get contactServiceUnavailable =>
      'İletişim servisi henüz etkinleştirilmemiş. Lütfen daha sonra tekrar dene.';

  @override
  String get contactRateLimited =>
      'Yeni bir mesaj göndermeden önce lütfen bir dakika bekle.';

  @override
  String get exploreDemo => 'Örnek portföyle incele';

  @override
  String get demoStartFailed => 'Demo başlatılamadı. Lütfen tekrar dene.';

  @override
  String get demoSaveTitle => 'Kendi portföyünü oluşturmaya hazırsın';

  @override
  String get demoSaveDescription =>
      'İşlemlerini güvenle kaydetmek ve cihazların arasında eşitlemek için ücretsiz hesap oluştur.';

  @override
  String get demoCreateAccount => 'Ücretsiz Hesap Oluştur';

  @override
  String get demoPortfolioBanner => 'Demo portföyünü görüntülüyorsunuz';

  @override
  String get deleteAccountQuestion => 'Hesabın kalıcı olarak silinsin mi?';

  @override
  String get deleteAccountWarning =>
      'Portföylerin, işlemlerin, nakit hareketlerin, profillerin ve hesap kaydın kalıcı olarak silinecek. Bu işlem geri alınamaz. Devam etmek için SİL yaz.';

  @override
  String get deleteAccountConfirmation => 'Onay için SİL yaz';

  @override
  String get deleteAccountSubtitle =>
      'Hesabını ve tüm verilerini kalıcı olarak sil';

  @override
  String get deletingAccount => 'Hesap ve veriler siliniyor...';

  @override
  String get deleteAccountFailed =>
      'Hesap silinemedi. Lütfen daha sonra tekrar dene.';

  @override
  String get premiumTitle => 'MyFin Premium';

  @override
  String get premiumSubtitle =>
      'Portföyünü sınırsız takip et, gelişmiş analizlere ve daha fazla AI kullanımına eriş.';

  @override
  String get premiumMonthly => 'Aylık';

  @override
  String get premiumYearly => 'Yıllık';

  @override
  String get premiumMonthlyPrice => '₺129,99 / ay';

  @override
  String get premiumYearlyPrice => '₺999,99 / yıl';

  @override
  String get premiumYearlySaving => 'Yıllık planda avantajlı fiyat';

  @override
  String get premiumSubscribe => 'Premium’a Geç';

  @override
  String get premiumRestore => 'Satın Alımları Geri Yükle';

  @override
  String get premiumComingSoon => 'Mağaza abonelik bağlantısı hazırlanıyor.';

  @override
  String get premiumProcessing => 'İşleniyor...';

  @override
  String get premiumSignInRequired =>
      'Premium satın almak için ücretsiz hesabına giriş yap veya hesap oluştur.';

  @override
  String get premiumPurchaseSuccess => 'Premium üyeliğin etkinleştirildi.';

  @override
  String get premiumActive => 'Premium aktif';

  @override
  String get premiumActiveSubtitle => 'Tüm Premium özellikler hesabında etkin.';

  @override
  String get premiumPurchaseCancelled => 'Satın alma iptal edildi.';

  @override
  String get premiumPurchaseFailed =>
      'Satın alma tamamlanamadı. Lütfen tekrar dene.';

  @override
  String get premiumRestoreSuccess => 'Premium satın alımın geri yüklendi.';

  @override
  String get premiumRestoreEmpty =>
      'Bu Apple hesabında geri yüklenecek aktif bir satın alım bulunamadı.';

  @override
  String get premiumFeatureAssets => 'Sınırsız aktif varlık';

  @override
  String get premiumFeatureProfiles => '5 ayrı portföy profili';

  @override
  String get premiumFeatureAi => 'Her ay 60 AI kredisi';

  @override
  String get premiumFeatureReports => 'PDF ve Excel raporları';

  @override
  String get premiumFeatureAlerts => '20 fiyat alarmı';

  @override
  String get premiumRequiredTitle => 'Bu özellik Premium’a dahil';

  @override
  String get premiumAssetLimit =>
      'Ücretsiz planda en fazla 10 aktif varlık takip edebilirsin.';

  @override
  String get premiumProfileLimit =>
      'Ücretsiz planda tek portföy profili kullanabilirsin.';

  @override
  String get premiumAlertLimit =>
      'Ücretsiz planda en fazla 3 fiyat alarmı oluşturabilirsin.';

  @override
  String get premiumReportRequired =>
      'Raporları PDF veya Excel olarak dışa aktarmak için Premium’a geç.';

  @override
  String aiCreditsRemaining(int count) {
    return 'Bu ay $count AI kredin kaldı';
  }
}
