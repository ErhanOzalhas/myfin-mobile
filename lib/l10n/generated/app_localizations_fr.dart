// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'MyFin';

  @override
  String get home => 'Accueil';

  @override
  String get portfolio => 'Portefeuille';

  @override
  String get transaction => 'Opération';

  @override
  String get settings => 'Réglages';

  @override
  String get closeTransactionMenu => 'Fermer le menu des opérations';

  @override
  String get account => 'Compte';

  @override
  String get preferences => 'Préférences';

  @override
  String get securityAndPrivacy => 'Sécurité et confidentialité';

  @override
  String get myFinUser => 'Utilisateur MyFin';

  @override
  String get emailNotConnected => 'E-mail non connecté';

  @override
  String get viewAndEditProfile => 'Afficher et modifier le profil';

  @override
  String get portfolioProfiles => 'Profils de portefeuille';

  @override
  String activeProfile(String name) {
    return 'Actif : $name';
  }

  @override
  String get activeProfileLabel => 'Profil actif :';

  @override
  String get personal => 'Personnel';

  @override
  String get primaryCurrency => 'Devise principale';

  @override
  String get primaryCurrencyDescription =>
      'Utilisée dans les nouveaux résumés et rapports.';

  @override
  String get loading => 'Chargement...';

  @override
  String get notifications => 'Notifications';

  @override
  String get checkingPermission => 'Vérification de l’autorisation...';

  @override
  String get allowPriceAlertNotifications =>
      'Autoriser les notifications d’alertes de prix';

  @override
  String get notificationPermissionGranted =>
      'Les notifications sont activées. Les alertes de prix peuvent envoyer des notifications.';

  @override
  String get notificationPermissionDenied =>
      'Les notifications ne sont pas autorisées. Vous pouvez les activer dans les réglages de l’appareil.';

  @override
  String get appearance => 'Apparence';

  @override
  String get premiumLightTheme => 'Thème clair Premium';

  @override
  String get language => 'Langue';

  @override
  String get languageDescription => 'Choisir la langue de l’application';

  @override
  String get systemLanguage => 'Langue du système';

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
  String get changePassword => 'Réinitialiser le mot de passe';

  @override
  String get sendSecureLink => 'Envoyer un lien sécurisé par e-mail';

  @override
  String get passwordReset => 'Réinitialisation du mot de passe';

  @override
  String sendPasswordResetQuestion(String email) {
    return 'Envoyer un lien de réinitialisation à $email ?';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get send => 'Envoyer';

  @override
  String get passwordResetSent => 'E-mail de réinitialisation envoyé.';

  @override
  String emailCouldNotBeSent(String error) {
    return 'Impossible d’envoyer l’e-mail : $error';
  }

  @override
  String get privacySummary => 'Résumé de confidentialité';

  @override
  String get privacySummarySubtitle =>
      'Découvrez comment vos données sont utilisées';

  @override
  String get privacySummaryBody =>
      'Les données de votre portefeuille et de vos opérations sont associées à votre compte. Les alertes de prix sont conservées sur cet appareil. MyFin Intelligence utilise vos données uniquement pour créer les analyses que vous demandez.';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get termsOfService => 'Conditions d’utilisation';

  @override
  String get ok => 'OK';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountSoon =>
      'La suppression sécurisée des données arrive bientôt';

  @override
  String get intelligenceSubtitle => 'Centre d’analyse et de discussion IA';

  @override
  String get aboutApp => 'À propos de l’application';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get signOutQuestion => 'Se déconnecter ?';

  @override
  String get signOutDescription =>
      'Votre session sur cet appareil sera fermée.';

  @override
  String get tryCurrency => 'Livre turque';

  @override
  String get usdCurrency => 'Dollar américain';

  @override
  String get eurCurrency => 'Euro';

  @override
  String get loginSubtitle => 'Connectez-vous à votre compte';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get forgotPassword => 'Mot de passe oublié';

  @override
  String get login => 'Se connecter';

  @override
  String get registerPrompt => 'Pas encore de compte ? S’inscrire';

  @override
  String get fillEmailAndPassword =>
      'Veuillez saisir votre e-mail et votre mot de passe.';

  @override
  String get emailNotVerified =>
      'Votre e-mail n’est pas encore vérifié. Un nouveau lien a été envoyé ; consultez votre boîte de réception et vos courriers indésirables.';

  @override
  String get verificationMayBeDelayed =>
      'Le lien peut prendre quelques minutes. Vous pourrez vous connecter après la vérification.';

  @override
  String get unexpectedLoginError =>
      'Une erreur inattendue s’est produite lors de la connexion.';

  @override
  String get invalidEmail => 'L’adresse e-mail n’est pas valide.';

  @override
  String get userDisabled => 'Ce compte utilisateur a été désactivé.';

  @override
  String get wrongCredentials =>
      'E-mail ou mot de passe incorrect. Utilisez le lien ci-dessous si vous avez oublié votre mot de passe.';

  @override
  String get tooManyAttempts => 'Trop de tentatives. Patientez puis réessayez.';

  @override
  String get networkError => 'Impossible de se connecter à Internet.';

  @override
  String loginFailed(Object error) {
    return 'Échec de la connexion : $error';
  }

  @override
  String get joinMyFin => 'Rejoindre MyFin';

  @override
  String get registerSubtitle =>
      'Gérez votre avenir financier en un seul endroit';

  @override
  String get fullName => 'Nom complet';

  @override
  String get repeatPassword => 'Répéter le mot de passe';

  @override
  String get fillAllFields => 'Veuillez remplir tous les champs.';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas.';

  @override
  String get passwordMinLength =>
      'Le mot de passe doit comporter au moins 6 caractères.';

  @override
  String accountCreated(Object email) {
    return 'Votre compte a été créé. Vérifiez-le avec le lien envoyé à $email. Consultez également vos courriers indésirables.';
  }

  @override
  String get unexpectedRegisterError =>
      'Une erreur inattendue s’est produite lors de la création du compte.';

  @override
  String get emailAlreadyInUse => 'Cette adresse e-mail est déjà enregistrée.';

  @override
  String get weakPassword => 'Le mot de passe est trop faible.';

  @override
  String registerFailed(Object error) {
    return 'Échec de l’inscription : $error';
  }

  @override
  String get register => 'S’inscrire';

  @override
  String get backToLogin => 'Retour à la connexion';

  @override
  String get resetYourPassword => 'Réinitialiser le mot de passe';

  @override
  String get resetPasswordSubtitle =>
      'Nous vous enverrons un lien pour accéder à votre compte';

  @override
  String get enterValidEmail => 'Saisissez une adresse e-mail valide.';

  @override
  String get resetLinkSent =>
      'Lien de réinitialisation envoyé. Consultez votre boîte de réception et vos courriers indésirables.';

  @override
  String get tooManyRequests => 'Trop de demandes. Patientez puis réessayez.';

  @override
  String get resetLinkFailed =>
      'Impossible d’envoyer le lien. Vérifiez votre adresse e-mail.';

  @override
  String get sendResetLink => 'Envoyer le lien';

  @override
  String get smartInvestmentTracking => 'Suivi intelligent des investissements';

  @override
  String get portfolioSummary => 'Résumé du portefeuille';

  @override
  String get totalPortfolio => 'Portefeuille total';

  @override
  String costWithValue(Object value) {
    return 'Coût : $value';
  }

  @override
  String get financialAssets => 'Actifs financiers';

  @override
  String get cashManagement => 'Gérer les liquidités';

  @override
  String get investments => 'Investissements';

  @override
  String get tryCash => 'Liquidités TRY';

  @override
  String get totalAssets => 'Patrimoine total';

  @override
  String get currentValue => 'Valeur actuelle';

  @override
  String get investmentAndCash => 'Investissements + liquidités';

  @override
  String get askMyFinAi => 'Demander à MyFin AI';

  @override
  String get talkAboutPortfolioOrMarket =>
      'Parler du portefeuille ou du marché';

  @override
  String get aiPoweredPortfolioCenter =>
      'Centre de portefeuille assisté par IA';

  @override
  String get quickPerformance => 'Performance rapide';

  @override
  String get detail => 'Détails';

  @override
  String get lastSevenDaysPerformance => 'Performance des 7 derniers jours';

  @override
  String get trend => 'Tendance';

  @override
  String get portfolioDistribution => 'Répartition du portefeuille';

  @override
  String get portfolioPulse => 'Pouls du portefeuille';

  @override
  String get smartInsights => 'Analyses intelligentes';

  @override
  String get watchlist => 'Liste de suivi';

  @override
  String get watch => 'Voir';

  @override
  String get transactions => 'Transactions';

  @override
  String get all => 'Tous';

  @override
  String get newItem => 'Nouveau';

  @override
  String get market => 'Marché';

  @override
  String get history => 'Historique';

  @override
  String get best => 'Meilleur';

  @override
  String get weakest => 'Plus faible';

  @override
  String get noData => 'Aucune donnée';

  @override
  String get momentum => 'Momentum';

  @override
  String get risk => 'Risque';

  @override
  String get dailyTrend => 'Tendance du jour';

  @override
  String get positive => 'Positif';

  @override
  String get low => 'Faible';

  @override
  String get waiting => 'En attente';

  @override
  String get distributionNoData => 'Aucune donnée de répartition';

  @override
  String get distributionNoDataDescription =>
      'Ajoutez des actifs pour afficher la répartition.';

  @override
  String get portfolioPulseWaiting => 'Pouls du portefeuille en attente';

  @override
  String get portfolioPulseWaitingDescription =>
      'Ajoutez des actifs pour obtenir une analyse d’équilibre.';

  @override
  String get smartInsightsWaiting => 'Analyses en attente';

  @override
  String get smartInsightsWaitingDescription =>
      'Les analyses apparaîtront lorsque les données seront disponibles.';

  @override
  String get portfolioBalanceStrong => 'Portefeuille bien équilibré';

  @override
  String get portfolioBalanceWatch => 'Équilibre du portefeuille à surveiller';

  @override
  String get highRiskConcentration => 'Risque de concentration élevé';

  @override
  String get other => 'Autre';

  @override
  String get aiPositiveOutlook => 'Perspective IA positive';

  @override
  String get aiAttentionAlert => 'Alerte IA';

  @override
  String get aiBalancedOutlook => 'Perspective IA équilibrée';

  @override
  String get newTransaction => 'Nouvelle transaction';

  @override
  String get transactionHistory => 'Historique des transactions';

  @override
  String get priceAlert => 'Alerte de prix';

  @override
  String get liveMarket => 'Marché en direct';

  @override
  String get profitLoss => 'Gain / Perte';

  @override
  String get cost => 'Coût';

  @override
  String get diversity => 'Diversification';

  @override
  String get sector => 'Secteur';

  @override
  String get currency => 'Devise';

  @override
  String get gold => 'Or';

  @override
  String get stock => 'Actions';

  @override
  String get foreignCurrency => 'Devises';

  @override
  String get crypto => 'Crypto';

  @override
  String get current => 'Actuel';

  @override
  String get reportCreate => 'Créer un rapport';

  @override
  String get searchAsset => 'Rechercher un actif...';

  @override
  String get myFinUserFallback => 'Utilisateur MyFin';

  @override
  String get notSignedIn => 'Non connecté';

  @override
  String get guestUser => 'Invité';

  @override
  String get myAccountSettings => 'Paramètres du compte';

  @override
  String get signIn => 'Se connecter';

  @override
  String get portfolioEmpty => 'Votre portefeuille est vide.';

  @override
  String get refresh => 'Actualiser';

  @override
  String get performanceHistoryBuilding =>
      'Création de l’historique de performance réelle.';

  @override
  String get distributionWaiting => 'Données de répartition en attente.';

  @override
  String assetCountDistributionTracked(Object count) {
    return '$count actifs • Répartition suivie';
  }

  @override
  String get fund => 'Fonds';

  @override
  String get index => 'Indice';

  @override
  String get commodity => 'Matière première';

  @override
  String get trendChartWaiting => 'Graphique de tendance en attente';

  @override
  String get trendChartWaitingDescription =>
      'Un historique sur 7 jours sera créé après l’ajout d’actifs.';

  @override
  String get historyBuilding => 'Création de l’historique';

  @override
  String get directionPositive => 'Évolution positive';

  @override
  String get directionWeakening => 'Évolution en baisse';

  @override
  String get actualSevenDayCloses =>
      'Clôtures réelles du portefeuille sur les 7 derniers jours.';

  @override
  String get firstDailyCloseSaved =>
      'La première clôture quotidienne a été enregistrée.';

  @override
  String dominantControlledStrong(Object category) {
    return 'La part $category est maîtrisée. La perspective IA globale est solide.';
  }

  @override
  String dominantPercentWatch(Object category, Object percent) {
    return 'La part $category atteint $percent %. Surveillez régulièrement la répartition.';
  }

  @override
  String get portfolioWatchBalanced =>
      'Le portefeuille reste maîtrisable. Préservez l’équilibre lors des prochains achats.';

  @override
  String dominantCategoryHigh(Object category) {
    return '$category domine le portefeuille. Envisagez de diversifier les prochains achats.';
  }

  @override
  String get portfolioRiskSignalHigh =>
      'Les signaux de risque sont élevés. Vérifiez la répartition et la taille des positions.';

  @override
  String aiEvidence(
    Object category,
    Object count,
    Object percent,
    Object score,
  ) {
    return '$category $percent % • $count actifs • Score IA $score';
  }

  @override
  String actionReduceConcentration(Object category, Object percent) {
    return 'La part $category atteint $percent %. Améliorez l’équilibre lors des prochains ajouts.';
  }

  @override
  String get actionKeepDiversification =>
      'La répartition paraît équilibrée. Continuez à préserver la diversification.';

  @override
  String get actionReviewProfitTargets =>
      'La zone de gain est solide. Vérifiez les meilleures hausses et les objectifs de gain.';

  @override
  String get actionReviewLossRisk =>
      'Une pression baissière existe. Vérifiez le coût moyen, les stops et la taille des positions.';

  @override
  String get actionWaitForDirection =>
      'La performance est neutre. Observez encore quelques jours avant d’agir.';

  @override
  String get actionAddAlternatives =>
      'Le portefeuille contient peu d’actifs. Ajouter des alternatives peut réduire le risque.';

  @override
  String actionCompareWeekly(Object count) {
    return '$count actifs sont suivis. Comparez les changements avec le graphique hebdomadaire.';
  }

  @override
  String get strong => 'Fort';

  @override
  String get attention => 'Attention';

  @override
  String get balanced => 'Équilibré';

  @override
  String get aiHealthyMessage =>
      'Le portefeuille présente des signaux sains en performance et en répartition.';

  @override
  String aiConcentrationMessage(Object category) {
    return 'La concentration et la performance de $category doivent être suivies ensemble.';
  }

  @override
  String get aiBalancedMessage =>
      'Aucune alerte claire ; le suivi et le contrôle de la répartition semblent suffisants.';

  @override
  String get addFirstAssetForAnalysis =>
      'Ajoutez votre premier actif et MyFin commencera à analyser votre portefeuille.';

  @override
  String get portfolioConcentrationHighSummary =>
      'La concentration du portefeuille est élevée. La diversification peut être améliorée.';

  @override
  String get portfolioHealthySummary =>
      'L’équilibre du portefeuille paraît sain. La répartition du risque est maîtrisée.';

  @override
  String get portfolioMediumSummary =>
      'L’équilibre est moyen. Il est utile de surveiller les principales concentrations.';

  @override
  String get todayFocusReduceConcentration =>
      'Objectif du jour : Réduire la concentration';

  @override
  String get todayFocusKeepBalance =>
      'Objectif du jour : Préserver l’équilibre';

  @override
  String get largestShare => 'Part principale';

  @override
  String get whatsOnYourMind => 'À quoi pensez-vous ?';

  @override
  String get riskAnalysis => 'Analyse du risque';

  @override
  String get reviewDistribution => 'Voir la répartition';

  @override
  String get marketAgenda => 'Actualité des marchés';

  @override
  String get balancePlan => 'Plan d’équilibre';

  @override
  String get riskAnalysisQuestion =>
      'Explique les principaux risques de mon portefeuille et trois étapes pour les réduire.';

  @override
  String get distributionQuestion =>
      'Analyse la répartition de mon portefeuille et propose des alternatives pour l’équilibrer.';

  @override
  String get marketAgendaQuestion =>
      'Résume l’actualité des marchés et les événements susceptibles d’affecter mon portefeuille.';

  @override
  String get balancePlanQuestion =>
      'Crée un court plan priorisé pour améliorer la répartition déséquilibrée de mon portefeuille.';

  @override
  String get addFavoriteFromLiveMarket =>
      'Ajoutez des favoris depuis l’écran Marché en direct.';

  @override
  String get recentTransactionsError =>
      'Un problème est survenu lors du chargement des transactions récentes.';

  @override
  String get noTransactionsYet => 'Aucune transaction';

  @override
  String get noTransactionsDescription =>
      'Les achats et ventes apparaîtront ici.';

  @override
  String unitsWithDate(Object date, Object quantity) {
    return '$quantity unités • $date';
  }

  @override
  String get buy => 'Achat';

  @override
  String get sell => 'Vente';

  @override
  String confidencePercent(Object percent) {
    return 'Confiance $percent %';
  }

  @override
  String get myAssets => 'Mes actifs';

  @override
  String get asset => 'Actif';

  @override
  String get assets => 'Actifs';

  @override
  String get portfolioAssets => 'Actifs du portefeuille';

  @override
  String get pdfReport => 'Rapport PDF';

  @override
  String get excelReport => 'Rapport Excel';

  @override
  String get reportDataWaiting =>
      'En attente des données du portefeuille pour le rapport.';

  @override
  String get reportCouldNotBeCreated => 'Le rapport n’a pas pu être créé.';

  @override
  String get portfolioLoadError =>
      'Un problème est survenu lors du chargement du portefeuille.';

  @override
  String get clear => 'Effacer';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get sort => 'Trier';

  @override
  String get selectSort => 'Choisir le tri';

  @override
  String get assetsTitle => 'Actifs';

  @override
  String get allAssets => 'Tous les actifs';

  @override
  String get noMatchingAssets => 'Aucun actif ne correspond à votre recherche.';

  @override
  String get noPortfolioAssets => 'Aucun actif dans le portefeuille.';

  @override
  String get noAssetsInCategory => 'Aucun actif dans cette catégorie.';

  @override
  String get quantity => 'Quantité';

  @override
  String get livePrice => 'Cours en direct';

  @override
  String get assetDetails => 'Détails de l’actif';

  @override
  String get category => 'Catégorie';

  @override
  String get purchaseDate => 'Date d’achat';

  @override
  String get unitCost => 'Coût unitaire';

  @override
  String get totalCost => 'Coût total';

  @override
  String get paymentSource => 'Source de paiement';

  @override
  String get tryCashSource => 'Liquidités TRY';

  @override
  String get externalSource => 'Source externe';

  @override
  String get unspecified => 'Non précisé';

  @override
  String get viewTransactionHistory => 'Voir l’historique des transactions';

  @override
  String get dateUnavailable => 'Date indisponible';

  @override
  String get marketOpen => 'Marché ouvert';

  @override
  String get marketClosed => 'Marché fermé';

  @override
  String get preMarket => 'Avant séance';

  @override
  String get afterHours => 'Après séance';

  @override
  String get alwaysOpen => 'Ouvert 24 h/24, 7 j/7';

  @override
  String get marketStatusUnknown => 'État du marché inconnu';

  @override
  String get retry => 'Réessayer';

  @override
  String get lastUpdate => 'Dernière mise à jour';

  @override
  String get cashTitle => 'Liquidités TRY';

  @override
  String get availableCash => 'Liquidités TRY disponibles';

  @override
  String get cashDescription =>
      'Séparées de la performance des investissements, incluses dans le patrimoine financier total.';

  @override
  String get addMoney => 'Ajouter des fonds';

  @override
  String get withdrawMoney => 'Retirer des fonds';

  @override
  String get cashMovements => 'Mouvements de trésorerie';

  @override
  String get deposit => 'Dépôt';

  @override
  String get withdrawal => 'Retrait';

  @override
  String get assetPurchase => 'Achat d’actif';

  @override
  String get assetSale => 'Vente d’actif';

  @override
  String get balanceAdjustment => 'Ajustement du solde';

  @override
  String get edit => 'Modifier';

  @override
  String get delete => 'Supprimer';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get enterValidAmount => 'Saisissez un montant valide.';

  @override
  String get movementActions => 'Actions du mouvement';

  @override
  String get deleteCashMovement => 'Supprimer le mouvement';

  @override
  String get deleteCashMovementQuestion =>
      'Supprimer ce mouvement de trésorerie ? Le solde sera recalculé.';

  @override
  String get cashMovementEdited => 'Modifié';

  @override
  String get editCashMovement => 'Modifier le mouvement';

  @override
  String get addTryCash => 'Ajouter des liquidités TRY';

  @override
  String get withdrawTryCash => 'Retirer des liquidités TRY';

  @override
  String get amount => 'Montant';

  @override
  String get optionalNote => 'Note (facultative)';

  @override
  String get addToBalance => 'Ajouter au solde';

  @override
  String get withdrawFromBalance => 'Retirer du solde';

  @override
  String get noCashMovements =>
      'Aucun mouvement de trésorerie. Créez votre premier solde TRY avec « Ajouter des fonds ».';

  @override
  String get mixed => 'Mixte';

  @override
  String get liveMarketDataLoading =>
      'Chargement des données de marché en direct...';

  @override
  String get livePriceUnavailable =>
      'Aucun cours en direct n’est encore disponible pour cet actif.';

  @override
  String get currencyMismatch =>
      'Le coût et le cours en direct utilisent des devises différentes.';

  @override
  String get priceLoading => 'Chargement du cours...';

  @override
  String get noLivePrice => 'Aucun cours en direct';

  @override
  String get sevenDays => '7 jours';

  @override
  String get oneMonth => '1 mois';

  @override
  String get threeMonths => '3 mois';

  @override
  String get sixMonths => '6 mois';

  @override
  String get custom => 'Personnalisé';

  @override
  String get dateRange => 'Choisir une période';

  @override
  String get start => 'Début';

  @override
  String get end => 'Fin';

  @override
  String get notSelected => 'Non sélectionné';

  @override
  String get applyDateRange => 'Appliquer la période';

  @override
  String transactionRecordsFound(Object count) {
    return '$count transactions trouvées.';
  }

  @override
  String get noTransactionRecords => 'Aucune transaction trouvée.';

  @override
  String get view => 'Afficher';

  @override
  String get transactionAmount => 'Montant de la transaction';

  @override
  String get unitPrice => 'Prix unitaire';

  @override
  String get transactionDate => 'Date de transaction';

  @override
  String get transactionType => 'Type de transaction';

  @override
  String get note => 'Note';

  @override
  String get editTransaction => 'Modifier la transaction';

  @override
  String get deleteTransaction => 'Supprimer la transaction';

  @override
  String get deleteTransactionQuestion =>
      'Cette transaction sera définitivement supprimée. Voulez-vous continuer ?';

  @override
  String get transactionDeleted => 'Transaction supprimée.';

  @override
  String get changeHistory => 'Historique des modifications';

  @override
  String get lastEdit => 'Dernière modification';

  @override
  String get editedWithoutHistory =>
      'Cette transaction a été modifiée. Les détails précédents n’ont pas été enregistrés.';

  @override
  String get previousTransactionVersion => 'Version précédente';

  @override
  String get newTransactionVersion => 'Nouvelle version';

  @override
  String get transactionDetail => 'Détails de la transaction';

  @override
  String get myPortfolio => 'Mon portefeuille';

  @override
  String get assetSearchLabel => 'Rechercher un actif';

  @override
  String get assetSearchHint => 'Ex. : ASELS, USD, Or...';

  @override
  String get clearAsset => 'Effacer l’actif';

  @override
  String get requiredField => 'Ce champ est obligatoire.';

  @override
  String get enterValidNumber => 'Saisissez un nombre valide.';

  @override
  String get salesProceeds => 'Produit de la vente';

  @override
  String get transferToTryCash => 'Transférer vers les liquidités TRY';

  @override
  String get outsidePortfolio => 'Hors portefeuille';

  @override
  String get currentTryCash => 'Liquidités TRY actuelles';

  @override
  String get insufficient => 'Insuffisant';

  @override
  String get afterTransaction => 'Après';

  @override
  String get externalSourceNoCashImpact =>
      'Source externe sélectionnée ; les liquidités TRY ne seront pas affectées.';

  @override
  String get calculatingTryEquivalent =>
      'Calcul de l’équivalent TRY au taux actuel…';

  @override
  String get approximateCashDeduction =>
      'Montant approximatif déduit des liquidités TRY';

  @override
  String get addNoteHint => 'Ajouter une note...';

  @override
  String get saving => 'Enregistrement...';

  @override
  String get transactionSaved => 'Transaction enregistrée';

  @override
  String get saveTransaction => 'Enregistrer la transaction';

  @override
  String get transactionCouldNotBeSaved =>
      'Impossible d’enregistrer la transaction';

  @override
  String get selectTransactionDate => 'Sélectionner la date de transaction';

  @override
  String get applyDate => 'Appliquer la date';

  @override
  String get priceAlerts => 'Alertes de prix';

  @override
  String get deleteAlertQuestion => 'Supprimer l’alerte ?';

  @override
  String get deleteAlertDescription =>
      'L’alerte de prix de cet actif sera supprimée.';

  @override
  String get checkPricesNow => 'Vérifier les prix maintenant';

  @override
  String get noPriceAlerts => 'Vous n’avez pas encore d’alerte de prix';

  @override
  String get noPriceAlertsDescription =>
      'Sélectionnez un actif et créez des alertes distinctes pour les seuils haut et bas.';

  @override
  String get addFirstAlert => 'Ajouter la première alerte';

  @override
  String get myAlerts => 'Mes alertes';

  @override
  String get alertCheckingInfo =>
      'Les alertes sont vérifiées à l’ouverture de l’application et lors de l’actualisation des prix. Le suivi continu en arrière-plan sera activé ultérieurement par notification serveur.';

  @override
  String get addAlert => 'Ajouter une alerte';

  @override
  String get priceTracking => 'Suivi des prix';

  @override
  String get activeAlerts => 'actives';

  @override
  String get totalAlerts => 'alertes au total';

  @override
  String get aboveTarget => 'Dépasse';

  @override
  String get belowTarget => 'Passe sous';

  @override
  String get once => 'Une seule fois';

  @override
  String get everyThresholdCrossing =>
      'À chaque nouveau franchissement de seuil';

  @override
  String get deleteAlert => 'Supprimer l’alerte';

  @override
  String get newPriceAlert => 'Nouvelle alerte de prix';

  @override
  String get selectAssetFromList => 'Sélectionnez un actif dans la liste.';

  @override
  String get checkAssetAndTargetPrice => 'Vérifiez l’actif et le prix cible.';

  @override
  String get alertCouldNotBeSaved => 'Impossible d’enregistrer l’alerte';

  @override
  String get livePriceLoading => 'Chargement du prix en direct...';

  @override
  String get manualTargetPrice =>
      'Prix en direct indisponible ; vous pouvez saisir la cible manuellement.';

  @override
  String get currentPrice => 'Prix actuel';

  @override
  String get targetPrice => 'Prix cible';

  @override
  String get enterValidTargetPrice => 'Saisissez un prix cible valide.';

  @override
  String get notificationFrequency => 'Fréquence des notifications';

  @override
  String get notifyOnceAndDisable =>
      'Notifier une fois puis désactiver l’alerte';

  @override
  String get notifyEveryCrossing => 'Notifier à chaque nouveau franchissement';

  @override
  String get saveAlert => 'Enregistrer l’alerte';

  @override
  String get categories => 'catégories';

  @override
  String get totalCategoryValue => 'Valeur totale de la catégorie';

  @override
  String get quantityDescending => 'Quantité ↓ : décroissante';

  @override
  String get quantityAscending => 'Quantité ↑ : croissante';

  @override
  String get costDescending => 'Coût ↓ : décroissant';

  @override
  String get costAscending => 'Coût ↑ : croissant';

  @override
  String get liveData => 'Données en direct';

  @override
  String get catalogReady => 'Catalogue disponible';

  @override
  String get comingSoon => 'Bientôt';

  @override
  String get marketsMoving => 'Les marchés sont en mouvement';

  @override
  String get marketInformationNotice =>
      'Cet écran est fourni à titre informatif. Pour trouver d’autres instruments et ajouter une transaction, utilisez la recherche de l’écran Transaction.';

  @override
  String get dataUpdating => 'Mise à jour des données';

  @override
  String get refreshMarket => 'Actualiser le marché';

  @override
  String get favorites => 'Favoris';

  @override
  String get usa => 'États-Unis';

  @override
  String get metal => 'Métaux';

  @override
  String get removeFromFavorites => 'Retirer des favoris';

  @override
  String get addToFavorites => 'Ajouter aux favoris';

  @override
  String get portfolioAiScore => 'Score IA du portefeuille';

  @override
  String get attentionRequired => 'Attention requise';

  @override
  String get good => 'Bon';

  @override
  String get stable => 'Stable';

  @override
  String get aiStrongMessage =>
      'L’IA juge votre portefeuille solide aujourd’hui.';

  @override
  String get aiImprovementMessage =>
      'L’IA voit des axes d’amélioration dans votre portefeuille.';

  @override
  String get aiRiskMessage =>
      'L’IA détecte des risques dans votre portefeuille qui nécessitent votre attention.';

  @override
  String get reviewPortfolioTogether => 'Évaluons votre portefeuille ensemble';

  @override
  String get distributionBalance => 'Équilibre de la répartition';

  @override
  String get askAiToBalancePortfolio =>
      'Demandez à MyFin AI comment équilibrer votre portefeuille';

  @override
  String get reduceConcentrationQuestion =>
      'Comment réduire la concentration ?';

  @override
  String get balancedDistributionQuestion =>
      'À quoi ressemblerait une répartition plus équilibrée ?';

  @override
  String get searchResults => 'Résultats de recherche';

  @override
  String get minimumTwoCharacters =>
      'Saisissez au moins 2 caractères pour rechercher.';

  @override
  String get noAssetsToDisplay =>
      'Aucun actif n’est disponible dans cette section.';

  @override
  String get marketMood => 'Humeur du marché';

  @override
  String get marketRiskAppetite => 'Appétit mondial et local pour le risque';

  @override
  String get marketIndicatorsLoading =>
      'Chargement des indicateurs du marché...';

  @override
  String get marketBreadth => 'Étendue du marché';

  @override
  String get dataConfidence => 'Fiabilité des données';

  @override
  String get coverage => 'Couverture';

  @override
  String indicatorCount(int count) {
    return '$count indicateurs';
  }

  @override
  String get featuredIndicators => 'Indicateurs clés';

  @override
  String get limitedDataNotice =>
      'La couverture des données est limitée ; ce résultat est préliminaire.';

  @override
  String get marketMoodMethod =>
      'Calculé à partir du BIST, des indices mondiaux, des cryptos, de l’or et des devises.';

  @override
  String get aiDecision => 'Décision IA';

  @override
  String get strengths => 'Points forts';

  @override
  String get riskLevel => 'Niveau de risque';

  @override
  String get investmentStyle => 'Style d’investissement';

  @override
  String get aiTimeline => 'Chronologie IA';

  @override
  String get noTimelineData => 'Aucune donnée chronologique pour le moment.';

  @override
  String get aiRecommendations => 'Recommandations IA';

  @override
  String get noRecommendations => 'Aucune recommandation.';

  @override
  String get priceUnavailable => 'Prix indisponible';

  @override
  String get dataUnavailable => 'Données indisponibles';

  @override
  String get marketDataLoadError =>
      'Les données du marché n’ont pas pu être chargées.';

  @override
  String anomalousDataExcluded(String indicators) {
    return 'Des données journalières anormales ont été détectées pour $indicators et exclues du score.';
  }

  @override
  String get strongRiskAppetite => 'Fort appétit pour le risque';

  @override
  String get riskAppetite => 'Appétit pour le risque';

  @override
  String get neutral => 'Neutre';

  @override
  String get cautious => 'Prudent';

  @override
  String get riskOff => 'Aversion au risque';

  @override
  String get insufficientData => 'Données insuffisantes';

  @override
  String get myProfile => 'Mon profil';

  @override
  String get emailNotFound => 'E-mail introuvable';

  @override
  String get standardMembership => 'Abonnement standard';

  @override
  String get personalInformation => 'Informations personnelles';

  @override
  String get profileUpdated =>
      'Les informations de votre profil ont été mises à jour.';

  @override
  String get profileUpdateFailed =>
      'Votre profil n’a pas pu être mis à jour. Réessayez.';

  @override
  String get fullNameTooShort =>
      'Le nom complet doit comporter au moins 2 caractères.';

  @override
  String get fullNameTooLong =>
      'Le nom complet ne peut pas dépasser 60 caractères.';

  @override
  String get emailIdentityDescription =>
      'Votre adresse e-mail sert d’identité de compte.';

  @override
  String get newPortfolioProfile => 'Nouveau profil de portefeuille';

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get profileName => 'Nom du profil';

  @override
  String get profileNameExample => 'ex. Compte de mon conjoint';

  @override
  String get icon => 'Icône';

  @override
  String get color => 'Couleur';

  @override
  String get lockThisProfile => 'Verrouiller ce profil';

  @override
  String get optionalSixDigitPin => 'PIN facultatif à 6 chiffres';

  @override
  String get sixDigitPin => 'PIN à 6 chiffres';

  @override
  String get repeatPin => 'Saisissez à nouveau le PIN';

  @override
  String get allowBiometricUnlock => 'Autoriser le déverrouillage biométrique';

  @override
  String get pinMustBeSixDigits => 'Le PIN doit comporter 6 chiffres.';

  @override
  String get pinsDoNotMatch => 'Les PIN ne correspondent pas.';

  @override
  String get createProfile => 'Créer le profil';

  @override
  String get save => 'Enregistrer';

  @override
  String get portfolioProfilesDescription =>
      'Le portefeuille, les liquidités, les transactions et les analyses de chaque profil sont entièrement séparés.';

  @override
  String get defaultProfile => 'Profil par défaut';

  @override
  String get activeProfileStatus => 'Profil actif';

  @override
  String get independentPortfolio => 'Portefeuille indépendant';

  @override
  String get profileLock => 'Verrouillage du profil';

  @override
  String get createNewProfile => 'Créer un nouveau profil';

  @override
  String get performanceReport => 'Rapport de performance';

  @override
  String get today => 'Aujourd’hui';

  @override
  String get threeDays => '3 jours';

  @override
  String get sevenDayRange => '7 jours';

  @override
  String get oneMonthRange => '1 mois';

  @override
  String get performanceDateRange => 'Période de performance';

  @override
  String reportCreateFailed(String error) {
    return 'Le rapport n’a pas pu être créé : $error';
  }

  @override
  String rangePerformance(String range) {
    return 'Performance sur $range';
  }

  @override
  String get actualDailyPortfolioCloses =>
      'Clôtures quotidiennes réelles du portefeuille.';

  @override
  String get totalProfitLoss => 'Gain / perte total';

  @override
  String get returnRate => 'Taux de rendement';

  @override
  String get netCapitalMovement => 'Mouvement net de capitaux';

  @override
  String get trackedAssets => 'Actifs suivis';

  @override
  String get smartFinanceChat => 'Chat financier intelligent';

  @override
  String get smartFinanceChatDescription =>
      'Analysez votre portefeuille, comprenez les risques, simplifiez les évolutions du marché et prenez des décisions plus éclairées.';

  @override
  String get scanPortfolioNews => 'Analyser les actualités du portefeuille';

  @override
  String get tapToAsk => 'Touchez pour demander';

  @override
  String get distributionChart => 'Graphique de répartition';

  @override
  String get profitLossChart => 'Graphique gains/pertes';

  @override
  String get askMyFinAiHint => 'Demander à MyFin AI...';

  @override
  String get profitLossDetail => 'Détail des gains / pertes';

  @override
  String get portfolioDataUnavailable =>
      'Impossible de charger les données du portefeuille.';

  @override
  String get noAssetsForPerformance =>
      'Aucun actif avec une performance affichable.';

  @override
  String get winners => 'Gagnants';

  @override
  String get losers => 'Perdants';

  @override
  String get assetPerformance => 'Performance des actifs';

  @override
  String get price => 'Prix';

  @override
  String get sortHighestToLowest => 'Du plus élevé au plus faible';

  @override
  String get sortLowestToHighest => 'Du plus faible au plus élevé';

  @override
  String get noAssetsForFilter => 'Aucun actif ne correspond à ce filtre.';

  @override
  String currentPortfolioValue(String value) {
    return 'Valeur actuelle du portefeuille $value';
  }

  @override
  String get edited => 'Modifié';

  @override
  String profileSaveFailed(String error) {
    return 'Impossible d’enregistrer le profil : $error';
  }

  @override
  String deleteProfileQuestion(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get deleteProfileWarning =>
      'Le portefeuille, les transactions, les liquidités et l’historique de ce profil seront supprimés. Cette action est irréversible.';

  @override
  String get deleteProfile => 'Supprimer le profil';

  @override
  String profileLockTitle(String name) {
    return 'Verrouillage du profil $name';
  }

  @override
  String get profileLockDescription =>
      'Vous pouvez modifier le PIN ou supprimer le verrouillage de ce profil.';

  @override
  String get forgotPin => 'PIN oublié';

  @override
  String get removeLock => 'Supprimer le verrouillage';

  @override
  String get changePin => 'Modifier le PIN';

  @override
  String get profileLockRemoved => 'Verrouillage du profil supprimé.';

  @override
  String get setNewPin => 'Définir un nouveau PIN';

  @override
  String get addProfileLock => 'Ajouter un verrouillage';

  @override
  String setPinForProfile(String name) {
    return 'Définissez un PIN à 6 chiffres pour $name.';
  }

  @override
  String get saveLock => 'Enregistrer le verrouillage';

  @override
  String get profileLockEnabled => 'Verrouillage du profil activé.';

  @override
  String profileLocked(String name) {
    return '$name est verrouillé';
  }

  @override
  String get invalidPin => 'PIN incorrect.';

  @override
  String get profilePin => 'PIN du profil';

  @override
  String get unlockProfile => 'Ouvrir le profil';

  @override
  String get resetPin => 'Réinitialiser le PIN';

  @override
  String quantityWithUnit(String quantity) {
    return '$quantity unités';
  }

  @override
  String get couldNotCalculate => 'Calcul impossible';

  @override
  String get contactUs => 'Nous contacter';

  @override
  String get contactSettingsSubtitle =>
      'Envoyez-nous une question, une idée ou un problème';

  @override
  String get contactTitle => 'Comment pouvons-nous vous aider ?';

  @override
  String get contactDescription =>
      'Envoyez votre message en toute sécurité à notre équipe. Nous répondrons à l’adresse e-mail indiquée ci-dessous.';

  @override
  String get contactReplyEmail => 'E-mail de réponse';

  @override
  String get contactSubject => 'Sujet';

  @override
  String get contactCategoryFeedback => 'Commentaire général';

  @override
  String get contactCategoryTechnical => 'Problème technique';

  @override
  String get contactCategoryAccount => 'Compte et sécurité';

  @override
  String get contactCategorySuggestion =>
      'Suggestion ou demande de fonctionnalité';

  @override
  String get contactMessage => 'Votre message';

  @override
  String get contactNameRequired => 'Veuillez saisir votre nom complet.';

  @override
  String get contactMessageRequired =>
      'Le message doit contenir au moins 10 caractères.';

  @override
  String get contactPrivacyNote =>
      'Vos coordonnées servent uniquement à répondre à cette demande. L’adresse du destinataire reste masquée pour des raisons de sécurité.';

  @override
  String get contactSend => 'Envoyer le message';

  @override
  String get contactSending => 'Envoi...';

  @override
  String get contactSent =>
      'Votre message a bien été reçu. Nous vous répondrons rapidement.';

  @override
  String get contactSendFailed =>
      'Le message n’a pas pu être envoyé. Vérifiez votre connexion et réessayez.';

  @override
  String get contactServiceUnavailable =>
      'Le service de contact n’est pas encore activé. Veuillez réessayer plus tard.';

  @override
  String get contactRateLimited =>
      'Veuillez attendre une minute avant d’envoyer un autre message.';

  @override
  String get exploreDemo => 'Explorer avec un portefeuille exemple';

  @override
  String get demoStartFailed =>
      'La démo n’a pas pu démarrer. Veuillez réessayer.';

  @override
  String get demoSaveTitle => 'Vous êtes prêt à créer votre portefeuille';

  @override
  String get demoSaveDescription =>
      'Créez un compte gratuit pour enregistrer vos transactions et les synchroniser entre vos appareils.';

  @override
  String get demoCreateAccount => 'Créer un compte gratuit';

  @override
  String get demoPortfolioBanner =>
      'Vous consultez le portefeuille de démonstration';

  @override
  String get deleteAccountQuestion => 'Supprimer définitivement votre compte ?';

  @override
  String get deleteAccountWarning =>
      'Vos portefeuilles, transactions, mouvements de trésorerie, profils et compte seront supprimés. Saisissez SİL pour continuer.';

  @override
  String get deleteAccountConfirmation => 'Saisissez SİL pour confirmer';

  @override
  String get deleteAccountSubtitle =>
      'Supprimer définitivement le compte et toutes les données';

  @override
  String get deletingAccount => 'Suppression du compte et des données...';

  @override
  String get deleteAccountFailed =>
      'Le compte n’a pas pu être supprimé. Veuillez réessayer plus tard.';

  @override
  String get premiumTitle => 'MyFin Premium';

  @override
  String get premiumSubtitle =>
      'Suivez votre portefeuille sans limite et accédez aux analyses avancées et à plus d’IA.';

  @override
  String get premiumMonthly => 'Mensuel';

  @override
  String get premiumYearly => 'Annuel';

  @override
  String get premiumMonthlyPrice => '4,99 € / mois';

  @override
  String get premiumYearlyPrice => '39,99 € / an';

  @override
  String get premiumYearlySaving => 'Tarif avantageux avec l’abonnement annuel';

  @override
  String get premiumSubscribe => 'Passer à Premium';

  @override
  String get premiumRestore => 'Restaurer les achats';

  @override
  String get premiumComingSoon =>
      'La connexion aux abonnements des stores est en préparation.';

  @override
  String get premiumProcessing => 'Traitement en cours...';

  @override
  String get premiumSignInRequired =>
      'Connectez-vous à votre compte gratuit ou créez-en un pour acheter Premium.';

  @override
  String get premiumPurchaseSuccess =>
      'Votre abonnement Premium est maintenant actif.';

  @override
  String get premiumActive => 'Premium actif';

  @override
  String get premiumActiveSubtitle =>
      'Toutes les fonctionnalités Premium sont actives sur votre compte.';

  @override
  String get premiumPurchaseCancelled => 'L’achat a été annulé.';

  @override
  String get premiumPurchaseFailed =>
      'L’achat n’a pas pu être finalisé. Veuillez réessayer.';

  @override
  String get premiumRestoreSuccess => 'Votre achat Premium a été restauré.';

  @override
  String get premiumRestoreEmpty =>
      'Aucun achat actif n’a été trouvé pour ce compte Apple.';

  @override
  String get premiumFeatureAssets => 'Actifs actifs illimités';

  @override
  String get premiumFeatureProfiles => '5 profils de portefeuille distincts';

  @override
  String get premiumFeatureAi => '60 crédits IA par mois';

  @override
  String get premiumFeatureReports => 'Rapports PDF et Excel';

  @override
  String get premiumFeatureAlerts => '20 alertes de prix';

  @override
  String get premiumRequiredTitle =>
      'Cette fonctionnalité est incluse dans Premium';

  @override
  String get premiumAssetLimit =>
      'Le forfait gratuit permet jusqu’à 10 actifs actifs.';

  @override
  String get premiumProfileLimit =>
      'Le forfait gratuit permet un profil de portefeuille.';

  @override
  String get premiumAlertLimit =>
      'Le forfait gratuit permet jusqu’à 3 alertes de prix.';

  @override
  String get premiumReportRequired =>
      'Passez à Premium pour exporter des rapports PDF ou Excel.';

  @override
  String aiCreditsRemaining(int count) {
    return 'Il vous reste $count crédits IA ce mois-ci';
  }
}
