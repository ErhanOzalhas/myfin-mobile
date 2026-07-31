import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../widgets/navigation/myfin_back_button.dart';
import '../../widgets/navigation/myfin_bottom_nav.dart';

class LegalDocumentsPage extends StatelessWidget {
  const LegalDocumentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final documents = _documentsFor(Localizations.localeOf(context));

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          leading: const MyFinBackButton(),
          title: Text(context.l10n.privacySummary),
          bottom: TabBar(
            tabs: [
              Tab(text: context.l10n.privacyPolicy),
              Tab(text: context.l10n.termsOfService),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _LegalDocumentView(sections: documents.privacy),
            _LegalDocumentView(sections: documents.terms),
          ],
        ),
        bottomNavigationBar: const MyFinBottomNav(selectedIndex: 4),
      ),
    );
  }
}

class _LegalDocumentView extends StatelessWidget {
  final List<_LegalSection> sections;

  const _LegalDocumentView({required this.sections});

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
        itemCount: sections.length,
        separatorBuilder: (_, _) => const SizedBox(height: 24),
        itemBuilder: (context, index) {
          final section = sections[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${index + 1}. ${section.title}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                section.body,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.55,
                  color: const Color(0xFF526079),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _LegalDocuments {
  final List<_LegalSection> privacy;
  final List<_LegalSection> terms;

  const _LegalDocuments({required this.privacy, required this.terms});
}

class _LegalSection {
  final String title;
  final String body;

  const _LegalSection(this.title, this.body);
}

_LegalDocuments _documentsFor(Locale locale) {
  return locale.languageCode == 'tr' ? _turkishDocuments : _englishDocuments;
}

const _turkishDocuments = _LegalDocuments(
  privacy: [
    _LegalSection(
      'Veri sorumlusu ve iletişim',
      'MyFin, Erhan Özalhas tarafından sunulur. Gizlilikle ilgili sorularınız için myfin.mobil@gmail.com adresine yazabilirsiniz.',
    ),
    _LegalSection(
      'Toplanan veriler ve amaçları',
      'Hesap oluşturduğunuzda ad, e-posta adresi, kullanıcı kimliği ve kimlik doğrulama bilgileri; uygulamayı kullandığınızda girdiğiniz portföy, işlem, nakit hareketi, profil, favori ve tercih verileri işlenir.\n\n'
          'MyFin Intelligence kullanırsanız sorunuz ve yanıtı oluşturmak için gereken portföy bağlamı işlenir. Destek formunu kullanırsanız adınız, yanıt e-postanız ve mesajınız işlenir.\n\n'
          'Bu veriler hesabı ve uygulama özelliklerini sunmak, portföy hesaplamalarını yapmak, istediğiniz yapay zekâ analizini üretmek, destek talebinizi yanıtlamak, abonelik haklarını doğrulamak ve güvenliği sağlamak için kullanılır.',
    ),
    _LegalSection(
      'Hizmet sağlayıcılar ve satın almalar',
      'Hesap ve bulut verileri Google Firebase üzerinden; yapay zekâ istekleri Firebase altyapısı üzerinden OpenAI ile; abonelik durumu Apple App Store veya Google Play ve RevenueCat üzerinden işlenir. Piyasa fiyatı isteklerinde varlık sembolleri ilgili piyasa veri sağlayıcılarına gönderilebilir.\n\n'
          'Ödeme bilgilerinizi Apple veya Google toplar; MyFin kart numaranızı görmez veya saklamaz. MyFin reklam göstermez, reklam amacıyla takip yapmaz, hassas konum verisi toplamaz ve kişisel verileri satmaz.',
    ),
    _LegalSection(
      'Saklama, güvenlik ve haklarınız',
      'Veriler hesabınız aktif olduğu ve hizmeti sunmak için gerektiği sürece saklanır; yasal veya güvenlik yükümlülükleri daha uzun süre gerektirebilir. Uygulamadaki Ayarlar > Hesabı sil seçeneği hesabınızı ve MyFin bulut verilerinizi kalıcı olarak siler. Mağaza satın alma kayıtları Apple veya Google politikalarına göre saklanabilir.\n\n'
          'Verilerinize erişme, düzeltme veya silme talepleri için myfin.mobil@gmail.com adresine ulaşabilirsiniz. İnternet üzerinden aktarılan veya saklanan hiçbir yöntem mutlak güvenlik garanti etmez; buna rağmen uygun teknik ve idari önlemler uygulanır.',
    ),
  ],
  terms: [
    _LegalSection(
      'Taraflar ve Amaç',
      'Bu sözleşme, MyFin mobil uygulamasını kullanan kullanıcı ile geliştirici Erhan Özalhas arasındadır.\n\n'
          'Uygulamaya üye olarak veya uygulamayı kullanarak bu sözleşme şartlarını tamamen kabul etmiş sayılırsınız.',
    ),
    _LegalSection(
      'Kullanım Şartları ve Hesap Güvenliği',
      'Kullanıcılar, üyelik oluştururken doğru, eksiksiz ve güncel bilgiler vermekle yükümlüdür.\n\n'
          'Hesap şifresinin güvenliğinden ve hesap üzerinden yapılan tüm işlemlerden doğrudan kullanıcı sorumludur.\n\n'
          'Uygulamanın güvenliğini tehdit edecek, tersine mühendislik içeren veya yasa dışı hiçbir faaliyette bulunulamaz.',
    ),
    _LegalSection(
      'Ücretli Üyelik, Satın Almalar ve İade Koşulları',
      'Ödemeler: Uygulama içindeki dijital içerikler, ek özellikler veya abonelikler Google Play Store ya da Apple App Store ödeme yöntemleri kullanılarak satın alınır.\n\n'
          'Abonelik Yenileme: Süreli abonelikler, dönem bitiminden en az 24 saat önce ilgili mağaza ayarlarından iptal edilmediği sürece otomatik olarak yenilenir.\n\n'
          'Fiyat, yenileme tarihi ve geçerli deneme süresi satın alma ekranında gösterilir. İptal ve iade talepleri, satın alımın yapıldığı Apple App Store veya Google Play hesabından ve ilgili mağazanın kurallarına göre yönetilir.',
    ),
    _LegalSection(
      'Fikri Mülkiyet Hakları',
      'Uygulama içindeki tüm tasarım, metin, grafik, logo ve yazılımların ilgili hakları Erhan Özalhas’a veya lisans verenlerine aittir.\n\n'
          'Yazılı izin alınmadan uygulamanın hiçbir içeriği kopyalanamaz, dağıtılamaz veya ticari amaçla kullanılamaz.',
    ),
    _LegalSection(
      'Sorumluluk Sınırları',
      'Uygulama, “olduğu gibi” sunulmakta olup kesintisiz veya hatasız olacağına dair bir garanti verilmez.\n\n'
          'MyFin’deki fiyatlar, analizler ve yapay zekâ yanıtları yalnızca bilgilendirme amaçlıdır; yatırım tavsiyesi değildir. Karar ve işlemlerinizden siz sorumlusunuz. Harici veri sağlayıcılarının gecikme veya hataları nedeniyle bilgiler güncel olmayabilir.',
    ),
    _LegalSection(
      'Değişiklikler ve Fesih',
      'Erhan Özalhas bu sözleşme ve gizlilik politikasını hizmetteki veya yasal gerekliliklerdeki değişiklikleri yansıtmak için güncelleyebilir.\n\n'
          'Sözleşme şartlarına uyulmaması durumunda kullanıcının hesabı tek taraflı olarak askıya alınabilir veya silinebilir.',
    ),
  ],
);

const _englishDocuments = _LegalDocuments(
  privacy: [
    _LegalSection(
      'Controller and contact',
      'MyFin is provided by Erhan Özalhas. For privacy questions, contact myfin.mobil@gmail.com.',
    ),
    _LegalSection(
      'Data collected and purposes',
      'When you create an account, MyFin processes your name, email address, user identifier, and authentication data. When you use the app, it processes portfolio, transaction, cash movement, profile, favorites, and preference data that you enter.\n\n'
          'If you use MyFin Intelligence, your question and relevant portfolio context are processed to generate the requested response. If you use the support form, your name, reply email, and message are processed.\n\n'
          'These data are used to provide your account and app features, calculate portfolio information, generate requested AI analysis, respond to support, verify subscription access, and protect the service.',
    ),
    _LegalSection(
      'Service providers and purchases',
      'Account and cloud data are processed using Google Firebase; AI requests are processed by OpenAI through Firebase infrastructure; and subscription status is processed by the Apple App Store or Google Play and RevenueCat. Asset symbols may be sent to relevant market-data providers when requesting prices.\n\n'
          'Apple or Google collects your payment details; MyFin does not see or store your card number. MyFin does not display ads, track you for advertising, collect precise location, or sell personal data.',
    ),
    _LegalSection(
      'Retention, security, and your choices',
      'Data is retained while your account is active and as needed to provide the service; legal or security obligations may require longer retention. Settings > Delete account permanently deletes your account and MyFin cloud data. Store purchase records may remain under Apple or Google policies.\n\n'
          'To request access, correction, or deletion, contact myfin.mobil@gmail.com. No transmission or storage method is guaranteed to be completely secure, but appropriate technical and organizational safeguards are used.',
    ),
  ],
  terms: [
    _LegalSection(
      'Parties and Purpose',
      'This agreement is between a user of the MyFin mobile application and developer Erhan Özalhas.\n\n'
          'By registering or using the application, you are deemed to have fully accepted these terms of agreement.',
    ),
    _LegalSection(
      'Terms of Use and Account Security',
      'Users are obliged to provide accurate, complete, and up-to-date information when creating a membership.\n\n'
          'The user is directly responsible for the security of the account password and all actions performed through the account.\n\n'
          'No activities that threaten the security of the application, involve reverse engineering, or are illegal can be carried out.',
    ),
    _LegalSection(
      'Paid Membership, Purchases, and Refund Conditions',
      'Payments: Digital content, additional features, or subscriptions within the application are purchased using Google Play Store or Apple App Store payment methods.\n\n'
          'Subscription Renewal: Periodic subscriptions are automatically renewed unless canceled from the relevant store settings at least 24 hours before the end of the period.\n\n'
          'The price, renewal date, and any applicable trial are shown on the purchase screen. Cancellation and refund requests are managed through the Apple App Store or Google Play account used for purchase and under that store’s rules.',
    ),
    _LegalSection(
      'Intellectual Property Rights',
      'Rights in the application’s design, text, graphics, logos, and software belong to Erhan Özalhas or the applicable licensors.\n\n'
          'No content of the application may be copied, distributed, or used for commercial purposes without written permission.',
    ),
    _LegalSection(
      'Limitation of Liability',
      'The application is provided “as is” and no guarantee is given that it will be uninterrupted or error-free.\n\n'
          'Prices, analyses, and AI responses in MyFin are informational only and are not investment advice. You remain responsible for your decisions and transactions. Information may be delayed or inaccurate because of external data providers.',
    ),
    _LegalSection(
      'Amendments and Termination',
      'Erhan Özalhas may update these terms and the privacy policy to reflect changes to the service or legal requirements.\n\n'
          'In case of non-compliance with the contract conditions, the user’s account may be unilaterally suspended or deleted.',
    ),
  ],
);

const _germanDocuments = _LegalDocuments(
  privacy: [
    _LegalSection(
      'Erhobene Daten',
      'Mitgliedsdaten: Name, Vorname, E-Mail-Adresse und Passwort.\n\n'
          'Zahlungs- und Rechnungsdaten: Käufe werden sicher über den Google Play Store oder Apple App Store abgewickelt. Unsere Anwendung speichert Ihre Kreditkartendaten nicht auf ihren Servern; es werden nur der Kaufverlauf und der Abonnementstatus verarbeitet.\n\n'
          'Standortdaten: Präzise geografische Standortdaten (GPS) Ihres Geräts, damit die Anwendungsfunktionen ordnungsgemäß ausgeführt werden können.\n\n'
          'Automatisch erhobene Daten: IP-Adresse, Gerätemodell, Betriebssystemversion und eindeutige Gerätekennungen.\n\n'
          'Nutzungsdaten: In-App-Navigationsverlauf, Klickdaten und Nutzungsdauer von Funktionen.',
    ),
    _LegalSection(
      'Methode und Zweck der Datenerhebung',
      'Informationen werden automatisch über Registrierungsformulare, In-App-Kauf-Auslöser, Geräteberechtigungen und Analysetools von Drittanbietern erhoben.\n\n'
          'Ihre Standortdaten werden verarbeitet, um Ihnen standortbezogene Dienste bereitzustellen.\n\n'
          'Andere Daten werden verwendet, um Benutzerkonten zu überprüfen, den Zahlungsstatus zu kontrollieren, technischen Support zu leisten und die Anwendungsleistung zu verbessern.',
    ),
    _LegalSection(
      'Datenweitergabe an Dritte',
      'Google Analytics wird zur Verbesserung der Anwendung und AdMob-Dienste zur Bereitstellung von Werbung verwendet.\n\n'
          'Die Anwendung arbeitet mit der Infrastruktur des jeweiligen Application Stores (Apple/Google), um Kaufprozesse zu verifizieren und zu verwalten.\n\n'
          'Diese Dienstanbieter können vorbehaltlich ihrer eigenen Datenschutzrichtlinien auf Geräte-ID, Standort, Zahlungsstatus und Nutzungsdaten zugreifen.\n\n'
          'Daten werden ohne gesetzliche Verpflichtung nicht zu kommerziellen Zwecken an Dritte verkauft.',
    ),
    _LegalSection(
      'Benutzerrechte (Gemäß KVKK und DSGVO)',
      'Benutzer haben das Recht, auf ihre Daten zuzugreifen und diese dauerhaft zu löschen/ihre Mitgliedschaft zu kündigen.\n\n'
          'Sie können die Standortberechtigungen jederzeit in Ihren Geräteeinstellungen deaktivieren.\n\n'
          'Um Ihre Rechte auszuüben, können Sie uns unter [E-posta Adresi] kontaktieren.',
    ),
  ],
  terms: [
    _LegalSection(
      'Vertragsparteien und Zweck',
      'Diese Vereinbarung wird zwischen Benutzern, die die mobile Anwendung MyFin herunterladen und nutzen, und [Şirket/Geliştirici Adı] geschlossen.\n\n'
          'Durch die Registrierung oder Nutzung der Anwendung erklären Sie sich mit diesen Vertragsbedingungen vollumfänglich einverstanden.',
    ),
    _LegalSection(
      'Nutzungsbedingungen und Kontosicherheit',
      'Benutzer sind verpflichtet, bei der Erstellung einer Mitgliedschaft richtige, vollständige und aktuelle Informationen anzugeben.\n\n'
          'Der Benutzer ist direkt für die Sicherheit des Kontopassworts und alle über das Konto ausgeführten Aktionen verantwortlich.\n\n'
          'Es dürfen keine Aktivitäten durchgeführt werden, die die Sicherheit der Anwendung gefährden, Reverse Engineering beinhalten oder illegal sind.',
    ),
    _LegalSection(
      'Kostenpflichtige Mitgliedschaft, Käufe und Rückerstattungsbedingungen',
      'Zahlungen: Digitale Inhalte, zusätzliche Funktionen oder Abonnements innerhalb der Anwendung werden über die Zahlungsmethoden des Google Play Store oder Apple App Store erworben.\n\n'
          'Abonnement-Verlängerung: Laufende Abonnements verlängern sich automatisch, es sei denn, sie werden mindestens 24 Stunden vor Ablauf des Zeitraums in den entsprechenden Store-Einstellungen gekündigt.\n\n'
          'Rückerstattungsrichtlinie: Da digitale Inhalte unter sofort bereitgestellte Dienste fallen, werden für In-App-Käufe grundsätzlich keine Rückerstattungen gewährt.\n\n'
          'Zuständigkeit des Stores: Die einzige zuständige Behörde für Rückerstattungsanträge ist die Plattform, auf der der Kauf getätigt wurde (Google/Apple). Benutzer müssen Rückerstattungsprozesse direkt über den jeweiligen Store im Rahmen der Richtlinien des Apple App Store oder Google Play Store abwickeln.',
    ),
    _LegalSection(
      'Rechte an geistigem Eigentum',
      'Alle Design-, Text-, Grafik-, Logo- und Softwarerechte innerhalb der Anwendung liegen bei [Şirket/Geliştirici Adı].\n\n'
          'Ohne schriftliche Genehmigung darf kein Inhalt der Anwendung kopiert, verbreitet oder für kommerzielle Zwecke verwendet werden.',
    ),
    _LegalSection(
      'Haftungsbeschränkung',
      'Die Anwendung wird „wie besehen“ bereitgestellt und es wird keine Garantie dafür übernommen, dass sie unterbrechungsfrei oder fehlerfrei ist.\n\n'
          'Der Hersteller kann nicht für Störungen verantwortlich gemacht werden, die durch GPS-Signalverlust bei standortbezogenen Diensten oder Verzögerungen bei externen Diensten verursacht werden.',
    ),
    _LegalSection(
      'Änderungen und Kündigung',
      '[Şirket/Geliştirici Adı] behält sich das Recht vor, diese Bedingungen und Datenschutzrichtlinien jederzeit zu aktualisieren.\n\n'
          'Bei Nichteinhaltung der Vertragsbedingungen kann das Konto des Benutzers einseitig gesperrt oder gelöscht werden.',
    ),
  ],
);

const _frenchDocuments = _LegalDocuments(
  privacy: [
    _LegalSection(
      'Données Collectées',
      'Informations d’Inscription : Nom, prénom, adresse e-mail et mot de passe.\n\n'
          'Informations de Paiement et de Facturation : Les achats sont traités de manière sécurisée via le Google Play Store ou l’Apple App Store. Notre application ne stocke pas les informations de votre carte de crédit sur ses serveurs ; seules l’historique des achats et les informations sur le statut de l’abonnement sont traités.\n\n'
          'Données de Localisation : Données de localisation géographique précises (GPS) de votre appareil pour que les fonctionnalités de l’application s’exécutent correctement.\n\n'
          'Données Collectées Automatiquement : Adresse IP, modèle de l’appareil, version du système d’exploitation et identifiants uniques de l’appareil.\n\n'
          'Données d’Utilisation : Historique de navigation dans l’application, données de clic et durée d’utilisation des fonctionnalités.',
    ),
    _LegalSection(
      'Méthode et Finalité de la Collecte de Données',
      'Les informations sont automatiquement collectées via des formulaires d’inscription, des déclencheurs d’achat intégrés, des autorisations d’appareil et des outils d’analyse tiers.\n\n'
          'Vos données de localisation sont traitées pour vous fournir des services basés sur la localisation.\n\n'
          'Les autres données sont utilisées pour vérifier les comptes d’utilisateurs, contrôler le statut de paiement, fournir un support technique et améliorer les performances de l’application.',
    ),
    _LegalSection(
      'Partage de Données avec des Tiers',
      'Google Analytics est utilisé pour améliorer l’application, et les services AdMob sont utilisés pour diffuser des publicités.\n\n'
          'L’application fonctionne avec l’infrastructure de la boutique d’applications concernée (Apple/Google) pour vérifier et gérer les processus d’achat.\n\n'
          'Ces prestataires de services peuvent accéder à l’identifiant de l’appareil, à la localisation, au statut de paiement et aux données d’utilisation, sous réserve de leurs propres politiques de confidentialité.\n\n'
          'Les données ne sont vendues à aucun autre tiers à des fins commerciales, sauf obligations légales.',
    ),
    _LegalSection(
      'Droits de l’Utilisateur (Conformément à la KVKK et au RGPD)',
      'Les utilisateurs ont le droit d’accéder à leurs données et de les supprimer définitivement/résilier leur abonnement.\n\n'
          'Vous pouvez désactiver les autorisations de localisation à tout moment depuis les paramètres de votre appareil.\n\n'
          'Pour exercer vos droits, vous pouvez nous contacter à [E-posta Adresi].',
    ),
  ],
  terms: [
    _LegalSection(
      'Parties et Objet',
      'Cet accord est conclu entre les utilisateurs qui téléchargent et utilisent l’application mobile MyFin et [Şirket/Geliştirici Adı].\n\n'
          'En vous inscrivant ou en utilisant l’application, vous êtes réputé avoir pleinement accepté ces conditions générales.',
    ),
    _LegalSection(
      'Conditions d’Utilisation et Sécurité du Compte',
      'Les utilisateurs sont tenus de fournir des informations exactes, complètes et à jour lors de la création d’un compte.\n\n'
          'L’utilisateur est directement responsable de la sécurité du mot de passe du compte et de toutes les actions effectuées via le compte.\n\n'
          'Aucune activité menaçant la sécurité de l’application, impliquant de l’ingénierie inverse ou illégale ne peut être menée.',
    ),
    _LegalSection(
      'Abonnement Payant, Achats et Conditions de Remboursement',
      'Paiements : Le contenu numérique, les fonctionnalités supplémentaires ou les abonnements au sein de l’application sont achetés via les modes de paiement du Google Play Store ou de l’Apple App Store.\n\n'
          'Renouvellement d’Abonnement : Les abonnements périodiques sont automatiquement renouvelés, sauf s’ils sont annulés dans les paramètres de la boutique concernée au moins 24 heures avant la fin de la période.\n\n'
          'Politique de Remboursement : Le contenu numérique relevant de services fournis instantanément, aucun remboursement n’est en principe accordé pour les achats intégrés.\n\n'
          'Autorité de la Boutique : La seule autorité compétente pour les demandes de remboursement est la plateforme où l’achat a été effectué (Google/Apple). Les utilisateurs doivent effectuer les démarches de remboursement directement via la boutique concernée dans le cadre des politiques de l’Apple App Store ou du Google Play Store.',
    ),
    _LegalSection(
      'Droits de Propriété Intellectuelle',
      'Tous les droits de conception, de texte, de graphisme, de logo et de logiciel au sein de l’application appartiennent à [Şirket/Geliştirici Adı].\n\n'
          'Aucun contenu de l’application ne peut être copié, distribué ou utilisé à des fins commerciales sans autorisation écrite.',
    ),
    _LegalSection(
      'Limitation de Responsabilité',
      'L’application est fournie « en l’état » et aucune garantie n’est donnée quant à son fonctionnement ininterrompu ou sans erreur.\n\n'
          'Le fabricant ne peut être tenu responsable des dysfonctionnements causés par une perte de signal GPS dans les services basés sur la localisation ou par des retards des services externes.',
    ),
    _LegalSection(
      'Modifications et Résiliation',
      '[Şirket/Geliştirici Adı] se réserve le droit de mettre à jour ces conditions et les éléments de la politique de confidentialité à tout moment.\n\n'
          'En cas de non-respect des conditions contractuelles, le compte de l’utilisateur peut être unilatéralement suspendu ou supprimé.',
    ),
  ],
);

const _spanishDocuments = _LegalDocuments(
  privacy: [
    _LegalSection(
      'Datos Recopilados',
      'Información de registro: Nombre, apellidos, dirección de correo electrónico y contraseña.\n\n'
          'Información de pago y facturación: Las compras se procesan de forma segura a través de Google Play Store o Apple App Store. Nuestra aplicación no almacena los datos de su tarjeta de crédito en sus servidores; únicamente se procesan el historial de compras y el estado de la suscripción.\n\n'
          'Datos de ubicación: Datos de ubicación geográfica precisa (GPS) de su dispositivo para que las funciones de la aplicación funcionen correctamente.\n\n'
          'Datos recopilados automáticamente: Dirección IP, modelo del dispositivo, versión del sistema operativo e identificadores únicos del dispositivo.\n\n'
          'Datos de uso: Historial de navegación dentro de la aplicación, datos de clics y duración de uso de las funciones.',
    ),
    _LegalSection(
      'Método y Finalidad de la Recopilación de Datos',
      'La información se recopila automáticamente mediante formularios de registro, activadores de compras dentro de la aplicación, permisos del dispositivo y herramientas de análisis de terceros.\n\n'
          'Sus datos de ubicación se procesan para ofrecerle servicios basados en la ubicación.\n\n'
          'Los demás datos se utilizan para verificar cuentas de usuario, comprobar el estado de los pagos, prestar asistencia técnica y mejorar el rendimiento de la aplicación.',
    ),
    _LegalSection(
      'Cesión de Datos a Terceros',
      'Google Analytics se utiliza para mejorar la aplicación y los servicios de AdMob para mostrar publicidad.\n\n'
          'La aplicación utiliza la infraestructura de la tienda correspondiente (Apple/Google) para verificar y gestionar los procesos de compra.\n\n'
          'Estos proveedores de servicios pueden acceder al identificador del dispositivo, la ubicación, el estado de pago y los datos de uso, de acuerdo con sus propias políticas de privacidad.\n\n'
          'Los datos no se venden a terceros con fines comerciales, salvo cuando exista una obligación legal.',
    ),
    _LegalSection(
      'Derechos del Usuario (Conforme a KVKK y RGPD)',
      'Los usuarios tienen derecho a acceder a sus datos y a eliminarlos permanentemente o cancelar su cuenta.\n\n'
          'Puede desactivar los permisos de ubicación en cualquier momento desde los ajustes de su dispositivo.\n\n'
          'Para ejercer sus derechos, puede ponerse en contacto con nosotros en [E-posta Adresi].',
    ),
  ],
  terms: [
    _LegalSection(
      'Partes y Objeto',
      'Este acuerdo se celebra entre los usuarios que descargan y utilizan la aplicación móvil MyFin y [Şirket/Geliştirici Adı].\n\n'
          'Al registrarse o utilizar la aplicación, se considera que acepta íntegramente estas condiciones.',
    ),
    _LegalSection(
      'Condiciones de Uso y Seguridad de la Cuenta',
      'Los usuarios deben proporcionar información correcta, completa y actualizada al crear una cuenta.\n\n'
          'El usuario es directamente responsable de la seguridad de la contraseña y de todas las acciones realizadas a través de su cuenta.\n\n'
          'No se permiten actividades que amenacen la seguridad de la aplicación, impliquen ingeniería inversa o sean ilegales.',
    ),
    _LegalSection(
      'Suscripción de Pago, Compras y Reembolsos',
      'Pagos: El contenido digital, las funciones adicionales o las suscripciones de la aplicación se adquieren mediante los métodos de pago de Google Play Store o Apple App Store.\n\n'
          'Renovación de la suscripción: Las suscripciones periódicas se renuevan automáticamente, salvo que se cancelen en los ajustes de la tienda correspondiente al menos 24 horas antes de que finalice el período.\n\n'
          'Política de reembolso: Dado que el contenido digital se considera un servicio de entrega inmediata, en principio no se conceden reembolsos por compras dentro de la aplicación.\n\n'
          'Autoridad de la tienda: La única entidad autorizada para tramitar solicitudes de reembolso es la plataforma en la que se realizó la compra (Google/Apple). Los usuarios deben gestionar el reembolso directamente a través de la tienda correspondiente y conforme a las políticas de Apple App Store o Google Play Store.',
    ),
    _LegalSection(
      'Derechos de Propiedad Intelectual',
      'Todos los derechos sobre los diseños, textos, gráficos, logotipos y programas de la aplicación pertenecen a [Şirket/Geliştirici Adı].\n\n'
          'Ningún contenido de la aplicación puede copiarse, distribuirse ni utilizarse con fines comerciales sin autorización por escrito.',
    ),
    _LegalSection(
      'Limitación de Responsabilidad',
      'La aplicación se proporciona «tal cual» y no se garantiza que funcione de forma ininterrumpida o sin errores.\n\n'
          'El desarrollador no será responsable de las interrupciones causadas por la pérdida de señal GPS en los servicios basados en la ubicación ni por retrasos de servicios externos.',
    ),
    _LegalSection(
      'Modificaciones y Terminación',
      '[Şirket/Geliştirici Adı] se reserva el derecho de actualizar estas condiciones y la política de privacidad en cualquier momento.\n\n'
          'En caso de incumplimiento de las condiciones, la cuenta del usuario podrá suspenderse o eliminarse unilateralmente.',
    ),
  ],
);
