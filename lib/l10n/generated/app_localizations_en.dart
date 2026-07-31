// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'MyFin';

  @override
  String get home => 'Home';

  @override
  String get portfolio => 'Portfolio';

  @override
  String get transaction => 'Transaction';

  @override
  String get settings => 'Settings';

  @override
  String get closeTransactionMenu => 'Close transaction menu';

  @override
  String get account => 'Account';

  @override
  String get preferences => 'Preferences';

  @override
  String get securityAndPrivacy => 'Security and privacy';

  @override
  String get myFinUser => 'MyFin user';

  @override
  String get emailNotConnected => 'Email not connected';

  @override
  String get viewAndEditProfile => 'View and edit profile';

  @override
  String get portfolioProfiles => 'Portfolio profiles';

  @override
  String activeProfile(String name) {
    return 'Active: $name';
  }

  @override
  String get activeProfileLabel => 'Active profile:';

  @override
  String get personal => 'Personal';

  @override
  String get primaryCurrency => 'Primary currency';

  @override
  String get primaryCurrencyDescription => 'Used in new summaries and reports.';

  @override
  String get loading => 'Loading...';

  @override
  String get notifications => 'Notifications';

  @override
  String get checkingPermission => 'Checking permission...';

  @override
  String get allowPriceAlertNotifications => 'Allow price alert notifications';

  @override
  String get notificationPermissionGranted =>
      'Notifications are enabled. Price alerts can send notifications.';

  @override
  String get notificationPermissionDenied =>
      'Notifications are not allowed. You can enable them in device settings.';

  @override
  String get appearance => 'Appearance';

  @override
  String get premiumLightTheme => 'Premium light theme';

  @override
  String get language => 'Language';

  @override
  String get languageDescription => 'Choose the application language';

  @override
  String get systemLanguage => 'System language';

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
  String get changePassword => 'Reset password';

  @override
  String get sendSecureLink => 'Send a secure link to your email';

  @override
  String get passwordReset => 'Password reset';

  @override
  String sendPasswordResetQuestion(String email) {
    return 'Send a password reset link to $email?';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get send => 'Send';

  @override
  String get passwordResetSent => 'Password reset email sent.';

  @override
  String emailCouldNotBeSent(String error) {
    return 'Email could not be sent: $error';
  }

  @override
  String get privacySummary => 'Privacy summary';

  @override
  String get privacySummarySubtitle => 'See how your data is used';

  @override
  String get privacySummaryBody =>
      'Your portfolio and transaction data is stored with your account. Price alerts are stored on this device. MyFin Intelligence uses your data only to create analyses you request.';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get ok => 'OK';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountSoon => 'Secure data deletion is coming soon';

  @override
  String get intelligenceSubtitle => 'AI analysis and chat center';

  @override
  String get aboutApp => 'About the app';

  @override
  String get signOut => 'Sign Out';

  @override
  String get signOutQuestion => 'Sign out?';

  @override
  String get signOutDescription =>
      'Your session on this device will be closed.';

  @override
  String get tryCurrency => 'Turkish Lira';

  @override
  String get usdCurrency => 'US Dollar';

  @override
  String get eurCurrency => 'Euro';

  @override
  String get loginSubtitle => 'Sign in to your account';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Forgot password';

  @override
  String get login => 'Sign In';

  @override
  String get registerPrompt => 'Don\'t have an account? Sign up';

  @override
  String get fillEmailAndPassword => 'Please enter your email and password.';

  @override
  String get emailNotVerified =>
      'Your email is not verified. We sent a new verification link; check your inbox and spam folder.';

  @override
  String get verificationMayBeDelayed =>
      'The link may take a few minutes to arrive. You can sign in after verification.';

  @override
  String get unexpectedLoginError =>
      'An unexpected error occurred while signing in.';

  @override
  String get invalidEmail => 'The email address is invalid.';

  @override
  String get userDisabled => 'This user account has been disabled.';

  @override
  String get wrongCredentials =>
      'Incorrect email or password. Use the link below if you forgot your password.';

  @override
  String get tooManyAttempts => 'Too many attempts. Please wait and try again.';

  @override
  String get networkError => 'Could not connect to the internet.';

  @override
  String loginFailed(Object error) {
    return 'Sign in failed: $error';
  }

  @override
  String get joinMyFin => 'Join MyFin';

  @override
  String get registerSubtitle =>
      'Start managing your financial future in one place';

  @override
  String get fullName => 'Full name';

  @override
  String get repeatPassword => 'Repeat password';

  @override
  String get fillAllFields => 'Please complete all fields.';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match.';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters.';

  @override
  String accountCreated(Object email) {
    return 'Your account was created. Verify it using the link sent to $email. Check your spam folder if you cannot find the email.';
  }

  @override
  String get unexpectedRegisterError =>
      'An unexpected error occurred while creating the account.';

  @override
  String get emailAlreadyInUse => 'This email address is already registered.';

  @override
  String get weakPassword => 'The password is too weak.';

  @override
  String registerFailed(Object error) {
    return 'Registration failed: $error';
  }

  @override
  String get register => 'Sign Up';

  @override
  String get backToLogin => 'Back to sign in';

  @override
  String get resetYourPassword => 'Reset Your Password';

  @override
  String get resetPasswordSubtitle =>
      'We\'ll send a link to help you access your account';

  @override
  String get enterValidEmail => 'Enter a valid email address.';

  @override
  String get resetLinkSent =>
      'Password reset link sent. Check your inbox and spam folder.';

  @override
  String get tooManyRequests => 'Too many requests. Please wait and try again.';

  @override
  String get resetLinkFailed =>
      'The link could not be sent. Check your email address.';

  @override
  String get sendResetLink => 'Send Reset Link';

  @override
  String get smartInvestmentTracking => 'Smart investment tracking';

  @override
  String get portfolioSummary => 'Portfolio Summary';

  @override
  String get totalPortfolio => 'Total Portfolio';

  @override
  String costWithValue(Object value) {
    return 'Cost: $value';
  }

  @override
  String get financialAssets => 'Financial Assets';

  @override
  String get cashManagement => 'Cash management';

  @override
  String get investments => 'Investments';

  @override
  String get tryCash => 'TRY Cash';

  @override
  String get totalAssets => 'Total Assets';

  @override
  String get currentValue => 'Current value';

  @override
  String get investmentAndCash => 'Investments + cash';

  @override
  String get askMyFinAi => 'Ask MyFin AI';

  @override
  String get talkAboutPortfolioOrMarket =>
      'Talk about your portfolio or the market';

  @override
  String get aiPoweredPortfolioCenter => 'AI-powered portfolio center';

  @override
  String get quickPerformance => 'Quick Performance';

  @override
  String get detail => 'Details';

  @override
  String get lastSevenDaysPerformance => 'Last 7 Days Performance';

  @override
  String get trend => 'Trend';

  @override
  String get portfolioDistribution => 'Portfolio Distribution';

  @override
  String get portfolioPulse => 'Portfolio Pulse';

  @override
  String get smartInsights => 'Smart Insights';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get watch => 'Watch';

  @override
  String get transactions => 'Transactions';

  @override
  String get all => 'All';

  @override
  String get newItem => 'New';

  @override
  String get market => 'Market';

  @override
  String get history => 'History';

  @override
  String get best => 'Best';

  @override
  String get weakest => 'Weakest';

  @override
  String get noData => 'No Data';

  @override
  String get momentum => 'Momentum';

  @override
  String get risk => 'Risk';

  @override
  String get dailyTrend => 'Daily Trend';

  @override
  String get positive => 'Positive';

  @override
  String get low => 'Low';

  @override
  String get waiting => 'Waiting';

  @override
  String get distributionNoData => 'No distribution data';

  @override
  String get distributionNoDataDescription =>
      'Add assets to your portfolio to view the distribution.';

  @override
  String get portfolioPulseWaiting => 'Portfolio pulse is waiting';

  @override
  String get portfolioPulseWaitingDescription =>
      'Add assets to generate a portfolio balance analysis.';

  @override
  String get smartInsightsWaiting => 'Smart insights are waiting';

  @override
  String get smartInsightsWaitingDescription =>
      'Insights will appear after portfolio data is available.';

  @override
  String get portfolioBalanceStrong => 'Portfolio balance is strong';

  @override
  String get portfolioBalanceWatch => 'Portfolio balance needs attention';

  @override
  String get highRiskConcentration => 'High concentration risk';

  @override
  String get other => 'Other';

  @override
  String get aiPositiveOutlook => 'Positive AI outlook';

  @override
  String get aiAttentionAlert => 'AI attention alert';

  @override
  String get aiBalancedOutlook => 'Balanced AI outlook';

  @override
  String get newTransaction => 'New Transaction';

  @override
  String get transactionHistory => 'Transaction History';

  @override
  String get priceAlert => 'Price Alert';

  @override
  String get liveMarket => 'Live Market';

  @override
  String get profitLoss => 'Profit / Loss';

  @override
  String get cost => 'Cost';

  @override
  String get diversity => 'Diversification';

  @override
  String get sector => 'Sector';

  @override
  String get currency => 'Currency';

  @override
  String get gold => 'Gold';

  @override
  String get stock => 'Stock';

  @override
  String get foreignCurrency => 'FX';

  @override
  String get crypto => 'Crypto';

  @override
  String get current => 'Current';

  @override
  String get reportCreate => 'Create report';

  @override
  String get searchAsset => 'Search assets...';

  @override
  String get myFinUserFallback => 'MyFin user';

  @override
  String get notSignedIn => 'Not signed in';

  @override
  String get guestUser => 'Guest user';

  @override
  String get myAccountSettings => 'Account settings';

  @override
  String get signIn => 'Sign in';

  @override
  String get portfolioEmpty => 'Your portfolio is empty.';

  @override
  String get refresh => 'Refresh';

  @override
  String get performanceHistoryBuilding =>
      'Building your actual performance history.';

  @override
  String get distributionWaiting => 'Waiting for distribution data.';

  @override
  String assetCountDistributionTracked(Object count) {
    return '$count assets • Distribution tracked';
  }

  @override
  String get fund => 'Fund';

  @override
  String get index => 'Index';

  @override
  String get commodity => 'Commodity';

  @override
  String get trendChartWaiting => 'Trend chart is waiting';

  @override
  String get trendChartWaitingDescription =>
      'A 7-day performance history will be created after you add assets.';

  @override
  String get historyBuilding => 'Building history';

  @override
  String get directionPositive => 'Positive direction';

  @override
  String get directionWeakening => 'Direction weakening';

  @override
  String get actualSevenDayCloses =>
      'Actual portfolio closes for the last 7 days.';

  @override
  String get firstDailyCloseSaved => 'The first daily close has been saved.';

  @override
  String dominantControlledStrong(Object category) {
    return '$category exposure is under control. The overall AI outlook is strong.';
  }

  @override
  String dominantPercentWatch(Object category, Object percent) {
    return '$category exposure is $percent%. Monitor the distribution regularly.';
  }

  @override
  String get portfolioWatchBalanced =>
      'The portfolio is at a manageable level. Keep it balanced with new purchases.';

  @override
  String dominantCategoryHigh(Object category) {
    return '$category dominates the portfolio. Consider diversification in new purchases.';
  }

  @override
  String get portfolioRiskSignalHigh =>
      'Portfolio risk signals are high. Review distribution and position sizes.';

  @override
  String aiEvidence(
    Object category,
    Object count,
    Object percent,
    Object score,
  ) {
    return '$category $percent% • $count assets • AI score $score';
  }

  @override
  String actionReduceConcentration(Object category, Object percent) {
    return '$category exposure is $percent%. Consider improving balance with new additions.';
  }

  @override
  String get actionKeepDiversification =>
      'Distribution looks balanced. Continue monitoring while preserving diversification.';

  @override
  String get actionReviewProfitTargets =>
      'The profit zone is strong. Review top gainers and target profit levels.';

  @override
  String get actionReviewLossRisk =>
      'Loss pressure has formed. Review average cost, stop levels and position sizes.';

  @override
  String get actionWaitForDirection =>
      'Performance is neutral. Watch market direction for a few more days before acting.';

  @override
  String get actionAddAlternatives =>
      'There are few assets in the portfolio. Adding alternatives to the watchlist may reduce risk.';

  @override
  String actionCompareWeekly(Object count) {
    return '$count assets are tracked. Compare changes using the weekly performance chart.';
  }

  @override
  String get strong => 'Strong';

  @override
  String get attention => 'Attention';

  @override
  String get balanced => 'Balanced';

  @override
  String get aiHealthyMessage =>
      'The portfolio shows healthy signals in both performance and distribution.';

  @override
  String aiConcentrationMessage(Object category) {
    return '$category concentration and performance should be monitored together.';
  }

  @override
  String get aiBalancedMessage =>
      'There is no clear portfolio alarm; monitoring and distribution control appear sufficient.';

  @override
  String get addFirstAssetForAnalysis =>
      'Add your first asset and MyFin will begin analysing your portfolio.';

  @override
  String get portfolioConcentrationHighSummary =>
      'Portfolio concentration is high. There is room to improve diversification.';

  @override
  String get portfolioHealthySummary =>
      'The portfolio balance looks healthy. Risk distribution is under control.';

  @override
  String get portfolioMediumSummary =>
      'Portfolio balance is moderate. It is useful to monitor major concentrations.';

  @override
  String get todayFocusReduceConcentration =>
      'Today’s focus: Reduce concentration';

  @override
  String get todayFocusKeepBalance => 'Today’s focus: Maintain balance';

  @override
  String get largestShare => 'Largest share';

  @override
  String get whatsOnYourMind => 'What’s on your mind?';

  @override
  String get riskAnalysis => 'Risk analysis';

  @override
  String get reviewDistribution => 'Review distribution';

  @override
  String get marketAgenda => 'Market agenda';

  @override
  String get balancePlan => 'Balance plan';

  @override
  String get riskAnalysisQuestion =>
      'Can you explain the most important risks in my portfolio and 3 steps I can take to reduce them?';

  @override
  String get distributionQuestion =>
      'Review my portfolio distribution and explain concentrated areas and alternatives for balancing it.';

  @override
  String get marketAgendaQuestion =>
      'Can you summarize today’s market agenda and developments that may affect my portfolio?';

  @override
  String get balancePlanQuestion =>
      'Create a short prioritized plan to improve the unbalanced distribution in my portfolio.';

  @override
  String get addFavoriteFromLiveMarket =>
      'Add favorite assets from the Live Market screen.';

  @override
  String get recentTransactionsError =>
      'There was a problem loading recent transactions.';

  @override
  String get noTransactionsYet => 'No transactions yet';

  @override
  String get noTransactionsDescription =>
      'Buy and sell transactions will appear here.';

  @override
  String unitsWithDate(Object date, Object quantity) {
    return '$quantity units • $date';
  }

  @override
  String get buy => 'Buy';

  @override
  String get sell => 'Sell';

  @override
  String confidencePercent(Object percent) {
    return '$percent% confidence';
  }

  @override
  String get myAssets => 'My Assets';

  @override
  String get asset => 'Asset';

  @override
  String get assets => 'Assets';

  @override
  String get portfolioAssets => 'Portfolio Assets';

  @override
  String get pdfReport => 'PDF Report';

  @override
  String get excelReport => 'Excel Report';

  @override
  String get reportDataWaiting => 'Waiting for portfolio data for the report.';

  @override
  String get reportCouldNotBeCreated => 'The report could not be created.';

  @override
  String get portfolioLoadError =>
      'There was a problem loading portfolio data.';

  @override
  String get clear => 'Clear';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get sort => 'Sort';

  @override
  String get selectSort => 'Select sorting';

  @override
  String get assetsTitle => 'Assets';

  @override
  String get allAssets => 'All Assets';

  @override
  String get noMatchingAssets => 'No assets match your search.';

  @override
  String get noPortfolioAssets => 'There are no portfolio assets yet.';

  @override
  String get noAssetsInCategory => 'There are no assets in this category.';

  @override
  String get quantity => 'Quantity';

  @override
  String get livePrice => 'Live price';

  @override
  String get assetDetails => 'Asset Details';

  @override
  String get category => 'Category';

  @override
  String get purchaseDate => 'Purchase date';

  @override
  String get unitCost => 'Unit cost';

  @override
  String get totalCost => 'Total cost';

  @override
  String get paymentSource => 'Payment source';

  @override
  String get tryCashSource => 'TRY Cash';

  @override
  String get externalSource => 'External Source';

  @override
  String get unspecified => 'Not specified';

  @override
  String get viewTransactionHistory => 'View transaction history';

  @override
  String get dateUnavailable => 'Date unavailable';

  @override
  String get marketOpen => 'Market open';

  @override
  String get marketClosed => 'Market closed';

  @override
  String get preMarket => 'Pre-market';

  @override
  String get afterHours => 'After hours';

  @override
  String get alwaysOpen => 'Open 24/7';

  @override
  String get marketStatusUnknown => 'Market status unknown';

  @override
  String get retry => 'Try again';

  @override
  String get lastUpdate => 'Last update';

  @override
  String get cashTitle => 'TRY Cash';

  @override
  String get availableCash => 'Available TRY Cash';

  @override
  String get cashDescription =>
      'Separate from investment performance; included in total financial assets.';

  @override
  String get addMoney => 'Add Money';

  @override
  String get withdrawMoney => 'Withdraw Money';

  @override
  String get cashMovements => 'Cash Movements';

  @override
  String get deposit => 'Deposit';

  @override
  String get withdrawal => 'Withdrawal';

  @override
  String get assetPurchase => 'Asset Purchase';

  @override
  String get assetSale => 'Asset Sale';

  @override
  String get balanceAdjustment => 'Balance Adjustment';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get enterValidAmount => 'Enter a valid amount.';

  @override
  String get movementActions => 'Movement actions';

  @override
  String get deleteCashMovement => 'Delete cash movement';

  @override
  String get deleteCashMovementQuestion =>
      'Delete this cash movement? The balance will be recalculated.';

  @override
  String get cashMovementEdited => 'Edited';

  @override
  String get editCashMovement => 'Edit Cash Movement';

  @override
  String get addTryCash => 'Add TRY Cash';

  @override
  String get withdrawTryCash => 'Withdraw TRY Cash';

  @override
  String get amount => 'Amount';

  @override
  String get optionalNote => 'Note (optional)';

  @override
  String get addToBalance => 'Add to Balance';

  @override
  String get withdrawFromBalance => 'Withdraw from Balance';

  @override
  String get noCashMovements =>
      'No cash movements yet. You can create your first TRY balance with “Add Money”.';

  @override
  String get mixed => 'Mixed';

  @override
  String get liveMarketDataLoading => 'Loading live market data...';

  @override
  String get livePriceUnavailable =>
      'A live price is not available for this asset yet.';

  @override
  String get currencyMismatch =>
      'The cost and live price use different currencies.';

  @override
  String get priceLoading => 'Loading price...';

  @override
  String get noLivePrice => 'No live price';

  @override
  String get sevenDays => '7 Days';

  @override
  String get oneMonth => '1 Month';

  @override
  String get threeMonths => '3 Months';

  @override
  String get sixMonths => '6 Months';

  @override
  String get custom => 'Custom';

  @override
  String get dateRange => 'Select Date Range';

  @override
  String get start => 'Start';

  @override
  String get end => 'End';

  @override
  String get notSelected => 'Not selected';

  @override
  String get applyDateRange => 'Apply Date Range';

  @override
  String transactionRecordsFound(Object count) {
    return 'Transaction records found: $count';
  }

  @override
  String get noTransactionRecords => 'No transaction records found.';

  @override
  String get view => 'View';

  @override
  String get transactionAmount => 'Transaction Amount';

  @override
  String get unitPrice => 'Unit Price';

  @override
  String get transactionDate => 'Transaction Date';

  @override
  String get transactionType => 'Transaction Type';

  @override
  String get note => 'Note';

  @override
  String get editTransaction => 'Edit Transaction';

  @override
  String get deleteTransaction => 'Delete Transaction';

  @override
  String get deleteTransactionQuestion =>
      'This transaction will be permanently deleted. Do you want to continue?';

  @override
  String get transactionDeleted => 'Transaction deleted.';

  @override
  String get changeHistory => 'Change History';

  @override
  String get lastEdit => 'Last edit';

  @override
  String get editedWithoutHistory =>
      'This transaction was edited. Previous change details were not saved.';

  @override
  String get previousTransactionVersion => 'Previous Transaction Version';

  @override
  String get newTransactionVersion => 'New Transaction Version';

  @override
  String get transactionDetail => 'Transaction Detail';

  @override
  String get myPortfolio => 'My Portfolio';

  @override
  String get assetSearchLabel => 'Search asset';

  @override
  String get assetSearchHint => 'E.g. ASELS, USD, Gold...';

  @override
  String get clearAsset => 'Clear asset';

  @override
  String get requiredField => 'This field is required.';

  @override
  String get enterValidNumber => 'Enter a valid number.';

  @override
  String get salesProceeds => 'Sales proceeds';

  @override
  String get transferToTryCash => 'Transfer to TRY Cash';

  @override
  String get outsidePortfolio => 'Outside Portfolio';

  @override
  String get currentTryCash => 'Current TRY cash';

  @override
  String get insufficient => 'Insufficient';

  @override
  String get afterTransaction => 'After';

  @override
  String get externalSourceNoCashImpact =>
      'External source selected; TRY cash will not be affected.';

  @override
  String get calculatingTryEquivalent =>
      'Calculating the TRY equivalent at the current rate…';

  @override
  String get approximateCashDeduction =>
      'Approximate amount to be deducted from TRY cash';

  @override
  String get addNoteHint => 'Add a note...';

  @override
  String get saving => 'Saving...';

  @override
  String get transactionSaved => 'Transaction saved';

  @override
  String get saveTransaction => 'Save Transaction';

  @override
  String get transactionCouldNotBeSaved => 'Transaction could not be saved';

  @override
  String get selectTransactionDate => 'Select Transaction Date';

  @override
  String get applyDate => 'Apply Date';

  @override
  String get priceAlerts => 'Price Alerts';

  @override
  String get deleteAlertQuestion => 'Delete alert?';

  @override
  String get deleteAlertDescription =>
      'The price alert for this asset will be removed.';

  @override
  String get checkPricesNow => 'Check prices now';

  @override
  String get noPriceAlerts => 'You don’t have any price alerts yet';

  @override
  String get noPriceAlertsDescription =>
      'Select an asset and create separate alerts for upper and lower price levels.';

  @override
  String get addFirstAlert => 'Add First Alert';

  @override
  String get myAlerts => 'My Alerts';

  @override
  String get alertCheckingInfo =>
      'Alerts are checked when the app opens and prices refresh. Continuous background monitoring will be enabled later with server notifications.';

  @override
  String get addAlert => 'Add Alert';

  @override
  String get priceTracking => 'Price Tracking';

  @override
  String get activeAlerts => 'active';

  @override
  String get totalAlerts => 'total alerts';

  @override
  String get aboveTarget => 'Rises above';

  @override
  String get belowTarget => 'Falls below';

  @override
  String get once => 'One-time';

  @override
  String get everyThresholdCrossing => 'At every new threshold crossing';

  @override
  String get deleteAlert => 'Delete alert';

  @override
  String get newPriceAlert => 'New Price Alert';

  @override
  String get selectAssetFromList => 'Select an asset from the list.';

  @override
  String get checkAssetAndTargetPrice =>
      'Check the asset and target price fields.';

  @override
  String get alertCouldNotBeSaved => 'Alert could not be saved';

  @override
  String get livePriceLoading => 'Loading live price...';

  @override
  String get manualTargetPrice =>
      'A live price could not be retrieved; you can enter the target manually.';

  @override
  String get currentPrice => 'Current price';

  @override
  String get targetPrice => 'Target price';

  @override
  String get enterValidTargetPrice => 'Enter a valid target price.';

  @override
  String get notificationFrequency => 'Notification frequency';

  @override
  String get notifyOnceAndDisable => 'Notify once and disable the alert';

  @override
  String get notifyEveryCrossing => 'Notify at every new threshold crossing';

  @override
  String get saveAlert => 'Save Alert';

  @override
  String get categories => 'categories';

  @override
  String get totalCategoryValue => 'Total category value';

  @override
  String get quantityDescending => 'Quantity ↓: Descending';

  @override
  String get quantityAscending => 'Quantity ↑: Ascending';

  @override
  String get costDescending => 'Cost ↓: Descending';

  @override
  String get costAscending => 'Cost ↑: Ascending';

  @override
  String get liveData => 'Live data';

  @override
  String get catalogReady => 'Catalog ready';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get marketsMoving => 'Markets are moving';

  @override
  String get marketInformationNotice =>
      'This screen is for information only. To find more investment instruments and add a transaction, use the search on the Transaction screen.';

  @override
  String get dataUpdating => 'Updating data';

  @override
  String get refreshMarket => 'Refresh market';

  @override
  String get favorites => 'Favorites';

  @override
  String get usa => 'US';

  @override
  String get metal => 'Metals';

  @override
  String get removeFromFavorites => 'Remove from favorites';

  @override
  String get addToFavorites => 'Add to favorites';

  @override
  String get portfolioAiScore => 'Portfolio AI Score';

  @override
  String get attentionRequired => 'Attention Required';

  @override
  String get good => 'Good';

  @override
  String get stable => 'Stable';

  @override
  String get aiStrongMessage => 'AI finds your portfolio strong today.';

  @override
  String get aiImprovementMessage =>
      'AI sees areas for improvement in your portfolio.';

  @override
  String get aiRiskMessage =>
      'AI sees risks in your portfolio that need attention.';

  @override
  String get reviewPortfolioTogether => 'Let’s review your portfolio together';

  @override
  String get distributionBalance => 'Distribution Balance';

  @override
  String get askAiToBalancePortfolio =>
      'Ask MyFin AI how to balance your portfolio';

  @override
  String get reduceConcentrationQuestion => 'How can I reduce concentration?';

  @override
  String get balancedDistributionQuestion =>
      'What would a more balanced distribution look like?';

  @override
  String get searchResults => 'Search Results';

  @override
  String get minimumTwoCharacters => 'Enter at least 2 characters to search.';

  @override
  String get noAssetsToDisplay =>
      'No assets are available to display in this section.';

  @override
  String get marketMood => 'Market Mood';

  @override
  String get marketRiskAppetite => 'Global and local market risk appetite';

  @override
  String get marketIndicatorsLoading => 'Loading market indicators...';

  @override
  String get marketBreadth => 'Market breadth';

  @override
  String get dataConfidence => 'Data confidence';

  @override
  String get coverage => 'Coverage';

  @override
  String indicatorCount(int count) {
    return '$count indicators';
  }

  @override
  String get featuredIndicators => 'Featured indicators';

  @override
  String get limitedDataNotice =>
      'Data coverage is limited; this result is preliminary.';

  @override
  String get marketMoodMethod =>
      'Calculated from BIST, global indices, crypto, gold and currency signals.';

  @override
  String get aiDecision => 'AI Decision';

  @override
  String get strengths => 'Strengths';

  @override
  String get riskLevel => 'Risk Level';

  @override
  String get investmentStyle => 'Investment Style';

  @override
  String get aiTimeline => 'AI Timeline';

  @override
  String get noTimelineData => 'No timeline data available yet.';

  @override
  String get aiRecommendations => 'AI Recommendations';

  @override
  String get noRecommendations => 'No recommendations.';

  @override
  String get priceUnavailable => 'Price unavailable';

  @override
  String get dataUnavailable => 'Data unavailable';

  @override
  String get marketDataLoadError => 'Market data could not be loaded.';

  @override
  String anomalousDataExcluded(String indicators) {
    return 'Abnormal daily data was detected for $indicators and excluded from the score.';
  }

  @override
  String get strongRiskAppetite => 'Strong Risk Appetite';

  @override
  String get riskAppetite => 'Risk Appetite';

  @override
  String get neutral => 'Neutral';

  @override
  String get cautious => 'Cautious';

  @override
  String get riskOff => 'Risk-Off';

  @override
  String get insufficientData => 'Insufficient Data';

  @override
  String get myProfile => 'My Profile';

  @override
  String get emailNotFound => 'Email not found';

  @override
  String get standardMembership => 'Standard membership';

  @override
  String get personalInformation => 'Personal information';

  @override
  String get profileUpdated => 'Your profile information has been updated.';

  @override
  String get profileUpdateFailed =>
      'Your profile could not be updated. Please try again.';

  @override
  String get fullNameTooShort => 'Full name must be at least 2 characters.';

  @override
  String get fullNameTooLong => 'Full name can be at most 60 characters.';

  @override
  String get emailIdentityDescription =>
      'Your email address is used as your account identity.';

  @override
  String get newPortfolioProfile => 'New portfolio profile';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get profileName => 'Profile name';

  @override
  String get profileNameExample => 'e.g. My Partner\'s Account';

  @override
  String get icon => 'Icon';

  @override
  String get color => 'Color';

  @override
  String get lockThisProfile => 'Lock this profile';

  @override
  String get optionalSixDigitPin => 'Optional 6-digit PIN';

  @override
  String get sixDigitPin => '6-digit PIN';

  @override
  String get repeatPin => 'Enter PIN again';

  @override
  String get allowBiometricUnlock => 'Allow biometric unlock';

  @override
  String get pinMustBeSixDigits => 'PIN must contain 6 digits.';

  @override
  String get pinsDoNotMatch => 'PINs do not match.';

  @override
  String get createProfile => 'Create Profile';

  @override
  String get save => 'Save';

  @override
  String get portfolioProfilesDescription =>
      'Each profile\'s portfolio, cash, transactions and analyses are completely separate.';

  @override
  String get defaultProfile => 'Default profile';

  @override
  String get activeProfileStatus => 'Active profile';

  @override
  String get independentPortfolio => 'Independent portfolio';

  @override
  String get profileLock => 'Profile Lock';

  @override
  String get createNewProfile => 'Create New Profile';

  @override
  String get performanceReport => 'Performance Report';

  @override
  String get today => 'Today';

  @override
  String get threeDays => '3 Days';

  @override
  String get sevenDayRange => '7 Days';

  @override
  String get oneMonthRange => '1 Month';

  @override
  String get performanceDateRange => 'Performance date range';

  @override
  String reportCreateFailed(String error) {
    return 'Report could not be created: $error';
  }

  @override
  String rangePerformance(String range) {
    return '$range performance';
  }

  @override
  String get actualDailyPortfolioCloses => 'Actual daily portfolio closes.';

  @override
  String get totalProfitLoss => 'Total Profit / Loss';

  @override
  String get returnRate => 'Return Rate';

  @override
  String get netCapitalMovement => 'Net Capital Movement';

  @override
  String get trackedAssets => 'Tracked Assets';

  @override
  String get smartFinanceChat => 'Smart finance chat';

  @override
  String get smartFinanceChatDescription =>
      'Review your portfolio, understand risks, simplify market developments and make more informed decisions.';

  @override
  String get scanPortfolioNews => 'Scan portfolio news';

  @override
  String get tapToAsk => 'Tap to ask';

  @override
  String get distributionChart => 'Distribution chart';

  @override
  String get profitLossChart => 'Profit/loss chart';

  @override
  String get askMyFinAiHint => 'Ask MyFin AI...';

  @override
  String get profitLossDetail => 'Profit / Loss Detail';

  @override
  String get portfolioDataUnavailable => 'Portfolio data could not be loaded.';

  @override
  String get noAssetsForPerformance =>
      'There are no assets whose performance can be displayed.';

  @override
  String get winners => 'Winners';

  @override
  String get losers => 'Losers';

  @override
  String get assetPerformance => 'Asset Performance';

  @override
  String get price => 'Price';

  @override
  String get sortHighestToLowest => 'Highest to lowest';

  @override
  String get sortLowestToHighest => 'Lowest to highest';

  @override
  String get noAssetsForFilter => 'No assets match this filter.';

  @override
  String currentPortfolioValue(String value) {
    return 'Current portfolio value $value';
  }

  @override
  String get edited => 'Edited';

  @override
  String profileSaveFailed(String error) {
    return 'Profile could not be saved: $error';
  }

  @override
  String deleteProfileQuestion(String name) {
    return 'Delete $name?';
  }

  @override
  String get deleteProfileWarning =>
      'The portfolio, transactions, cash and history data belonging to this profile will be deleted. This cannot be undone.';

  @override
  String get deleteProfile => 'Delete Profile';

  @override
  String profileLockTitle(String name) {
    return '$name profile lock';
  }

  @override
  String get profileLockDescription =>
      'You can change the PIN or remove the lock for this profile.';

  @override
  String get forgotPin => 'Forgot PIN';

  @override
  String get removeLock => 'Remove Lock';

  @override
  String get changePin => 'Change PIN';

  @override
  String get profileLockRemoved => 'Profile lock removed.';

  @override
  String get setNewPin => 'Set a new PIN';

  @override
  String get addProfileLock => 'Add profile lock';

  @override
  String setPinForProfile(String name) {
    return 'Set a 6-digit PIN for $name.';
  }

  @override
  String get saveLock => 'Save Lock';

  @override
  String get profileLockEnabled => 'Profile lock enabled.';

  @override
  String profileLocked(String name) {
    return '$name is locked';
  }

  @override
  String get invalidPin => 'Incorrect PIN.';

  @override
  String get profilePin => 'Profile PIN';

  @override
  String get unlockProfile => 'Open Profile';

  @override
  String get resetPin => 'Reset PIN';

  @override
  String quantityWithUnit(String quantity) {
    return '$quantity units';
  }

  @override
  String get couldNotCalculate => 'Could not calculate';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get contactSettingsSubtitle =>
      'Send us a question, suggestion, or issue';

  @override
  String get contactTitle => 'How can we help?';

  @override
  String get contactDescription =>
      'Send your message securely to our team. We will reply to the email address you provide below.';

  @override
  String get contactReplyEmail => 'Reply email';

  @override
  String get contactSubject => 'Subject';

  @override
  String get contactCategoryFeedback => 'General feedback';

  @override
  String get contactCategoryTechnical => 'Technical issue';

  @override
  String get contactCategoryAccount => 'Account and security';

  @override
  String get contactCategorySuggestion => 'Suggestion or feature request';

  @override
  String get contactMessage => 'Your message';

  @override
  String get contactNameRequired => 'Please enter your full name.';

  @override
  String get contactMessageRequired =>
      'The message must be at least 10 characters.';

  @override
  String get contactPrivacyNote =>
      'Your contact details are used only to respond to this request. The recipient address is hidden for security.';

  @override
  String get contactSend => 'Send Message';

  @override
  String get contactSending => 'Sending...';

  @override
  String get contactSent =>
      'We received your message. We will get back to you shortly.';

  @override
  String get contactSendFailed =>
      'The message could not be sent. Check your connection and try again.';

  @override
  String get contactServiceUnavailable =>
      'The contact service has not been activated yet. Please try again later.';

  @override
  String get contactRateLimited =>
      'Please wait one minute before sending another message.';

  @override
  String get exploreDemo => 'Explore with a sample portfolio';

  @override
  String get demoStartFailed =>
      'The demo could not be started. Please try again.';

  @override
  String get demoSaveTitle => 'You are ready to build your own portfolio';

  @override
  String get demoSaveDescription =>
      'Create a free account to save your transactions securely and sync them across devices.';

  @override
  String get demoCreateAccount => 'Create Free Account';

  @override
  String get demoPortfolioBanner => 'You are viewing the demo portfolio';

  @override
  String get deleteAccountQuestion => 'Permanently delete your account?';

  @override
  String get deleteAccountWarning =>
      'Your portfolios, transactions, cash movements, profiles, and account will be permanently deleted. This cannot be undone. Type SİL to continue.';

  @override
  String get deleteAccountConfirmation => 'Type SİL to confirm';

  @override
  String get deleteAccountSubtitle =>
      'Permanently delete your account and all data';

  @override
  String get deletingAccount => 'Deleting account and data...';

  @override
  String get deleteAccountFailed =>
      'The account could not be deleted. Please try again later.';

  @override
  String get premiumTitle => 'MyFin Premium';

  @override
  String get premiumSubtitle =>
      'Track without limits and unlock advanced insights and more AI usage.';

  @override
  String get premiumMonthly => 'Monthly';

  @override
  String get premiumYearly => 'Yearly';

  @override
  String get premiumMonthlyPrice => '\$4.99 / month';

  @override
  String get premiumYearlyPrice => '\$39.99 / year';

  @override
  String get premiumYearlySaving => 'Better value with the yearly plan';

  @override
  String get premiumSubscribe => 'Upgrade to Premium';

  @override
  String get premiumRestore => 'Restore Purchases';

  @override
  String get premiumComingSoon => 'Store subscriptions are being connected.';

  @override
  String get premiumProcessing => 'Processing...';

  @override
  String get premiumSignInRequired =>
      'Sign in to your free account or create one to purchase Premium.';

  @override
  String get premiumPurchaseSuccess => 'Your Premium membership is now active.';

  @override
  String get premiumActive => 'Premium active';

  @override
  String get premiumActiveSubtitle =>
      'All Premium features are active on your account.';

  @override
  String get premiumPurchaseCancelled => 'The purchase was cancelled.';

  @override
  String get premiumPurchaseFailed =>
      'The purchase could not be completed. Please try again.';

  @override
  String get premiumRestoreSuccess =>
      'Your Premium purchase has been restored.';

  @override
  String get premiumRestoreEmpty =>
      'No active purchase was found for this Apple account.';

  @override
  String get premiumFeatureAssets => 'Unlimited active assets';

  @override
  String get premiumFeatureProfiles => '5 separate portfolio profiles';

  @override
  String get premiumFeatureAi => '60 AI credits every month';

  @override
  String get premiumFeatureReports => 'PDF and Excel reports';

  @override
  String get premiumFeatureAlerts => '20 price alerts';

  @override
  String get premiumRequiredTitle => 'This feature is included in Premium';

  @override
  String get premiumAssetLimit =>
      'The free plan supports up to 10 active assets.';

  @override
  String get premiumProfileLimit =>
      'The free plan supports one portfolio profile.';

  @override
  String get premiumAlertLimit =>
      'The free plan supports up to 3 price alerts.';

  @override
  String get premiumReportRequired =>
      'Upgrade to Premium to export PDF or Excel reports.';

  @override
  String aiCreditsRemaining(int count) {
    return '$count AI credits remaining this month';
  }
}
