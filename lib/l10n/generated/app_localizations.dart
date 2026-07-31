import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('tr'),
  ];

  /// No description provided for @appName.
  ///
  /// In tr, this message translates to:
  /// **'MyFin'**
  String get appName;

  /// No description provided for @home.
  ///
  /// In tr, this message translates to:
  /// **'Ana Sayfa'**
  String get home;

  /// No description provided for @portfolio.
  ///
  /// In tr, this message translates to:
  /// **'Portföy'**
  String get portfolio;

  /// No description provided for @transaction.
  ///
  /// In tr, this message translates to:
  /// **'İşlem'**
  String get transaction;

  /// No description provided for @settings.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get settings;

  /// No description provided for @closeTransactionMenu.
  ///
  /// In tr, this message translates to:
  /// **'İşlem menüsünü kapat'**
  String get closeTransactionMenu;

  /// No description provided for @account.
  ///
  /// In tr, this message translates to:
  /// **'Hesap'**
  String get account;

  /// No description provided for @preferences.
  ///
  /// In tr, this message translates to:
  /// **'Tercihler'**
  String get preferences;

  /// No description provided for @securityAndPrivacy.
  ///
  /// In tr, this message translates to:
  /// **'Güvenlik ve gizlilik'**
  String get securityAndPrivacy;

  /// No description provided for @myFinUser.
  ///
  /// In tr, this message translates to:
  /// **'MyFin kullanıcısı'**
  String get myFinUser;

  /// No description provided for @emailNotConnected.
  ///
  /// In tr, this message translates to:
  /// **'E-posta bağlı değil'**
  String get emailNotConnected;

  /// No description provided for @viewAndEditProfile.
  ///
  /// In tr, this message translates to:
  /// **'Profili görüntüle ve düzenle'**
  String get viewAndEditProfile;

  /// No description provided for @portfolioProfiles.
  ///
  /// In tr, this message translates to:
  /// **'Portföy profilleri'**
  String get portfolioProfiles;

  /// No description provided for @activeProfile.
  ///
  /// In tr, this message translates to:
  /// **'Aktif: {name}'**
  String activeProfile(String name);

  /// No description provided for @activeProfileLabel.
  ///
  /// In tr, this message translates to:
  /// **'Aktif profil:'**
  String get activeProfileLabel;

  /// No description provided for @personal.
  ///
  /// In tr, this message translates to:
  /// **'Kişisel'**
  String get personal;

  /// No description provided for @primaryCurrency.
  ///
  /// In tr, this message translates to:
  /// **'Ana para birimi'**
  String get primaryCurrency;

  /// No description provided for @primaryCurrencyDescription.
  ///
  /// In tr, this message translates to:
  /// **'Yeni özet ve raporlarda kullanılacak tercih.'**
  String get primaryCurrencyDescription;

  /// No description provided for @loading.
  ///
  /// In tr, this message translates to:
  /// **'Yükleniyor...'**
  String get loading;

  /// No description provided for @notifications.
  ///
  /// In tr, this message translates to:
  /// **'Bildirimler'**
  String get notifications;

  /// No description provided for @checkingPermission.
  ///
  /// In tr, this message translates to:
  /// **'İzin kontrol ediliyor...'**
  String get checkingPermission;

  /// No description provided for @allowPriceAlertNotifications.
  ///
  /// In tr, this message translates to:
  /// **'Fiyat alarmları için izin ver'**
  String get allowPriceAlertNotifications;

  /// No description provided for @notificationPermissionGranted.
  ///
  /// In tr, this message translates to:
  /// **'Bildirim izni açık. Fiyat alarmları bildirim gönderebilir.'**
  String get notificationPermissionGranted;

  /// No description provided for @notificationPermissionDenied.
  ///
  /// In tr, this message translates to:
  /// **'Bildirim izni verilmedi. İzni cihaz ayarlarından açabilirsin.'**
  String get notificationPermissionDenied;

  /// No description provided for @appearance.
  ///
  /// In tr, this message translates to:
  /// **'Görünüm'**
  String get appearance;

  /// No description provided for @premiumLightTheme.
  ///
  /// In tr, this message translates to:
  /// **'Premium açık tema'**
  String get premiumLightTheme;

  /// No description provided for @language.
  ///
  /// In tr, this message translates to:
  /// **'Dil'**
  String get language;

  /// No description provided for @languageDescription.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama dilini seç'**
  String get languageDescription;

  /// No description provided for @systemLanguage.
  ///
  /// In tr, this message translates to:
  /// **'Sistem dili'**
  String get systemLanguage;

  /// No description provided for @turkish.
  ///
  /// In tr, this message translates to:
  /// **'Türkçe'**
  String get turkish;

  /// No description provided for @english.
  ///
  /// In tr, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @german.
  ///
  /// In tr, this message translates to:
  /// **'Deutsch'**
  String get german;

  /// No description provided for @french.
  ///
  /// In tr, this message translates to:
  /// **'Français'**
  String get french;

  /// No description provided for @spanish.
  ///
  /// In tr, this message translates to:
  /// **'Español'**
  String get spanish;

  /// No description provided for @changePassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifremi yenile'**
  String get changePassword;

  /// No description provided for @sendSecureLink.
  ///
  /// In tr, this message translates to:
  /// **'E-postana güvenli bağlantı gönder'**
  String get sendSecureLink;

  /// No description provided for @passwordReset.
  ///
  /// In tr, this message translates to:
  /// **'Şifre yenileme'**
  String get passwordReset;

  /// No description provided for @sendPasswordResetQuestion.
  ///
  /// In tr, this message translates to:
  /// **'{email} adresine şifre yenileme bağlantısı gönderilsin mi?'**
  String sendPasswordResetQuestion(String email);

  /// No description provided for @cancel.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get cancel;

  /// No description provided for @send.
  ///
  /// In tr, this message translates to:
  /// **'Gönder'**
  String get send;

  /// No description provided for @passwordResetSent.
  ///
  /// In tr, this message translates to:
  /// **'Şifre yenileme e-postası gönderildi.'**
  String get passwordResetSent;

  /// No description provided for @emailCouldNotBeSent.
  ///
  /// In tr, this message translates to:
  /// **'E-posta gönderilemedi: {error}'**
  String emailCouldNotBeSent(String error);

  /// No description provided for @privacySummary.
  ///
  /// In tr, this message translates to:
  /// **'Gizlilik özeti'**
  String get privacySummary;

  /// No description provided for @privacySummarySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Verilerinin nasıl kullanıldığını gör'**
  String get privacySummarySubtitle;

  /// No description provided for @privacySummaryBody.
  ///
  /// In tr, this message translates to:
  /// **'Portföy ve işlem verilerin hesabına bağlı olarak saklanır. Fiyat alarmları bu cihazda tutulur. MyFin Intelligence verileri yalnızca talep ettiğin analizleri oluşturmak için kullanır.'**
  String get privacySummaryBody;

  /// No description provided for @privacyPolicy.
  ///
  /// In tr, this message translates to:
  /// **'Gizlilik Politikası'**
  String get privacyPolicy;

  /// No description provided for @termsOfService.
  ///
  /// In tr, this message translates to:
  /// **'Kullanıcı Sözleşmesi'**
  String get termsOfService;

  /// No description provided for @ok.
  ///
  /// In tr, this message translates to:
  /// **'Tamam'**
  String get ok;

  /// No description provided for @deleteAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesabı sil'**
  String get deleteAccount;

  /// No description provided for @deleteAccountSoon.
  ///
  /// In tr, this message translates to:
  /// **'Güvenli veri silme altyapısıyla yakında'**
  String get deleteAccountSoon;

  /// No description provided for @intelligenceSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'AI analiz ve sohbet merkezi'**
  String get intelligenceSubtitle;

  /// No description provided for @aboutApp.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama hakkında'**
  String get aboutApp;

  /// No description provided for @signOut.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış Yap'**
  String get signOut;

  /// No description provided for @signOutQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış yapılsın mı?'**
  String get signOutQuestion;

  /// No description provided for @signOutDescription.
  ///
  /// In tr, this message translates to:
  /// **'Bu cihazdaki oturumun kapatılacak.'**
  String get signOutDescription;

  /// No description provided for @tryCurrency.
  ///
  /// In tr, this message translates to:
  /// **'Türk Lirası'**
  String get tryCurrency;

  /// No description provided for @usdCurrency.
  ///
  /// In tr, this message translates to:
  /// **'ABD Doları'**
  String get usdCurrency;

  /// No description provided for @eurCurrency.
  ///
  /// In tr, this message translates to:
  /// **'Euro'**
  String get eurCurrency;

  /// No description provided for @loginSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesabına giriş yap'**
  String get loginSubtitle;

  /// No description provided for @email.
  ///
  /// In tr, this message translates to:
  /// **'E-posta'**
  String get email;

  /// No description provided for @password.
  ///
  /// In tr, this message translates to:
  /// **'Şifre'**
  String get password;

  /// No description provided for @forgotPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifremi unuttum'**
  String get forgotPassword;

  /// No description provided for @login.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Yap'**
  String get login;

  /// No description provided for @registerPrompt.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın yok mu? Kayıt ol'**
  String get registerPrompt;

  /// No description provided for @fillEmailAndPassword.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen e-posta ve şifre alanlarını doldurun.'**
  String get fillEmailAndPassword;

  /// No description provided for @emailNotVerified.
  ///
  /// In tr, this message translates to:
  /// **'E-posta adresin henüz doğrulanmamış. Doğrulama bağlantısını yeniden gönderdik; gelen kutunu ve spam klasörünü kontrol et.'**
  String get emailNotVerified;

  /// No description provided for @verificationMayBeDelayed.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantı birkaç dakika gecikebilir. Doğruladıktan sonra yeniden giriş yapabilirsin.'**
  String get verificationMayBeDelayed;

  /// No description provided for @unexpectedLoginError.
  ///
  /// In tr, this message translates to:
  /// **'Giriş yapılırken beklenmeyen bir hata oluştu.'**
  String get unexpectedLoginError;

  /// No description provided for @invalidEmail.
  ///
  /// In tr, this message translates to:
  /// **'E-posta adresi geçerli değil.'**
  String get invalidEmail;

  /// No description provided for @userDisabled.
  ///
  /// In tr, this message translates to:
  /// **'Bu kullanıcı hesabı devre dışı bırakılmış.'**
  String get userDisabled;

  /// No description provided for @wrongCredentials.
  ///
  /// In tr, this message translates to:
  /// **'E-posta veya şifre hatalı. Şifreni unuttuysan aşağıdaki bağlantıyı kullanabilirsin.'**
  String get wrongCredentials;

  /// No description provided for @tooManyAttempts.
  ///
  /// In tr, this message translates to:
  /// **'Çok fazla deneme yapıldı. Biraz bekleyip tekrar dene.'**
  String get tooManyAttempts;

  /// No description provided for @networkError.
  ///
  /// In tr, this message translates to:
  /// **'İnternet bağlantısı kurulamadı.'**
  String get networkError;

  /// No description provided for @loginFailed.
  ///
  /// In tr, this message translates to:
  /// **'Giriş başarısız: {error}'**
  String loginFailed(Object error);

  /// No description provided for @joinMyFin.
  ///
  /// In tr, this message translates to:
  /// **'MyFin’e Katıl'**
  String get joinMyFin;

  /// No description provided for @registerSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Finansal geleceğini tek yerde yönetmeye başla'**
  String get registerSubtitle;

  /// No description provided for @fullName.
  ///
  /// In tr, this message translates to:
  /// **'Ad soyad'**
  String get fullName;

  /// No description provided for @repeatPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifre tekrar'**
  String get repeatPassword;

  /// No description provided for @fillAllFields.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen tüm alanları doldurun.'**
  String get fillAllFields;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In tr, this message translates to:
  /// **'Şifreler aynı değil.'**
  String get passwordsDoNotMatch;

  /// No description provided for @passwordMinLength.
  ///
  /// In tr, this message translates to:
  /// **'Şifre en az 6 karakter olmalı.'**
  String get passwordMinLength;

  /// No description provided for @accountCreated.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın oluşturuldu. {email} adresine gönderdiğimiz bağlantıyla hesabını doğrula. E-posta görünmüyorsa Spam veya Gereksiz klasörünü de kontrol et.'**
  String accountCreated(Object email);

  /// No description provided for @unexpectedRegisterError.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt oluşturulurken beklenmeyen bir hata oluştu.'**
  String get unexpectedRegisterError;

  /// No description provided for @emailAlreadyInUse.
  ///
  /// In tr, this message translates to:
  /// **'Bu e-posta adresi zaten kayıtlı.'**
  String get emailAlreadyInUse;

  /// No description provided for @weakPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifre çok zayıf.'**
  String get weakPassword;

  /// No description provided for @registerFailed.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt başarısız: {error}'**
  String registerFailed(Object error);

  /// No description provided for @register.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt Ol'**
  String get register;

  /// No description provided for @backToLogin.
  ///
  /// In tr, this message translates to:
  /// **'Giriş ekranına dön'**
  String get backToLogin;

  /// No description provided for @resetYourPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifreni Yenile'**
  String get resetYourPassword;

  /// No description provided for @resetPasswordSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesabına yeniden erişmen için bağlantı gönderelim'**
  String get resetPasswordSubtitle;

  /// No description provided for @enterValidEmail.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli bir e-posta adresi yaz.'**
  String get enterValidEmail;

  /// No description provided for @resetLinkSent.
  ///
  /// In tr, this message translates to:
  /// **'Şifre yenileme bağlantısı gönderildi. Gelen kutunu ve spam klasörünü kontrol et.'**
  String get resetLinkSent;

  /// No description provided for @tooManyRequests.
  ///
  /// In tr, this message translates to:
  /// **'Çok fazla istek gönderildi. Biraz bekleyip tekrar dene.'**
  String get tooManyRequests;

  /// No description provided for @resetLinkFailed.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantı gönderilemedi. E-posta adresini kontrol et.'**
  String get resetLinkFailed;

  /// No description provided for @sendResetLink.
  ///
  /// In tr, this message translates to:
  /// **'Yenileme Bağlantısı Gönder'**
  String get sendResetLink;

  /// No description provided for @smartInvestmentTracking.
  ///
  /// In tr, this message translates to:
  /// **'Akıllı yatırım takibi'**
  String get smartInvestmentTracking;

  /// No description provided for @portfolioSummary.
  ///
  /// In tr, this message translates to:
  /// **'Portföy Özeti'**
  String get portfolioSummary;

  /// No description provided for @totalPortfolio.
  ///
  /// In tr, this message translates to:
  /// **'Toplam Portföy'**
  String get totalPortfolio;

  /// No description provided for @costWithValue.
  ///
  /// In tr, this message translates to:
  /// **'Maliyet: {value}'**
  String costWithValue(Object value);

  /// No description provided for @financialAssets.
  ///
  /// In tr, this message translates to:
  /// **'Finansal Varlıklar'**
  String get financialAssets;

  /// No description provided for @cashManagement.
  ///
  /// In tr, this message translates to:
  /// **'Nakit yönetimi'**
  String get cashManagement;

  /// No description provided for @investments.
  ///
  /// In tr, this message translates to:
  /// **'Yatırımlar'**
  String get investments;

  /// No description provided for @tryCash.
  ///
  /// In tr, this message translates to:
  /// **'TL Nakit'**
  String get tryCash;

  /// No description provided for @totalAssets.
  ///
  /// In tr, this message translates to:
  /// **'Toplam Varlık'**
  String get totalAssets;

  /// No description provided for @currentValue.
  ///
  /// In tr, this message translates to:
  /// **'Güncel değer'**
  String get currentValue;

  /// No description provided for @investmentAndCash.
  ///
  /// In tr, this message translates to:
  /// **'Yatırım + nakit'**
  String get investmentAndCash;

  /// No description provided for @askMyFinAi.
  ///
  /// In tr, this message translates to:
  /// **'MyFin AI’ye Sor'**
  String get askMyFinAi;

  /// No description provided for @talkAboutPortfolioOrMarket.
  ///
  /// In tr, this message translates to:
  /// **'Portföyün veya piyasa hakkında konuş'**
  String get talkAboutPortfolioOrMarket;

  /// No description provided for @aiPoweredPortfolioCenter.
  ///
  /// In tr, this message translates to:
  /// **'AI destekli portföy merkezi'**
  String get aiPoweredPortfolioCenter;

  /// No description provided for @quickPerformance.
  ///
  /// In tr, this message translates to:
  /// **'Hızlı Performans'**
  String get quickPerformance;

  /// No description provided for @detail.
  ///
  /// In tr, this message translates to:
  /// **'Detay'**
  String get detail;

  /// No description provided for @lastSevenDaysPerformance.
  ///
  /// In tr, this message translates to:
  /// **'Son 7 Gün Performansı'**
  String get lastSevenDaysPerformance;

  /// No description provided for @trend.
  ///
  /// In tr, this message translates to:
  /// **'Trend'**
  String get trend;

  /// No description provided for @portfolioDistribution.
  ///
  /// In tr, this message translates to:
  /// **'Portföy Dağılımı'**
  String get portfolioDistribution;

  /// No description provided for @portfolioPulse.
  ///
  /// In tr, this message translates to:
  /// **'Portföy Nabzı'**
  String get portfolioPulse;

  /// No description provided for @smartInsights.
  ///
  /// In tr, this message translates to:
  /// **'Akıllı İçgörüler'**
  String get smartInsights;

  /// No description provided for @watchlist.
  ///
  /// In tr, this message translates to:
  /// **'Takip Listesi'**
  String get watchlist;

  /// No description provided for @watch.
  ///
  /// In tr, this message translates to:
  /// **'İzle'**
  String get watch;

  /// No description provided for @transactions.
  ///
  /// In tr, this message translates to:
  /// **'İşlemler'**
  String get transactions;

  /// No description provided for @all.
  ///
  /// In tr, this message translates to:
  /// **'Tümü'**
  String get all;

  /// No description provided for @newItem.
  ///
  /// In tr, this message translates to:
  /// **'Yeni'**
  String get newItem;

  /// No description provided for @market.
  ///
  /// In tr, this message translates to:
  /// **'Piyasa'**
  String get market;

  /// No description provided for @history.
  ///
  /// In tr, this message translates to:
  /// **'Geçmiş'**
  String get history;

  /// No description provided for @best.
  ///
  /// In tr, this message translates to:
  /// **'En İyi'**
  String get best;

  /// No description provided for @weakest.
  ///
  /// In tr, this message translates to:
  /// **'En Zayıf'**
  String get weakest;

  /// No description provided for @noData.
  ///
  /// In tr, this message translates to:
  /// **'Veri Yok'**
  String get noData;

  /// No description provided for @momentum.
  ///
  /// In tr, this message translates to:
  /// **'Momentum'**
  String get momentum;

  /// No description provided for @risk.
  ///
  /// In tr, this message translates to:
  /// **'Risk'**
  String get risk;

  /// No description provided for @dailyTrend.
  ///
  /// In tr, this message translates to:
  /// **'Günlük Trend'**
  String get dailyTrend;

  /// No description provided for @positive.
  ///
  /// In tr, this message translates to:
  /// **'Pozitif'**
  String get positive;

  /// No description provided for @low.
  ///
  /// In tr, this message translates to:
  /// **'Düşük'**
  String get low;

  /// No description provided for @waiting.
  ///
  /// In tr, this message translates to:
  /// **'Bekleniyor'**
  String get waiting;

  /// No description provided for @distributionNoData.
  ///
  /// In tr, this message translates to:
  /// **'Dağılım için veri yok'**
  String get distributionNoData;

  /// No description provided for @distributionNoDataDescription.
  ///
  /// In tr, this message translates to:
  /// **'Dağılımı görmek için portföyüne varlık ekle.'**
  String get distributionNoDataDescription;

  /// No description provided for @portfolioPulseWaiting.
  ///
  /// In tr, this message translates to:
  /// **'Portföy nabzı beklemede'**
  String get portfolioPulseWaiting;

  /// No description provided for @portfolioPulseWaitingDescription.
  ///
  /// In tr, this message translates to:
  /// **'Portföy dengesi analizi için varlık ekle.'**
  String get portfolioPulseWaitingDescription;

  /// No description provided for @smartInsightsWaiting.
  ///
  /// In tr, this message translates to:
  /// **'Akıllı içgörü beklemede'**
  String get smartInsightsWaiting;

  /// No description provided for @smartInsightsWaitingDescription.
  ///
  /// In tr, this message translates to:
  /// **'Portföy verileri oluştuğunda içgörüler burada görünecek.'**
  String get smartInsightsWaitingDescription;

  /// No description provided for @portfolioBalanceStrong.
  ///
  /// In tr, this message translates to:
  /// **'Portföy dengesi güçlü'**
  String get portfolioBalanceStrong;

  /// No description provided for @portfolioBalanceWatch.
  ///
  /// In tr, this message translates to:
  /// **'Portföy dengesi izlenmeli'**
  String get portfolioBalanceWatch;

  /// No description provided for @highRiskConcentration.
  ///
  /// In tr, this message translates to:
  /// **'Risk yoğunluğu yüksek'**
  String get highRiskConcentration;

  /// No description provided for @other.
  ///
  /// In tr, this message translates to:
  /// **'Diğer'**
  String get other;

  /// No description provided for @aiPositiveOutlook.
  ///
  /// In tr, this message translates to:
  /// **'AI görünümü pozitif'**
  String get aiPositiveOutlook;

  /// No description provided for @aiAttentionAlert.
  ///
  /// In tr, this message translates to:
  /// **'AI dikkat uyarısı'**
  String get aiAttentionAlert;

  /// No description provided for @aiBalancedOutlook.
  ///
  /// In tr, this message translates to:
  /// **'AI görünümü dengeli'**
  String get aiBalancedOutlook;

  /// No description provided for @newTransaction.
  ///
  /// In tr, this message translates to:
  /// **'Yeni İşlem'**
  String get newTransaction;

  /// No description provided for @transactionHistory.
  ///
  /// In tr, this message translates to:
  /// **'İşlem Geçmişi'**
  String get transactionHistory;

  /// No description provided for @priceAlert.
  ///
  /// In tr, this message translates to:
  /// **'Fiyat Alarmı'**
  String get priceAlert;

  /// No description provided for @liveMarket.
  ///
  /// In tr, this message translates to:
  /// **'Canlı Piyasa'**
  String get liveMarket;

  /// No description provided for @profitLoss.
  ///
  /// In tr, this message translates to:
  /// **'Kâr / Zarar'**
  String get profitLoss;

  /// No description provided for @cost.
  ///
  /// In tr, this message translates to:
  /// **'Maliyet'**
  String get cost;

  /// No description provided for @diversity.
  ///
  /// In tr, this message translates to:
  /// **'Çeşitlilik'**
  String get diversity;

  /// No description provided for @sector.
  ///
  /// In tr, this message translates to:
  /// **'Sektör'**
  String get sector;

  /// No description provided for @currency.
  ///
  /// In tr, this message translates to:
  /// **'Para birimi'**
  String get currency;

  /// No description provided for @gold.
  ///
  /// In tr, this message translates to:
  /// **'Altın'**
  String get gold;

  /// No description provided for @stock.
  ///
  /// In tr, this message translates to:
  /// **'Hisse'**
  String get stock;

  /// No description provided for @foreignCurrency.
  ///
  /// In tr, this message translates to:
  /// **'Döviz'**
  String get foreignCurrency;

  /// No description provided for @crypto.
  ///
  /// In tr, this message translates to:
  /// **'Kripto'**
  String get crypto;

  /// No description provided for @current.
  ///
  /// In tr, this message translates to:
  /// **'Güncel'**
  String get current;

  /// No description provided for @reportCreate.
  ///
  /// In tr, this message translates to:
  /// **'Rapor oluştur'**
  String get reportCreate;

  /// No description provided for @searchAsset.
  ///
  /// In tr, this message translates to:
  /// **'Varlık ara...'**
  String get searchAsset;

  /// No description provided for @myFinUserFallback.
  ///
  /// In tr, this message translates to:
  /// **'MyFin kullanıcısı'**
  String get myFinUserFallback;

  /// No description provided for @notSignedIn.
  ///
  /// In tr, this message translates to:
  /// **'Giriş yapılmadı'**
  String get notSignedIn;

  /// No description provided for @guestUser.
  ///
  /// In tr, this message translates to:
  /// **'Misafir kullanıcı'**
  String get guestUser;

  /// No description provided for @myAccountSettings.
  ///
  /// In tr, this message translates to:
  /// **'Hesap ayarlarım'**
  String get myAccountSettings;

  /// No description provided for @signIn.
  ///
  /// In tr, this message translates to:
  /// **'Giriş yap'**
  String get signIn;

  /// No description provided for @portfolioEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Portföy boş.'**
  String get portfolioEmpty;

  /// No description provided for @refresh.
  ///
  /// In tr, this message translates to:
  /// **'Yenile'**
  String get refresh;

  /// No description provided for @performanceHistoryBuilding.
  ///
  /// In tr, this message translates to:
  /// **'Gerçek performans geçmişi oluşturuluyor.'**
  String get performanceHistoryBuilding;

  /// No description provided for @distributionWaiting.
  ///
  /// In tr, this message translates to:
  /// **'Dağılım verisi bekleniyor.'**
  String get distributionWaiting;

  /// No description provided for @assetCountDistributionTracked.
  ///
  /// In tr, this message translates to:
  /// **'{count} varlık • Dağılım izleniyor'**
  String assetCountDistributionTracked(Object count);

  /// No description provided for @fund.
  ///
  /// In tr, this message translates to:
  /// **'Fon'**
  String get fund;

  /// No description provided for @index.
  ///
  /// In tr, this message translates to:
  /// **'Endeks'**
  String get index;

  /// No description provided for @commodity.
  ///
  /// In tr, this message translates to:
  /// **'Emtia'**
  String get commodity;

  /// No description provided for @trendChartWaiting.
  ///
  /// In tr, this message translates to:
  /// **'Trend grafiği beklemede'**
  String get trendChartWaiting;

  /// No description provided for @trendChartWaitingDescription.
  ///
  /// In tr, this message translates to:
  /// **'Portföye varlık eklediğinde 7 günlük performans geçmişi oluşacak.'**
  String get trendChartWaitingDescription;

  /// No description provided for @historyBuilding.
  ///
  /// In tr, this message translates to:
  /// **'Geçmiş oluşturuluyor'**
  String get historyBuilding;

  /// No description provided for @directionPositive.
  ///
  /// In tr, this message translates to:
  /// **'Gidişat olumlu'**
  String get directionPositive;

  /// No description provided for @directionWeakening.
  ///
  /// In tr, this message translates to:
  /// **'Gidişat zayıflıyor'**
  String get directionWeakening;

  /// No description provided for @actualSevenDayCloses.
  ///
  /// In tr, this message translates to:
  /// **'Son 7 günün gerçek portföy kapanışları.'**
  String get actualSevenDayCloses;

  /// No description provided for @firstDailyCloseSaved.
  ///
  /// In tr, this message translates to:
  /// **'İlk günlük kapanış kaydedildi.'**
  String get firstDailyCloseSaved;

  /// No description provided for @dominantControlledStrong.
  ///
  /// In tr, this message translates to:
  /// **'{category} ağırlığı kontrol altında. Genel AI görünümü güçlü.'**
  String dominantControlledStrong(Object category);

  /// No description provided for @dominantPercentWatch.
  ///
  /// In tr, this message translates to:
  /// **'{category} ağırlığı %{percent} seviyesinde. Dağılımı düzenli takip et.'**
  String dominantPercentWatch(Object category, Object percent);

  /// No description provided for @portfolioWatchBalanced.
  ///
  /// In tr, this message translates to:
  /// **'Portföy genel olarak izlenebilir seviyede. Yeni alımlarda dengeyi koru.'**
  String get portfolioWatchBalanced;

  /// No description provided for @dominantCategoryHigh.
  ///
  /// In tr, this message translates to:
  /// **'{category} portföyde baskın. Yeni alımlarda çeşitlendirme düşünebilirsin.'**
  String dominantCategoryHigh(Object category);

  /// No description provided for @portfolioRiskSignalHigh.
  ///
  /// In tr, this message translates to:
  /// **'Portföyde risk sinyali yüksek. Dağılımı ve pozisyon büyüklüklerini gözden geçir.'**
  String get portfolioRiskSignalHigh;

  /// No description provided for @aiEvidence.
  ///
  /// In tr, this message translates to:
  /// **'{category} %{percent} • {count} varlık • AI skoru {score}'**
  String aiEvidence(
    Object category,
    Object count,
    Object percent,
    Object score,
  );

  /// No description provided for @actionReduceConcentration.
  ///
  /// In tr, this message translates to:
  /// **'{category} ağırlığı %{percent} seviyesinde. Yeni eklemelerde dengeyi artırmayı düşün.'**
  String actionReduceConcentration(Object category, Object percent);

  /// No description provided for @actionKeepDiversification.
  ///
  /// In tr, this message translates to:
  /// **'Dağılım dengeli görünüyor. Mevcut çeşitlendirmeyi koruyarak izlemeye devam et.'**
  String get actionKeepDiversification;

  /// No description provided for @actionReviewProfitTargets.
  ///
  /// In tr, this message translates to:
  /// **'Kâr bölgesi güçlü. En çok yükselen varlıkları ve hedef kâr seviyelerini gözden geçir.'**
  String get actionReviewProfitTargets;

  /// No description provided for @actionReviewLossRisk.
  ///
  /// In tr, this message translates to:
  /// **'Zarar baskısı oluşmuş. Ortalama maliyet, stop seviyesi ve pozisyon büyüklüğünü yeniden kontrol et.'**
  String get actionReviewLossRisk;

  /// No description provided for @actionWaitForDirection.
  ///
  /// In tr, this message translates to:
  /// **'Performans nötr bölgede. Ani karar yerine piyasa yönünü birkaç gün daha izle.'**
  String get actionWaitForDirection;

  /// No description provided for @actionAddAlternatives.
  ///
  /// In tr, this message translates to:
  /// **'Portföyde az sayıda varlık var. Takip listesine yeni alternatifler eklemek riski azaltabilir.'**
  String get actionAddAlternatives;

  /// No description provided for @actionCompareWeekly.
  ///
  /// In tr, this message translates to:
  /// **'{count} varlık izleniyor. Haftalık performans grafiğiyle gidişat değişimini karşılaştır.'**
  String actionCompareWeekly(Object count);

  /// No description provided for @strong.
  ///
  /// In tr, this message translates to:
  /// **'Güçlü'**
  String get strong;

  /// No description provided for @attention.
  ///
  /// In tr, this message translates to:
  /// **'Dikkat'**
  String get attention;

  /// No description provided for @balanced.
  ///
  /// In tr, this message translates to:
  /// **'Dengeli'**
  String get balanced;

  /// No description provided for @aiHealthyMessage.
  ///
  /// In tr, this message translates to:
  /// **'Portföy hem performans hem dağılım açısından sağlıklı sinyal üretiyor.'**
  String get aiHealthyMessage;

  /// No description provided for @aiConcentrationMessage.
  ///
  /// In tr, this message translates to:
  /// **'{category} tarafındaki yoğunluk ve performans birlikte izlenmeli.'**
  String aiConcentrationMessage(Object category);

  /// No description provided for @aiBalancedMessage.
  ///
  /// In tr, this message translates to:
  /// **'Portföyde net bir alarm yok; takip ve dağılım kontrolü yeterli görünüyor.'**
  String get aiBalancedMessage;

  /// No description provided for @addFirstAssetForAnalysis.
  ///
  /// In tr, this message translates to:
  /// **'İlk varlığını eklediğinde MyFin portföyünü analiz etmeye başlayacak.'**
  String get addFirstAssetForAnalysis;

  /// No description provided for @portfolioConcentrationHighSummary.
  ///
  /// In tr, this message translates to:
  /// **'Portföy konsantrasyonu yüksek. Çeşitlendirme tarafında iyileştirme alanı var.'**
  String get portfolioConcentrationHighSummary;

  /// No description provided for @portfolioHealthySummary.
  ///
  /// In tr, this message translates to:
  /// **'Portföy dengesi sağlıklı görünüyor. Risk dağılımı kontrol altında.'**
  String get portfolioHealthySummary;

  /// No description provided for @portfolioMediumSummary.
  ///
  /// In tr, this message translates to:
  /// **'Portföy dengesi orta seviyede. Ana yoğunlukları takip etmek faydalı olur.'**
  String get portfolioMediumSummary;

  /// No description provided for @todayFocusReduceConcentration.
  ///
  /// In tr, this message translates to:
  /// **'Bugünün odağı: Yoğunluğu dengele'**
  String get todayFocusReduceConcentration;

  /// No description provided for @todayFocusKeepBalance.
  ///
  /// In tr, this message translates to:
  /// **'Bugünün odağı: Dengeni koru'**
  String get todayFocusKeepBalance;

  /// No description provided for @largestShare.
  ///
  /// In tr, this message translates to:
  /// **'En büyük pay'**
  String get largestShare;

  /// No description provided for @whatsOnYourMind.
  ///
  /// In tr, this message translates to:
  /// **'Aklındaki Ne?'**
  String get whatsOnYourMind;

  /// No description provided for @riskAnalysis.
  ///
  /// In tr, this message translates to:
  /// **'Risk analizi'**
  String get riskAnalysis;

  /// No description provided for @reviewDistribution.
  ///
  /// In tr, this message translates to:
  /// **'Dağılımı incele'**
  String get reviewDistribution;

  /// No description provided for @marketAgenda.
  ///
  /// In tr, this message translates to:
  /// **'Piyasa gündemi'**
  String get marketAgenda;

  /// No description provided for @balancePlan.
  ///
  /// In tr, this message translates to:
  /// **'Denge planı'**
  String get balancePlan;

  /// No description provided for @riskAnalysisQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Portföyümdeki en önemli riskleri ve azaltmak için atabileceğim 3 adımı açıklar mısın?'**
  String get riskAnalysisQuestion;

  /// No description provided for @distributionQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Portföy dağılımımı incele; yoğunlaşan alanları ve dengelemek için alternatifleri anlat.'**
  String get distributionQuestion;

  /// No description provided for @marketAgendaQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Bugünün piyasa gündemini ve portföyümü etkileyebilecek önemli gelişmeleri özetler misin?'**
  String get marketAgendaQuestion;

  /// No description provided for @balancePlanQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Portföyümdeki bozuk dağılımı iyileştirmek için öncelik sırasına göre kısa bir denge planı hazırlar mısın?'**
  String get balancePlanQuestion;

  /// No description provided for @addFavoriteFromLiveMarket.
  ///
  /// In tr, this message translates to:
  /// **'Canlı Piyasa ekranından favori varlık ekleyebilirsin.'**
  String get addFavoriteFromLiveMarket;

  /// No description provided for @recentTransactionsError.
  ///
  /// In tr, this message translates to:
  /// **'Son işlemler alınırken bir sorun oluştu.'**
  String get recentTransactionsError;

  /// No description provided for @noTransactionsYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz işlem yok'**
  String get noTransactionsYet;

  /// No description provided for @noTransactionsDescription.
  ///
  /// In tr, this message translates to:
  /// **'Alış veya satış işlemi eklediğinde burada görünecek.'**
  String get noTransactionsDescription;

  /// No description provided for @unitsWithDate.
  ///
  /// In tr, this message translates to:
  /// **'{quantity} adet • {date}'**
  String unitsWithDate(Object date, Object quantity);

  /// No description provided for @buy.
  ///
  /// In tr, this message translates to:
  /// **'Alış'**
  String get buy;

  /// No description provided for @sell.
  ///
  /// In tr, this message translates to:
  /// **'Satış'**
  String get sell;

  /// No description provided for @confidencePercent.
  ///
  /// In tr, this message translates to:
  /// **'Güven %{percent}'**
  String confidencePercent(Object percent);

  /// No description provided for @myAssets.
  ///
  /// In tr, this message translates to:
  /// **'Varlıklarım'**
  String get myAssets;

  /// No description provided for @asset.
  ///
  /// In tr, this message translates to:
  /// **'Varlık'**
  String get asset;

  /// No description provided for @assets.
  ///
  /// In tr, this message translates to:
  /// **'Varlıklar'**
  String get assets;

  /// No description provided for @portfolioAssets.
  ///
  /// In tr, this message translates to:
  /// **'Portföy Varlıkları'**
  String get portfolioAssets;

  /// No description provided for @pdfReport.
  ///
  /// In tr, this message translates to:
  /// **'PDF Raporu'**
  String get pdfReport;

  /// No description provided for @excelReport.
  ///
  /// In tr, this message translates to:
  /// **'Excel Raporu'**
  String get excelReport;

  /// No description provided for @reportDataWaiting.
  ///
  /// In tr, this message translates to:
  /// **'Rapor için portföy verisi bekleniyor.'**
  String get reportDataWaiting;

  /// No description provided for @reportCouldNotBeCreated.
  ///
  /// In tr, this message translates to:
  /// **'Rapor oluşturulamadı.'**
  String get reportCouldNotBeCreated;

  /// No description provided for @portfolioLoadError.
  ///
  /// In tr, this message translates to:
  /// **'Portföy verisi alınırken bir hata oluştu.'**
  String get portfolioLoadError;

  /// No description provided for @clear.
  ///
  /// In tr, this message translates to:
  /// **'Temizle'**
  String get clear;

  /// No description provided for @clearSearch.
  ///
  /// In tr, this message translates to:
  /// **'Aramayı temizle'**
  String get clearSearch;

  /// No description provided for @sort.
  ///
  /// In tr, this message translates to:
  /// **'Sırala'**
  String get sort;

  /// No description provided for @selectSort.
  ///
  /// In tr, this message translates to:
  /// **'Sıralama seç'**
  String get selectSort;

  /// No description provided for @assetsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Varlıklar'**
  String get assetsTitle;

  /// No description provided for @allAssets.
  ///
  /// In tr, this message translates to:
  /// **'Tüm Varlıklar'**
  String get allAssets;

  /// No description provided for @noMatchingAssets.
  ///
  /// In tr, this message translates to:
  /// **'Aramana uygun varlık bulunamadı.'**
  String get noMatchingAssets;

  /// No description provided for @noPortfolioAssets.
  ///
  /// In tr, this message translates to:
  /// **'Henüz portföy varlığı yok.'**
  String get noPortfolioAssets;

  /// No description provided for @noAssetsInCategory.
  ///
  /// In tr, this message translates to:
  /// **'Bu kategoride varlık bulunamadı.'**
  String get noAssetsInCategory;

  /// No description provided for @quantity.
  ///
  /// In tr, this message translates to:
  /// **'Miktar'**
  String get quantity;

  /// No description provided for @livePrice.
  ///
  /// In tr, this message translates to:
  /// **'Canlı fiyat'**
  String get livePrice;

  /// No description provided for @assetDetails.
  ///
  /// In tr, this message translates to:
  /// **'Varlık Detayları'**
  String get assetDetails;

  /// No description provided for @category.
  ///
  /// In tr, this message translates to:
  /// **'Kategori'**
  String get category;

  /// No description provided for @purchaseDate.
  ///
  /// In tr, this message translates to:
  /// **'Alış tarihi'**
  String get purchaseDate;

  /// No description provided for @unitCost.
  ///
  /// In tr, this message translates to:
  /// **'Birim maliyet'**
  String get unitCost;

  /// No description provided for @totalCost.
  ///
  /// In tr, this message translates to:
  /// **'Toplam maliyet'**
  String get totalCost;

  /// No description provided for @paymentSource.
  ///
  /// In tr, this message translates to:
  /// **'Ödeme kaynağı'**
  String get paymentSource;

  /// No description provided for @tryCashSource.
  ///
  /// In tr, this message translates to:
  /// **'TL Nakit'**
  String get tryCashSource;

  /// No description provided for @externalSource.
  ///
  /// In tr, this message translates to:
  /// **'Dış Kaynak'**
  String get externalSource;

  /// No description provided for @unspecified.
  ///
  /// In tr, this message translates to:
  /// **'Belirtilmemiş'**
  String get unspecified;

  /// No description provided for @viewTransactionHistory.
  ///
  /// In tr, this message translates to:
  /// **'İşlem geçmişini görüntüle'**
  String get viewTransactionHistory;

  /// No description provided for @dateUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'Tarih bilgisi yok'**
  String get dateUnavailable;

  /// No description provided for @marketOpen.
  ///
  /// In tr, this message translates to:
  /// **'Piyasa açık'**
  String get marketOpen;

  /// No description provided for @marketClosed.
  ///
  /// In tr, this message translates to:
  /// **'Piyasa kapalı'**
  String get marketClosed;

  /// No description provided for @preMarket.
  ///
  /// In tr, this message translates to:
  /// **'Seans öncesi'**
  String get preMarket;

  /// No description provided for @afterHours.
  ///
  /// In tr, this message translates to:
  /// **'Seans sonrası'**
  String get afterHours;

  /// No description provided for @alwaysOpen.
  ///
  /// In tr, this message translates to:
  /// **'7/24 açık'**
  String get alwaysOpen;

  /// No description provided for @marketStatusUnknown.
  ///
  /// In tr, this message translates to:
  /// **'Piyasa durumu bilinmiyor'**
  String get marketStatusUnknown;

  /// No description provided for @retry.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar dene'**
  String get retry;

  /// No description provided for @lastUpdate.
  ///
  /// In tr, this message translates to:
  /// **'Son güncelleme'**
  String get lastUpdate;

  /// No description provided for @cashTitle.
  ///
  /// In tr, this message translates to:
  /// **'TL Nakit'**
  String get cashTitle;

  /// No description provided for @availableCash.
  ///
  /// In tr, this message translates to:
  /// **'Kullanılabilir TL Nakit'**
  String get availableCash;

  /// No description provided for @cashDescription.
  ///
  /// In tr, this message translates to:
  /// **'Yatırım performansından ayrı, toplam finansal varlığa dahildir.'**
  String get cashDescription;

  /// No description provided for @addMoney.
  ///
  /// In tr, this message translates to:
  /// **'Para Ekle'**
  String get addMoney;

  /// No description provided for @withdrawMoney.
  ///
  /// In tr, this message translates to:
  /// **'Para Çek'**
  String get withdrawMoney;

  /// No description provided for @cashMovements.
  ///
  /// In tr, this message translates to:
  /// **'Nakit Hareketleri'**
  String get cashMovements;

  /// No description provided for @deposit.
  ///
  /// In tr, this message translates to:
  /// **'Para Ekleme'**
  String get deposit;

  /// No description provided for @withdrawal.
  ///
  /// In tr, this message translates to:
  /// **'Para Çekme'**
  String get withdrawal;

  /// No description provided for @assetPurchase.
  ///
  /// In tr, this message translates to:
  /// **'Varlık Alımı'**
  String get assetPurchase;

  /// No description provided for @assetSale.
  ///
  /// In tr, this message translates to:
  /// **'Varlık Satışı'**
  String get assetSale;

  /// No description provided for @balanceAdjustment.
  ///
  /// In tr, this message translates to:
  /// **'Bakiye Düzeltme'**
  String get balanceAdjustment;

  /// No description provided for @edit.
  ///
  /// In tr, this message translates to:
  /// **'Düzenle'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get delete;

  /// No description provided for @saveChanges.
  ///
  /// In tr, this message translates to:
  /// **'Değişiklikleri Kaydet'**
  String get saveChanges;

  /// No description provided for @enterValidAmount.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli bir tutar girin.'**
  String get enterValidAmount;

  /// No description provided for @movementActions.
  ///
  /// In tr, this message translates to:
  /// **'Hareket işlemleri'**
  String get movementActions;

  /// No description provided for @deleteCashMovement.
  ///
  /// In tr, this message translates to:
  /// **'Nakit hareketini sil'**
  String get deleteCashMovement;

  /// No description provided for @deleteCashMovementQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Bu nakit hareketi silinsin mi? Bakiye yeniden hesaplanacaktır.'**
  String get deleteCashMovementQuestion;

  /// No description provided for @cashMovementEdited.
  ///
  /// In tr, this message translates to:
  /// **'Düzenlendi'**
  String get cashMovementEdited;

  /// No description provided for @editCashMovement.
  ///
  /// In tr, this message translates to:
  /// **'Nakit Hareketini Düzenle'**
  String get editCashMovement;

  /// No description provided for @addTryCash.
  ///
  /// In tr, this message translates to:
  /// **'TL Nakit Ekle'**
  String get addTryCash;

  /// No description provided for @withdrawTryCash.
  ///
  /// In tr, this message translates to:
  /// **'TL Nakit Çek'**
  String get withdrawTryCash;

  /// No description provided for @amount.
  ///
  /// In tr, this message translates to:
  /// **'Tutar'**
  String get amount;

  /// No description provided for @optionalNote.
  ///
  /// In tr, this message translates to:
  /// **'Not (isteğe bağlı)'**
  String get optionalNote;

  /// No description provided for @addToBalance.
  ///
  /// In tr, this message translates to:
  /// **'Bakiyeye Ekle'**
  String get addToBalance;

  /// No description provided for @withdrawFromBalance.
  ///
  /// In tr, this message translates to:
  /// **'Bakiyeden Çek'**
  String get withdrawFromBalance;

  /// No description provided for @noCashMovements.
  ///
  /// In tr, this message translates to:
  /// **'Henüz nakit hareketi yok. İlk TL bakiyenizi “Para Ekle” ile oluşturabilirsiniz.'**
  String get noCashMovements;

  /// No description provided for @mixed.
  ///
  /// In tr, this message translates to:
  /// **'Karma'**
  String get mixed;

  /// No description provided for @liveMarketDataLoading.
  ///
  /// In tr, this message translates to:
  /// **'Canlı piyasa verisi alınıyor...'**
  String get liveMarketDataLoading;

  /// No description provided for @livePriceUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'Bu varlık için canlı fiyat henüz alınamadı.'**
  String get livePriceUnavailable;

  /// No description provided for @currencyMismatch.
  ///
  /// In tr, this message translates to:
  /// **'Maliyet ve canlı fiyat farklı para birimlerinde.'**
  String get currencyMismatch;

  /// No description provided for @priceLoading.
  ///
  /// In tr, this message translates to:
  /// **'Fiyat alınıyor...'**
  String get priceLoading;

  /// No description provided for @noLivePrice.
  ///
  /// In tr, this message translates to:
  /// **'Canlı fiyat yok'**
  String get noLivePrice;

  /// No description provided for @sevenDays.
  ///
  /// In tr, this message translates to:
  /// **'7 Gün'**
  String get sevenDays;

  /// No description provided for @oneMonth.
  ///
  /// In tr, this message translates to:
  /// **'1 Ay'**
  String get oneMonth;

  /// No description provided for @threeMonths.
  ///
  /// In tr, this message translates to:
  /// **'3 Ay'**
  String get threeMonths;

  /// No description provided for @sixMonths.
  ///
  /// In tr, this message translates to:
  /// **'6 Ay'**
  String get sixMonths;

  /// No description provided for @custom.
  ///
  /// In tr, this message translates to:
  /// **'Özel'**
  String get custom;

  /// No description provided for @dateRange.
  ///
  /// In tr, this message translates to:
  /// **'Tarih Aralığı Seç'**
  String get dateRange;

  /// No description provided for @start.
  ///
  /// In tr, this message translates to:
  /// **'Başlangıç'**
  String get start;

  /// No description provided for @end.
  ///
  /// In tr, this message translates to:
  /// **'Bitiş'**
  String get end;

  /// No description provided for @notSelected.
  ///
  /// In tr, this message translates to:
  /// **'Seçilmedi'**
  String get notSelected;

  /// No description provided for @applyDateRange.
  ///
  /// In tr, this message translates to:
  /// **'Tarih Aralığını Uygula'**
  String get applyDateRange;

  /// No description provided for @transactionRecordsFound.
  ///
  /// In tr, this message translates to:
  /// **'{count} işlem kaydı bulundu.'**
  String transactionRecordsFound(Object count);

  /// No description provided for @noTransactionRecords.
  ///
  /// In tr, this message translates to:
  /// **'İşlem kaydı bulunamadı.'**
  String get noTransactionRecords;

  /// No description provided for @view.
  ///
  /// In tr, this message translates to:
  /// **'Görüntüle'**
  String get view;

  /// No description provided for @transactionAmount.
  ///
  /// In tr, this message translates to:
  /// **'İşlem Tutarı'**
  String get transactionAmount;

  /// No description provided for @unitPrice.
  ///
  /// In tr, this message translates to:
  /// **'Birim Fiyat'**
  String get unitPrice;

  /// No description provided for @transactionDate.
  ///
  /// In tr, this message translates to:
  /// **'İşlem Tarihi'**
  String get transactionDate;

  /// No description provided for @transactionType.
  ///
  /// In tr, this message translates to:
  /// **'İşlem Türü'**
  String get transactionType;

  /// No description provided for @note.
  ///
  /// In tr, this message translates to:
  /// **'Not'**
  String get note;

  /// No description provided for @editTransaction.
  ///
  /// In tr, this message translates to:
  /// **'İşlemi Düzenle'**
  String get editTransaction;

  /// No description provided for @deleteTransaction.
  ///
  /// In tr, this message translates to:
  /// **'İşlemi Sil'**
  String get deleteTransaction;

  /// No description provided for @deleteTransactionQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Bu işlem kalıcı olarak silinecek. Devam etmek istiyor musunuz?'**
  String get deleteTransactionQuestion;

  /// No description provided for @transactionDeleted.
  ///
  /// In tr, this message translates to:
  /// **'İşlem silindi.'**
  String get transactionDeleted;

  /// No description provided for @changeHistory.
  ///
  /// In tr, this message translates to:
  /// **'Değişiklik Geçmişi'**
  String get changeHistory;

  /// No description provided for @lastEdit.
  ///
  /// In tr, this message translates to:
  /// **'Son düzenleme'**
  String get lastEdit;

  /// No description provided for @editedWithoutHistory.
  ///
  /// In tr, this message translates to:
  /// **'Bu işlem düzenlendi. Önceki değişiklik ayrıntısı kaydedilmemiş.'**
  String get editedWithoutHistory;

  /// No description provided for @previousTransactionVersion.
  ///
  /// In tr, this message translates to:
  /// **'İşlemin Önceki Hali'**
  String get previousTransactionVersion;

  /// No description provided for @newTransactionVersion.
  ///
  /// In tr, this message translates to:
  /// **'İşlemin Yeni Hali'**
  String get newTransactionVersion;

  /// No description provided for @transactionDetail.
  ///
  /// In tr, this message translates to:
  /// **'İşlem Detayı'**
  String get transactionDetail;

  /// No description provided for @myPortfolio.
  ///
  /// In tr, this message translates to:
  /// **'Portföyüm'**
  String get myPortfolio;

  /// No description provided for @assetSearchLabel.
  ///
  /// In tr, this message translates to:
  /// **'Varlık ara'**
  String get assetSearchLabel;

  /// No description provided for @assetSearchHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: ASELS, USD, Altın...'**
  String get assetSearchHint;

  /// No description provided for @clearAsset.
  ///
  /// In tr, this message translates to:
  /// **'Varlığı temizle'**
  String get clearAsset;

  /// No description provided for @requiredField.
  ///
  /// In tr, this message translates to:
  /// **'Bu alan zorunlu.'**
  String get requiredField;

  /// No description provided for @enterValidNumber.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli bir sayı gir.'**
  String get enterValidNumber;

  /// No description provided for @salesProceeds.
  ///
  /// In tr, this message translates to:
  /// **'Satış geliri'**
  String get salesProceeds;

  /// No description provided for @transferToTryCash.
  ///
  /// In tr, this message translates to:
  /// **'TL Nakde Aktar'**
  String get transferToTryCash;

  /// No description provided for @outsidePortfolio.
  ///
  /// In tr, this message translates to:
  /// **'Portföy Dışına'**
  String get outsidePortfolio;

  /// No description provided for @currentTryCash.
  ///
  /// In tr, this message translates to:
  /// **'Güncel TL nakit'**
  String get currentTryCash;

  /// No description provided for @insufficient.
  ///
  /// In tr, this message translates to:
  /// **'Yetersiz'**
  String get insufficient;

  /// No description provided for @afterTransaction.
  ///
  /// In tr, this message translates to:
  /// **'Sonra'**
  String get afterTransaction;

  /// No description provided for @externalSourceNoCashImpact.
  ///
  /// In tr, this message translates to:
  /// **'Dış kaynak seçildi; TL nakit etkilenmez.'**
  String get externalSourceNoCashImpact;

  /// No description provided for @calculatingTryEquivalent.
  ///
  /// In tr, this message translates to:
  /// **'Güncel kurla TL karşılığı hesaplanıyor…'**
  String get calculatingTryEquivalent;

  /// No description provided for @approximateCashDeduction.
  ///
  /// In tr, this message translates to:
  /// **'TL nakitten düşecek yaklaşık tutar'**
  String get approximateCashDeduction;

  /// No description provided for @addNoteHint.
  ///
  /// In tr, this message translates to:
  /// **'Not ekleyin...'**
  String get addNoteHint;

  /// No description provided for @saving.
  ///
  /// In tr, this message translates to:
  /// **'Kaydediliyor...'**
  String get saving;

  /// No description provided for @transactionSaved.
  ///
  /// In tr, this message translates to:
  /// **'İşlem kaydedildi'**
  String get transactionSaved;

  /// No description provided for @saveTransaction.
  ///
  /// In tr, this message translates to:
  /// **'Yeni İşlemi Kaydet'**
  String get saveTransaction;

  /// No description provided for @transactionCouldNotBeSaved.
  ///
  /// In tr, this message translates to:
  /// **'İşlem kaydedilemedi'**
  String get transactionCouldNotBeSaved;

  /// No description provided for @selectTransactionDate.
  ///
  /// In tr, this message translates to:
  /// **'İşlem Tarihi Seç'**
  String get selectTransactionDate;

  /// No description provided for @applyDate.
  ///
  /// In tr, this message translates to:
  /// **'Tarihi Uygula'**
  String get applyDate;

  /// No description provided for @priceAlerts.
  ///
  /// In tr, this message translates to:
  /// **'Fiyat Alarmları'**
  String get priceAlerts;

  /// No description provided for @deleteAlertQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Alarm silinsin mi?'**
  String get deleteAlertQuestion;

  /// No description provided for @deleteAlertDescription.
  ///
  /// In tr, this message translates to:
  /// **'Bu varlığın fiyat alarmı kaldırılacak.'**
  String get deleteAlertDescription;

  /// No description provided for @checkPricesNow.
  ///
  /// In tr, this message translates to:
  /// **'Fiyatları şimdi kontrol et'**
  String get checkPricesNow;

  /// No description provided for @noPriceAlerts.
  ///
  /// In tr, this message translates to:
  /// **'Henüz fiyat alarmın yok'**
  String get noPriceAlerts;

  /// No description provided for @noPriceAlertsDescription.
  ///
  /// In tr, this message translates to:
  /// **'Bir varlık seçip üst ve alt fiyat seviyeleri için ayrı alarmlar oluşturabilirsin.'**
  String get noPriceAlertsDescription;

  /// No description provided for @addFirstAlert.
  ///
  /// In tr, this message translates to:
  /// **'İlk Alarmı Ekle'**
  String get addFirstAlert;

  /// No description provided for @myAlerts.
  ///
  /// In tr, this message translates to:
  /// **'Alarmlarım'**
  String get myAlerts;

  /// No description provided for @alertCheckingInfo.
  ///
  /// In tr, this message translates to:
  /// **'Alarmlar uygulama açıldığında ve fiyatlar yenilendiğinde kontrol edilir. Kesintisiz arka plan takibi ileride sunucu bildirimiyle etkinleştirilecek.'**
  String get alertCheckingInfo;

  /// No description provided for @addAlert.
  ///
  /// In tr, this message translates to:
  /// **'Alarm Ekle'**
  String get addAlert;

  /// No description provided for @priceTracking.
  ///
  /// In tr, this message translates to:
  /// **'Fiyat Takibi'**
  String get priceTracking;

  /// No description provided for @activeAlerts.
  ///
  /// In tr, this message translates to:
  /// **'aktif'**
  String get activeAlerts;

  /// No description provided for @totalAlerts.
  ///
  /// In tr, this message translates to:
  /// **'toplam alarm'**
  String get totalAlerts;

  /// No description provided for @aboveTarget.
  ///
  /// In tr, this message translates to:
  /// **'Üstüne çıkarsa'**
  String get aboveTarget;

  /// No description provided for @belowTarget.
  ///
  /// In tr, this message translates to:
  /// **'Altına inerse'**
  String get belowTarget;

  /// No description provided for @once.
  ///
  /// In tr, this message translates to:
  /// **'Tek seferlik'**
  String get once;

  /// No description provided for @everyThresholdCrossing.
  ///
  /// In tr, this message translates to:
  /// **'Her yeni eşik geçişinde'**
  String get everyThresholdCrossing;

  /// No description provided for @deleteAlert.
  ///
  /// In tr, this message translates to:
  /// **'Alarmı sil'**
  String get deleteAlert;

  /// No description provided for @newPriceAlert.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Fiyat Alarmı'**
  String get newPriceAlert;

  /// No description provided for @selectAssetFromList.
  ///
  /// In tr, this message translates to:
  /// **'Listeden bir varlık seç.'**
  String get selectAssetFromList;

  /// No description provided for @checkAssetAndTargetPrice.
  ///
  /// In tr, this message translates to:
  /// **'Varlık ve hedef fiyat alanlarını kontrol et.'**
  String get checkAssetAndTargetPrice;

  /// No description provided for @alertCouldNotBeSaved.
  ///
  /// In tr, this message translates to:
  /// **'Alarm kaydedilemedi'**
  String get alertCouldNotBeSaved;

  /// No description provided for @livePriceLoading.
  ///
  /// In tr, this message translates to:
  /// **'Canlı fiyat alınıyor...'**
  String get livePriceLoading;

  /// No description provided for @manualTargetPrice.
  ///
  /// In tr, this message translates to:
  /// **'Canlı fiyat alınamadı; hedefi elle girebilirsin.'**
  String get manualTargetPrice;

  /// No description provided for @currentPrice.
  ///
  /// In tr, this message translates to:
  /// **'Güncel fiyat'**
  String get currentPrice;

  /// No description provided for @targetPrice.
  ///
  /// In tr, this message translates to:
  /// **'Hedef fiyat'**
  String get targetPrice;

  /// No description provided for @enterValidTargetPrice.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli bir hedef fiyat gir.'**
  String get enterValidTargetPrice;

  /// No description provided for @notificationFrequency.
  ///
  /// In tr, this message translates to:
  /// **'Bildirim sıklığı'**
  String get notificationFrequency;

  /// No description provided for @notifyOnceAndDisable.
  ///
  /// In tr, this message translates to:
  /// **'Bir kez bildir ve alarmı kapat'**
  String get notifyOnceAndDisable;

  /// No description provided for @notifyEveryCrossing.
  ///
  /// In tr, this message translates to:
  /// **'Her yeni eşik geçişinde bildir'**
  String get notifyEveryCrossing;

  /// No description provided for @saveAlert.
  ///
  /// In tr, this message translates to:
  /// **'Alarmı Kaydet'**
  String get saveAlert;

  /// No description provided for @categories.
  ///
  /// In tr, this message translates to:
  /// **'kategori'**
  String get categories;

  /// No description provided for @totalCategoryValue.
  ///
  /// In tr, this message translates to:
  /// **'Toplam kategori değeri'**
  String get totalCategoryValue;

  /// No description provided for @quantityDescending.
  ///
  /// In tr, this message translates to:
  /// **'Adet ↓: Azalan'**
  String get quantityDescending;

  /// No description provided for @quantityAscending.
  ///
  /// In tr, this message translates to:
  /// **'Adet ↑: Yükselen'**
  String get quantityAscending;

  /// No description provided for @costDescending.
  ///
  /// In tr, this message translates to:
  /// **'Maliyet ↓: Azalan'**
  String get costDescending;

  /// No description provided for @costAscending.
  ///
  /// In tr, this message translates to:
  /// **'Maliyet ↑: Yükselen'**
  String get costAscending;

  /// No description provided for @liveData.
  ///
  /// In tr, this message translates to:
  /// **'Canlı veri'**
  String get liveData;

  /// No description provided for @catalogReady.
  ///
  /// In tr, this message translates to:
  /// **'Katalog hazır'**
  String get catalogReady;

  /// No description provided for @comingSoon.
  ///
  /// In tr, this message translates to:
  /// **'Yakında'**
  String get comingSoon;

  /// No description provided for @marketsMoving.
  ///
  /// In tr, this message translates to:
  /// **'Piyasalar hareket halinde'**
  String get marketsMoving;

  /// No description provided for @marketInformationNotice.
  ///
  /// In tr, this message translates to:
  /// **'Bu ekran bilgilendirme amaçlıdır. Daha fazla yatırım aracı bulmak ve işlem eklemek için İşlem ekranındaki aramayı kullanabilirsiniz.'**
  String get marketInformationNotice;

  /// No description provided for @dataUpdating.
  ///
  /// In tr, this message translates to:
  /// **'Veriler güncelleniyor'**
  String get dataUpdating;

  /// No description provided for @refreshMarket.
  ///
  /// In tr, this message translates to:
  /// **'Piyasayı yenile'**
  String get refreshMarket;

  /// No description provided for @favorites.
  ///
  /// In tr, this message translates to:
  /// **'Favoriler'**
  String get favorites;

  /// No description provided for @usa.
  ///
  /// In tr, this message translates to:
  /// **'ABD'**
  String get usa;

  /// No description provided for @metal.
  ///
  /// In tr, this message translates to:
  /// **'Metal'**
  String get metal;

  /// No description provided for @removeFromFavorites.
  ///
  /// In tr, this message translates to:
  /// **'Favorilerden çıkar'**
  String get removeFromFavorites;

  /// No description provided for @addToFavorites.
  ///
  /// In tr, this message translates to:
  /// **'Favorilere ekle'**
  String get addToFavorites;

  /// No description provided for @portfolioAiScore.
  ///
  /// In tr, this message translates to:
  /// **'Portföy AI Skoru'**
  String get portfolioAiScore;

  /// No description provided for @attentionRequired.
  ///
  /// In tr, this message translates to:
  /// **'Dikkat Gerekli'**
  String get attentionRequired;

  /// No description provided for @good.
  ///
  /// In tr, this message translates to:
  /// **'İyi'**
  String get good;

  /// No description provided for @stable.
  ///
  /// In tr, this message translates to:
  /// **'Stabil'**
  String get stable;

  /// No description provided for @aiStrongMessage.
  ///
  /// In tr, this message translates to:
  /// **'AI bugün portföyünü güçlü buluyor.'**
  String get aiStrongMessage;

  /// No description provided for @aiImprovementMessage.
  ///
  /// In tr, this message translates to:
  /// **'AI portföyünde iyileştirilebilecek alanlar görüyor.'**
  String get aiImprovementMessage;

  /// No description provided for @aiRiskMessage.
  ///
  /// In tr, this message translates to:
  /// **'AI portföyünde dikkat edilmesi gereken riskler görüyor.'**
  String get aiRiskMessage;

  /// No description provided for @reviewPortfolioTogether.
  ///
  /// In tr, this message translates to:
  /// **'Portföyünü birlikte değerlendirelim'**
  String get reviewPortfolioTogether;

  /// No description provided for @distributionBalance.
  ///
  /// In tr, this message translates to:
  /// **'Dağılım Dengesi'**
  String get distributionBalance;

  /// No description provided for @askAiToBalancePortfolio.
  ///
  /// In tr, this message translates to:
  /// **'Portföyünü dengelemek için MyFin AI’ye sor'**
  String get askAiToBalancePortfolio;

  /// No description provided for @reduceConcentrationQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Yoğunluğu nasıl azaltabilirim?'**
  String get reduceConcentrationQuestion;

  /// No description provided for @balancedDistributionQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Daha dengeli dağılım nasıl olur?'**
  String get balancedDistributionQuestion;

  /// No description provided for @searchResults.
  ///
  /// In tr, this message translates to:
  /// **'Arama Sonuçları'**
  String get searchResults;

  /// No description provided for @minimumTwoCharacters.
  ///
  /// In tr, this message translates to:
  /// **'Aramak için en az 2 harf yazın.'**
  String get minimumTwoCharacters;

  /// No description provided for @noAssetsToDisplay.
  ///
  /// In tr, this message translates to:
  /// **'Bu bölümde gösterilecek varlık bulunamadı.'**
  String get noAssetsToDisplay;

  /// No description provided for @marketMood.
  ///
  /// In tr, this message translates to:
  /// **'Market Mood'**
  String get marketMood;

  /// No description provided for @marketRiskAppetite.
  ///
  /// In tr, this message translates to:
  /// **'Küresel ve yerel piyasa risk iştahı'**
  String get marketRiskAppetite;

  /// No description provided for @marketIndicatorsLoading.
  ///
  /// In tr, this message translates to:
  /// **'Piyasa göstergeleri yükleniyor...'**
  String get marketIndicatorsLoading;

  /// No description provided for @marketBreadth.
  ///
  /// In tr, this message translates to:
  /// **'Piyasa genişliği'**
  String get marketBreadth;

  /// No description provided for @dataConfidence.
  ///
  /// In tr, this message translates to:
  /// **'Veri güveni'**
  String get dataConfidence;

  /// No description provided for @coverage.
  ///
  /// In tr, this message translates to:
  /// **'Kapsam'**
  String get coverage;

  /// No description provided for @indicatorCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} gösterge'**
  String indicatorCount(int count);

  /// No description provided for @featuredIndicators.
  ///
  /// In tr, this message translates to:
  /// **'Öne çıkan göstergeler'**
  String get featuredIndicators;

  /// No description provided for @limitedDataNotice.
  ///
  /// In tr, this message translates to:
  /// **'Veri kapsamı sınırlı; sonuç ön değerlendirme niteliğindedir.'**
  String get limitedDataNotice;

  /// No description provided for @marketMoodMethod.
  ///
  /// In tr, this message translates to:
  /// **'BIST, küresel endeksler, kripto, altın ve kur sinyallerinden hesaplanır.'**
  String get marketMoodMethod;

  /// No description provided for @aiDecision.
  ///
  /// In tr, this message translates to:
  /// **'AI Kararı'**
  String get aiDecision;

  /// No description provided for @strengths.
  ///
  /// In tr, this message translates to:
  /// **'Güçlü Yönler'**
  String get strengths;

  /// No description provided for @riskLevel.
  ///
  /// In tr, this message translates to:
  /// **'Risk Seviyesi'**
  String get riskLevel;

  /// No description provided for @investmentStyle.
  ///
  /// In tr, this message translates to:
  /// **'Yatırım Stili'**
  String get investmentStyle;

  /// No description provided for @aiTimeline.
  ///
  /// In tr, this message translates to:
  /// **'AI Zaman Çizelgesi'**
  String get aiTimeline;

  /// No description provided for @noTimelineData.
  ///
  /// In tr, this message translates to:
  /// **'Henüz zaman çizelgesi verisi yok.'**
  String get noTimelineData;

  /// No description provided for @aiRecommendations.
  ///
  /// In tr, this message translates to:
  /// **'AI Önerileri'**
  String get aiRecommendations;

  /// No description provided for @noRecommendations.
  ///
  /// In tr, this message translates to:
  /// **'Öneri bulunmuyor.'**
  String get noRecommendations;

  /// No description provided for @priceUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'Fiyat bulunamadı'**
  String get priceUnavailable;

  /// No description provided for @dataUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'Veri alınamadı'**
  String get dataUnavailable;

  /// No description provided for @marketDataLoadError.
  ///
  /// In tr, this message translates to:
  /// **'Piyasa verileri alınamadı.'**
  String get marketDataLoadError;

  /// No description provided for @anomalousDataExcluded.
  ///
  /// In tr, this message translates to:
  /// **'{indicators} için anormal günlük veri algılandı; skora dahil edilmedi.'**
  String anomalousDataExcluded(String indicators);

  /// No description provided for @strongRiskAppetite.
  ///
  /// In tr, this message translates to:
  /// **'Güçlü Risk İştahı'**
  String get strongRiskAppetite;

  /// No description provided for @riskAppetite.
  ///
  /// In tr, this message translates to:
  /// **'Risk İştahı'**
  String get riskAppetite;

  /// No description provided for @neutral.
  ///
  /// In tr, this message translates to:
  /// **'Nötr'**
  String get neutral;

  /// No description provided for @cautious.
  ///
  /// In tr, this message translates to:
  /// **'Temkinli'**
  String get cautious;

  /// No description provided for @riskOff.
  ///
  /// In tr, this message translates to:
  /// **'Riskten Kaçış'**
  String get riskOff;

  /// No description provided for @insufficientData.
  ///
  /// In tr, this message translates to:
  /// **'Yetersiz Veri'**
  String get insufficientData;

  /// No description provided for @myProfile.
  ///
  /// In tr, this message translates to:
  /// **'Profilim'**
  String get myProfile;

  /// No description provided for @emailNotFound.
  ///
  /// In tr, this message translates to:
  /// **'E-posta bulunamadı'**
  String get emailNotFound;

  /// No description provided for @standardMembership.
  ///
  /// In tr, this message translates to:
  /// **'Standart üyelik'**
  String get standardMembership;

  /// No description provided for @personalInformation.
  ///
  /// In tr, this message translates to:
  /// **'Kişisel bilgiler'**
  String get personalInformation;

  /// No description provided for @profileUpdated.
  ///
  /// In tr, this message translates to:
  /// **'Profil bilgilerin güncellendi.'**
  String get profileUpdated;

  /// No description provided for @profileUpdateFailed.
  ///
  /// In tr, this message translates to:
  /// **'Profil güncellenemedi. Lütfen tekrar dene.'**
  String get profileUpdateFailed;

  /// No description provided for @fullNameTooShort.
  ///
  /// In tr, this message translates to:
  /// **'Ad soyad en az 2 karakter olmalı.'**
  String get fullNameTooShort;

  /// No description provided for @fullNameTooLong.
  ///
  /// In tr, this message translates to:
  /// **'Ad soyad en fazla 60 karakter olabilir.'**
  String get fullNameTooLong;

  /// No description provided for @emailIdentityDescription.
  ///
  /// In tr, this message translates to:
  /// **'E-posta adresi hesap kimliğin olarak kullanılır.'**
  String get emailIdentityDescription;

  /// No description provided for @newPortfolioProfile.
  ///
  /// In tr, this message translates to:
  /// **'Yeni portföy profili'**
  String get newPortfolioProfile;

  /// No description provided for @editProfile.
  ///
  /// In tr, this message translates to:
  /// **'Profili düzenle'**
  String get editProfile;

  /// No description provided for @profileName.
  ///
  /// In tr, this message translates to:
  /// **'Profil adı'**
  String get profileName;

  /// No description provided for @profileNameExample.
  ///
  /// In tr, this message translates to:
  /// **'Örn. Eşimin Hesabı'**
  String get profileNameExample;

  /// No description provided for @icon.
  ///
  /// In tr, this message translates to:
  /// **'İkon'**
  String get icon;

  /// No description provided for @color.
  ///
  /// In tr, this message translates to:
  /// **'Renk'**
  String get color;

  /// No description provided for @lockThisProfile.
  ///
  /// In tr, this message translates to:
  /// **'Bu profili kilitle'**
  String get lockThisProfile;

  /// No description provided for @optionalSixDigitPin.
  ///
  /// In tr, this message translates to:
  /// **'İsteğe bağlı 6 haneli PIN'**
  String get optionalSixDigitPin;

  /// No description provided for @sixDigitPin.
  ///
  /// In tr, this message translates to:
  /// **'6 haneli PIN'**
  String get sixDigitPin;

  /// No description provided for @repeatPin.
  ///
  /// In tr, this message translates to:
  /// **'PIN’i tekrar girin'**
  String get repeatPin;

  /// No description provided for @allowBiometricUnlock.
  ///
  /// In tr, this message translates to:
  /// **'Biyometriyle açmaya izin ver'**
  String get allowBiometricUnlock;

  /// No description provided for @pinMustBeSixDigits.
  ///
  /// In tr, this message translates to:
  /// **'PIN 6 haneli olmalıdır.'**
  String get pinMustBeSixDigits;

  /// No description provided for @pinsDoNotMatch.
  ///
  /// In tr, this message translates to:
  /// **'PIN’ler eşleşmiyor.'**
  String get pinsDoNotMatch;

  /// No description provided for @createProfile.
  ///
  /// In tr, this message translates to:
  /// **'Profil Oluştur'**
  String get createProfile;

  /// No description provided for @save.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get save;

  /// No description provided for @portfolioProfilesDescription.
  ///
  /// In tr, this message translates to:
  /// **'Her profilin portföyü, nakdi, işlemleri ve analizleri tamamen ayrıdır.'**
  String get portfolioProfilesDescription;

  /// No description provided for @defaultProfile.
  ///
  /// In tr, this message translates to:
  /// **'Varsayılan profil'**
  String get defaultProfile;

  /// No description provided for @activeProfileStatus.
  ///
  /// In tr, this message translates to:
  /// **'Aktif profil'**
  String get activeProfileStatus;

  /// No description provided for @independentPortfolio.
  ///
  /// In tr, this message translates to:
  /// **'Bağımsız portföy'**
  String get independentPortfolio;

  /// No description provided for @profileLock.
  ///
  /// In tr, this message translates to:
  /// **'Profil Kilidi'**
  String get profileLock;

  /// No description provided for @createNewProfile.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Profil Oluştur'**
  String get createNewProfile;

  /// No description provided for @performanceReport.
  ///
  /// In tr, this message translates to:
  /// **'Performans Raporu'**
  String get performanceReport;

  /// No description provided for @today.
  ///
  /// In tr, this message translates to:
  /// **'Bugün'**
  String get today;

  /// No description provided for @threeDays.
  ///
  /// In tr, this message translates to:
  /// **'3 Gün'**
  String get threeDays;

  /// No description provided for @sevenDayRange.
  ///
  /// In tr, this message translates to:
  /// **'7 Gün'**
  String get sevenDayRange;

  /// No description provided for @oneMonthRange.
  ///
  /// In tr, this message translates to:
  /// **'1 Ay'**
  String get oneMonthRange;

  /// No description provided for @performanceDateRange.
  ///
  /// In tr, this message translates to:
  /// **'Performans tarih aralığı'**
  String get performanceDateRange;

  /// No description provided for @reportCreateFailed.
  ///
  /// In tr, this message translates to:
  /// **'Rapor oluşturulamadı: {error}'**
  String reportCreateFailed(String error);

  /// No description provided for @rangePerformance.
  ///
  /// In tr, this message translates to:
  /// **'{range} performansı'**
  String rangePerformance(String range);

  /// No description provided for @actualDailyPortfolioCloses.
  ///
  /// In tr, this message translates to:
  /// **'Gerçek günlük portföy kapanışları.'**
  String get actualDailyPortfolioCloses;

  /// No description provided for @totalProfitLoss.
  ///
  /// In tr, this message translates to:
  /// **'Toplam Kâr / Zarar'**
  String get totalProfitLoss;

  /// No description provided for @returnRate.
  ///
  /// In tr, this message translates to:
  /// **'Getiri Oranı'**
  String get returnRate;

  /// No description provided for @netCapitalMovement.
  ///
  /// In tr, this message translates to:
  /// **'Net Sermaye Hareketi'**
  String get netCapitalMovement;

  /// No description provided for @trackedAssets.
  ///
  /// In tr, this message translates to:
  /// **'İzlenen Varlık'**
  String get trackedAssets;

  /// No description provided for @smartFinanceChat.
  ///
  /// In tr, this message translates to:
  /// **'Akıllı finans sohbeti'**
  String get smartFinanceChat;

  /// No description provided for @smartFinanceChatDescription.
  ///
  /// In tr, this message translates to:
  /// **'Portföyünü yorumlat, riskleri gör, piyasa gelişmelerini sadeleştir ve kararlarını daha bilinçli al.'**
  String get smartFinanceChatDescription;

  /// No description provided for @scanPortfolioNews.
  ///
  /// In tr, this message translates to:
  /// **'Portföy haberlerini tara'**
  String get scanPortfolioNews;

  /// No description provided for @tapToAsk.
  ///
  /// In tr, this message translates to:
  /// **'Sormak için dokun'**
  String get tapToAsk;

  /// No description provided for @distributionChart.
  ///
  /// In tr, this message translates to:
  /// **'Dağılım grafiği'**
  String get distributionChart;

  /// No description provided for @profitLossChart.
  ///
  /// In tr, this message translates to:
  /// **'Kâr/zarar grafiği'**
  String get profitLossChart;

  /// No description provided for @askMyFinAiHint.
  ///
  /// In tr, this message translates to:
  /// **'MyFin AI’ya sor...'**
  String get askMyFinAiHint;

  /// No description provided for @profitLossDetail.
  ///
  /// In tr, this message translates to:
  /// **'Kâr / Zarar Detayı'**
  String get profitLossDetail;

  /// No description provided for @portfolioDataUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'Portföy verisi alınamadı.'**
  String get portfolioDataUnavailable;

  /// No description provided for @noAssetsForPerformance.
  ///
  /// In tr, this message translates to:
  /// **'Performansı gösterilecek varlık bulunmuyor.'**
  String get noAssetsForPerformance;

  /// No description provided for @winners.
  ///
  /// In tr, this message translates to:
  /// **'Kazandıran'**
  String get winners;

  /// No description provided for @losers.
  ///
  /// In tr, this message translates to:
  /// **'Kaybettiren'**
  String get losers;

  /// No description provided for @assetPerformance.
  ///
  /// In tr, this message translates to:
  /// **'Varlık Performansı'**
  String get assetPerformance;

  /// No description provided for @price.
  ///
  /// In tr, this message translates to:
  /// **'Fiyat'**
  String get price;

  /// No description provided for @sortHighestToLowest.
  ///
  /// In tr, this message translates to:
  /// **'En yüksekten en düşüğe'**
  String get sortHighestToLowest;

  /// No description provided for @sortLowestToHighest.
  ///
  /// In tr, this message translates to:
  /// **'En düşükten en yükseğe'**
  String get sortLowestToHighest;

  /// No description provided for @noAssetsForFilter.
  ///
  /// In tr, this message translates to:
  /// **'Bu filtreye uygun varlık bulunmuyor.'**
  String get noAssetsForFilter;

  /// No description provided for @currentPortfolioValue.
  ///
  /// In tr, this message translates to:
  /// **'Güncel portföy değeri {value}'**
  String currentPortfolioValue(String value);

  /// No description provided for @edited.
  ///
  /// In tr, this message translates to:
  /// **'Düzenlendi'**
  String get edited;

  /// No description provided for @profileSaveFailed.
  ///
  /// In tr, this message translates to:
  /// **'Profil kaydedilemedi: {error}'**
  String profileSaveFailed(String error);

  /// No description provided for @deleteProfileQuestion.
  ///
  /// In tr, this message translates to:
  /// **'{name} silinsin mi?'**
  String deleteProfileQuestion(String name);

  /// No description provided for @deleteProfileWarning.
  ///
  /// In tr, this message translates to:
  /// **'Bu profile ait portföy, işlemler, nakit ve geçmiş verileri silinir. Bu işlem geri alınamaz.'**
  String get deleteProfileWarning;

  /// No description provided for @deleteProfile.
  ///
  /// In tr, this message translates to:
  /// **'Profili Sil'**
  String get deleteProfile;

  /// No description provided for @profileLockTitle.
  ///
  /// In tr, this message translates to:
  /// **'{name} profil kilidi'**
  String profileLockTitle(String name);

  /// No description provided for @profileLockDescription.
  ///
  /// In tr, this message translates to:
  /// **'PIN’i değiştirebilir veya bu profil için kilidi kaldırabilirsiniz.'**
  String get profileLockDescription;

  /// No description provided for @forgotPin.
  ///
  /// In tr, this message translates to:
  /// **'PIN’i Unuttum'**
  String get forgotPin;

  /// No description provided for @removeLock.
  ///
  /// In tr, this message translates to:
  /// **'Kilidi Kaldır'**
  String get removeLock;

  /// No description provided for @changePin.
  ///
  /// In tr, this message translates to:
  /// **'PIN’i Değiştir'**
  String get changePin;

  /// No description provided for @profileLockRemoved.
  ///
  /// In tr, this message translates to:
  /// **'Profil kilidi kaldırıldı.'**
  String get profileLockRemoved;

  /// No description provided for @setNewPin.
  ///
  /// In tr, this message translates to:
  /// **'Yeni PIN belirle'**
  String get setNewPin;

  /// No description provided for @addProfileLock.
  ///
  /// In tr, this message translates to:
  /// **'Profil kilidi ekle'**
  String get addProfileLock;

  /// No description provided for @setPinForProfile.
  ///
  /// In tr, this message translates to:
  /// **'{name} için 6 haneli bir PIN belirleyin.'**
  String setPinForProfile(String name);

  /// No description provided for @saveLock.
  ///
  /// In tr, this message translates to:
  /// **'Kilidi Kaydet'**
  String get saveLock;

  /// No description provided for @profileLockEnabled.
  ///
  /// In tr, this message translates to:
  /// **'Profil kilidi etkinleştirildi.'**
  String get profileLockEnabled;

  /// No description provided for @profileLocked.
  ///
  /// In tr, this message translates to:
  /// **'{name} kilitli'**
  String profileLocked(String name);

  /// No description provided for @invalidPin.
  ///
  /// In tr, this message translates to:
  /// **'PIN hatalı.'**
  String get invalidPin;

  /// No description provided for @profilePin.
  ///
  /// In tr, this message translates to:
  /// **'Profil PIN’i'**
  String get profilePin;

  /// No description provided for @unlockProfile.
  ///
  /// In tr, this message translates to:
  /// **'Profili Aç'**
  String get unlockProfile;

  /// No description provided for @resetPin.
  ///
  /// In tr, this message translates to:
  /// **'PIN’i Sıfırla'**
  String get resetPin;

  /// No description provided for @quantityWithUnit.
  ///
  /// In tr, this message translates to:
  /// **'{quantity} adet'**
  String quantityWithUnit(String quantity);

  /// No description provided for @couldNotCalculate.
  ///
  /// In tr, this message translates to:
  /// **'Hesaplanamadı'**
  String get couldNotCalculate;

  /// No description provided for @contactUs.
  ///
  /// In tr, this message translates to:
  /// **'Bize Ulaşın'**
  String get contactUs;

  /// No description provided for @contactSettingsSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Soru, öneri veya sorununu bize ilet'**
  String get contactSettingsSubtitle;

  /// No description provided for @contactTitle.
  ///
  /// In tr, this message translates to:
  /// **'Nasıl yardımcı olabiliriz?'**
  String get contactTitle;

  /// No description provided for @contactDescription.
  ///
  /// In tr, this message translates to:
  /// **'Mesajını ekibimize güvenli biçimde ilet. Yanıtı aşağıda belirttiğin e-posta adresine göndereceğiz.'**
  String get contactDescription;

  /// No description provided for @contactReplyEmail.
  ///
  /// In tr, this message translates to:
  /// **'Yanıt e-postası'**
  String get contactReplyEmail;

  /// No description provided for @contactSubject.
  ///
  /// In tr, this message translates to:
  /// **'Konu'**
  String get contactSubject;

  /// No description provided for @contactCategoryFeedback.
  ///
  /// In tr, this message translates to:
  /// **'Genel geri bildirim'**
  String get contactCategoryFeedback;

  /// No description provided for @contactCategoryTechnical.
  ///
  /// In tr, this message translates to:
  /// **'Teknik sorun'**
  String get contactCategoryTechnical;

  /// No description provided for @contactCategoryAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesap ve güvenlik'**
  String get contactCategoryAccount;

  /// No description provided for @contactCategorySuggestion.
  ///
  /// In tr, this message translates to:
  /// **'Öneri ve özellik talebi'**
  String get contactCategorySuggestion;

  /// No description provided for @contactMessage.
  ///
  /// In tr, this message translates to:
  /// **'Mesajın'**
  String get contactMessage;

  /// No description provided for @contactNameRequired.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen adını ve soyadını yaz.'**
  String get contactNameRequired;

  /// No description provided for @contactMessageRequired.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj en az 10 karakter olmalı.'**
  String get contactMessageRequired;

  /// No description provided for @contactPrivacyNote.
  ///
  /// In tr, this message translates to:
  /// **'İletişim bilgilerin yalnızca bu talebi yanıtlamak için kullanılır. Alıcı adresi güvenlik nedeniyle uygulamada gösterilmez.'**
  String get contactPrivacyNote;

  /// No description provided for @contactSend.
  ///
  /// In tr, this message translates to:
  /// **'Mesajı Gönder'**
  String get contactSend;

  /// No description provided for @contactSending.
  ///
  /// In tr, this message translates to:
  /// **'Gönderiliyor...'**
  String get contactSending;

  /// No description provided for @contactSent.
  ///
  /// In tr, this message translates to:
  /// **'Mesajın bize ulaştı. En kısa sürede dönüş yapacağız.'**
  String get contactSent;

  /// No description provided for @contactSendFailed.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj gönderilemedi. Bağlantını kontrol edip tekrar dene.'**
  String get contactSendFailed;

  /// No description provided for @contactServiceUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'İletişim servisi henüz etkinleştirilmemiş. Lütfen daha sonra tekrar dene.'**
  String get contactServiceUnavailable;

  /// No description provided for @contactRateLimited.
  ///
  /// In tr, this message translates to:
  /// **'Yeni bir mesaj göndermeden önce lütfen bir dakika bekle.'**
  String get contactRateLimited;

  /// No description provided for @exploreDemo.
  ///
  /// In tr, this message translates to:
  /// **'Örnek portföyle incele'**
  String get exploreDemo;

  /// No description provided for @demoStartFailed.
  ///
  /// In tr, this message translates to:
  /// **'Demo başlatılamadı. Lütfen tekrar dene.'**
  String get demoStartFailed;

  /// No description provided for @demoSaveTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kendi portföyünü oluşturmaya hazırsın'**
  String get demoSaveTitle;

  /// No description provided for @demoSaveDescription.
  ///
  /// In tr, this message translates to:
  /// **'İşlemlerini güvenle kaydetmek ve cihazların arasında eşitlemek için ücretsiz hesap oluştur.'**
  String get demoSaveDescription;

  /// No description provided for @demoCreateAccount.
  ///
  /// In tr, this message translates to:
  /// **'Ücretsiz Hesap Oluştur'**
  String get demoCreateAccount;

  /// No description provided for @demoPortfolioBanner.
  ///
  /// In tr, this message translates to:
  /// **'Demo portföyünü görüntülüyorsunuz'**
  String get demoPortfolioBanner;

  /// No description provided for @deleteAccountQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın kalıcı olarak silinsin mi?'**
  String get deleteAccountQuestion;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In tr, this message translates to:
  /// **'Portföylerin, işlemlerin, nakit hareketlerin, profillerin ve hesap kaydın kalıcı olarak silinecek. Bu işlem geri alınamaz. Devam etmek için SİL yaz.'**
  String get deleteAccountWarning;

  /// No description provided for @deleteAccountConfirmation.
  ///
  /// In tr, this message translates to:
  /// **'Onay için SİL yaz'**
  String get deleteAccountConfirmation;

  /// No description provided for @deleteAccountSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesabını ve tüm verilerini kalıcı olarak sil'**
  String get deleteAccountSubtitle;

  /// No description provided for @deletingAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesap ve veriler siliniyor...'**
  String get deletingAccount;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In tr, this message translates to:
  /// **'Hesap silinemedi. Lütfen daha sonra tekrar dene.'**
  String get deleteAccountFailed;

  /// No description provided for @premiumTitle.
  ///
  /// In tr, this message translates to:
  /// **'MyFin Premium'**
  String get premiumTitle;

  /// No description provided for @premiumSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Portföyünü sınırsız takip et, gelişmiş analizlere ve daha fazla AI kullanımına eriş.'**
  String get premiumSubtitle;

  /// No description provided for @premiumMonthly.
  ///
  /// In tr, this message translates to:
  /// **'Aylık'**
  String get premiumMonthly;

  /// No description provided for @premiumYearly.
  ///
  /// In tr, this message translates to:
  /// **'Yıllık'**
  String get premiumYearly;

  /// No description provided for @premiumMonthlyPrice.
  ///
  /// In tr, this message translates to:
  /// **'₺129,99 / ay'**
  String get premiumMonthlyPrice;

  /// No description provided for @premiumYearlyPrice.
  ///
  /// In tr, this message translates to:
  /// **'₺999,99 / yıl'**
  String get premiumYearlyPrice;

  /// No description provided for @premiumYearlySaving.
  ///
  /// In tr, this message translates to:
  /// **'Yıllık planda avantajlı fiyat'**
  String get premiumYearlySaving;

  /// No description provided for @premiumSubscribe.
  ///
  /// In tr, this message translates to:
  /// **'Premium’a Geç'**
  String get premiumSubscribe;

  /// No description provided for @premiumRestore.
  ///
  /// In tr, this message translates to:
  /// **'Satın Alımları Geri Yükle'**
  String get premiumRestore;

  /// No description provided for @premiumComingSoon.
  ///
  /// In tr, this message translates to:
  /// **'Mağaza abonelik bağlantısı hazırlanıyor.'**
  String get premiumComingSoon;

  /// No description provided for @premiumProcessing.
  ///
  /// In tr, this message translates to:
  /// **'İşleniyor...'**
  String get premiumProcessing;

  /// No description provided for @premiumSignInRequired.
  ///
  /// In tr, this message translates to:
  /// **'Premium satın almak için ücretsiz hesabına giriş yap veya hesap oluştur.'**
  String get premiumSignInRequired;

  /// No description provided for @premiumPurchaseSuccess.
  ///
  /// In tr, this message translates to:
  /// **'Premium üyeliğin etkinleştirildi.'**
  String get premiumPurchaseSuccess;

  /// No description provided for @premiumActive.
  ///
  /// In tr, this message translates to:
  /// **'Premium aktif'**
  String get premiumActive;

  /// No description provided for @premiumActiveSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Tüm Premium özellikler hesabında etkin.'**
  String get premiumActiveSubtitle;

  /// No description provided for @premiumPurchaseCancelled.
  ///
  /// In tr, this message translates to:
  /// **'Satın alma iptal edildi.'**
  String get premiumPurchaseCancelled;

  /// No description provided for @premiumPurchaseFailed.
  ///
  /// In tr, this message translates to:
  /// **'Satın alma tamamlanamadı. Lütfen tekrar dene.'**
  String get premiumPurchaseFailed;

  /// No description provided for @premiumRestoreSuccess.
  ///
  /// In tr, this message translates to:
  /// **'Premium satın alımın geri yüklendi.'**
  String get premiumRestoreSuccess;

  /// No description provided for @premiumRestoreEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Bu Apple hesabında geri yüklenecek aktif bir satın alım bulunamadı.'**
  String get premiumRestoreEmpty;

  /// No description provided for @premiumFeatureAssets.
  ///
  /// In tr, this message translates to:
  /// **'Sınırsız aktif varlık'**
  String get premiumFeatureAssets;

  /// No description provided for @premiumFeatureProfiles.
  ///
  /// In tr, this message translates to:
  /// **'5 ayrı portföy profili'**
  String get premiumFeatureProfiles;

  /// No description provided for @premiumFeatureAi.
  ///
  /// In tr, this message translates to:
  /// **'Her ay 60 AI kredisi'**
  String get premiumFeatureAi;

  /// No description provided for @premiumFeatureReports.
  ///
  /// In tr, this message translates to:
  /// **'PDF ve Excel raporları'**
  String get premiumFeatureReports;

  /// No description provided for @premiumFeatureAlerts.
  ///
  /// In tr, this message translates to:
  /// **'20 fiyat alarmı'**
  String get premiumFeatureAlerts;

  /// No description provided for @premiumRequiredTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bu özellik Premium’a dahil'**
  String get premiumRequiredTitle;

  /// No description provided for @premiumAssetLimit.
  ///
  /// In tr, this message translates to:
  /// **'Ücretsiz planda en fazla 10 aktif varlık takip edebilirsin.'**
  String get premiumAssetLimit;

  /// No description provided for @premiumProfileLimit.
  ///
  /// In tr, this message translates to:
  /// **'Ücretsiz planda tek portföy profili kullanabilirsin.'**
  String get premiumProfileLimit;

  /// No description provided for @premiumAlertLimit.
  ///
  /// In tr, this message translates to:
  /// **'Ücretsiz planda en fazla 3 fiyat alarmı oluşturabilirsin.'**
  String get premiumAlertLimit;

  /// No description provided for @premiumReportRequired.
  ///
  /// In tr, this message translates to:
  /// **'Raporları PDF veya Excel olarak dışa aktarmak için Premium’a geç.'**
  String get premiumReportRequired;

  /// No description provided for @aiCreditsRemaining.
  ///
  /// In tr, this message translates to:
  /// **'Bu ay {count} AI kredin kaldı'**
  String aiCreditsRemaining(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es', 'fr', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
