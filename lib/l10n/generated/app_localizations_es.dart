// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'MyFin';

  @override
  String get home => 'Inicio';

  @override
  String get portfolio => 'Portafolio';

  @override
  String get transaction => 'Transacción';

  @override
  String get settings => 'Ajustes';

  @override
  String get closeTransactionMenu => 'Cerrar menú de transacciones';

  @override
  String get account => 'Cuenta';

  @override
  String get preferences => 'Preferencias';

  @override
  String get securityAndPrivacy => 'Seguridad y privacidad';

  @override
  String get myFinUser => 'Usuario MyFin';

  @override
  String get emailNotConnected => 'Correo no conectado';

  @override
  String get viewAndEditProfile => 'Ver y editar perfil';

  @override
  String get portfolioProfiles => 'Perfiles de portafolio';

  @override
  String activeProfile(String name) {
    return 'Activo: $name';
  }

  @override
  String get activeProfileLabel => 'Perfil activo:';

  @override
  String get personal => 'Personal';

  @override
  String get primaryCurrency => 'Moneda principal';

  @override
  String get primaryCurrencyDescription =>
      'Se utiliza en los nuevos resúmenes e informes.';

  @override
  String get loading => 'Cargando...';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get checkingPermission => 'Comprobando permisos...';

  @override
  String get allowPriceAlertNotifications =>
      'Permitir notificaciones de alertas de precios';

  @override
  String get notificationPermissionGranted =>
      'Las notificaciones están activadas. Las alertas de precios pueden enviar notificaciones.';

  @override
  String get notificationPermissionDenied =>
      'Las notificaciones no están permitidas. Puede activarlas en los ajustes del dispositivo.';

  @override
  String get appearance => 'Apariencia';

  @override
  String get premiumLightTheme => 'Tema claro Premium';

  @override
  String get language => 'Idioma';

  @override
  String get languageDescription => 'Elija el idioma de la aplicación';

  @override
  String get systemLanguage => 'Idioma del sistema';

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
  String get changePassword => 'Restablecer contraseña';

  @override
  String get sendSecureLink => 'Enviar un enlace seguro a su correo';

  @override
  String get passwordReset => 'Restablecimiento de contraseña';

  @override
  String sendPasswordResetQuestion(String email) {
    return '¿Enviar un enlace de restablecimiento de contraseña a $email?';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get send => 'Enviar';

  @override
  String get passwordResetSent =>
      'Se ha enviado el correo de restablecimiento de contraseña.';

  @override
  String emailCouldNotBeSent(String error) {
    return 'No se pudo enviar el correo: $error';
  }

  @override
  String get privacySummary => 'Resumen de privacidad';

  @override
  String get privacySummarySubtitle => 'Vea cómo se utilizan sus datos';

  @override
  String get privacySummaryBody =>
      'Los datos de su portafolio y de sus transacciones se almacenan con su cuenta. Las alertas de precios se guardan en este dispositivo. MyFin Intelligence utiliza sus datos únicamente para generar los análisis que usted solicite.';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get termsOfService => 'Condiciones del servicio';

  @override
  String get ok => 'Aceptar';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountSoon =>
      'La eliminación segura de datos estará disponible próximamente';

  @override
  String get intelligenceSubtitle => 'Centro de chat y análisis de IA';

  @override
  String get aboutApp => 'Acerca de la aplicación';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get signOutQuestion => '¿Cerrar sesión?';

  @override
  String get signOutDescription => 'Se cerrará su sesión en este dispositivo.';

  @override
  String get tryCurrency => 'Lira turca';

  @override
  String get usdCurrency => 'Dólar estadounidense';

  @override
  String get eurCurrency => 'Euro';

  @override
  String get loginSubtitle => 'Inicie sesión en su cuenta';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get forgotPassword => '¿Olvidó su contraseña?';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get registerPrompt => '¿No tiene una cuenta? Regístrese';

  @override
  String get fillEmailAndPassword =>
      'Por favor, introduzca su correo electrónico y contraseña.';

  @override
  String get emailNotVerified =>
      'Su correo electrónico no está verificado. Le hemos enviado un nuevo enlace de verificación; compruebe su bandeja de entrada y su carpeta de correo no deseado.';

  @override
  String get verificationMayBeDelayed =>
      'El enlace puede tardar unos minutos en llegar. Podrá iniciar sesión después de la verificación.';

  @override
  String get unexpectedLoginError =>
      'Ocurrió un error inesperado al iniciar sesión.';

  @override
  String get invalidEmail => 'La dirección de correo electrónico no es válida.';

  @override
  String get userDisabled => 'Esta cuenta de usuario ha sido deshabilitada.';

  @override
  String get wrongCredentials =>
      'Correo electrónico o contraseña incorrectos. Utilice el enlace de abajo si olvidó su contraseña.';

  @override
  String get tooManyAttempts =>
      'Demasiados intentos. Por favor, espere e inténtelo de nuevo.';

  @override
  String get networkError => 'No se pudo conectar a Internet.';

  @override
  String loginFailed(Object error) {
    return 'Error al iniciar sesión: $error';
  }

  @override
  String get joinMyFin => 'Únase a MyFin';

  @override
  String get registerSubtitle =>
      'Comience a gestionar su futuro financiero en un solo lugar';

  @override
  String get fullName => 'Nombre completo';

  @override
  String get repeatPassword => 'Repetir contraseña';

  @override
  String get fillAllFields => 'Por favor, complete todos los campos.';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden.';

  @override
  String get passwordMinLength =>
      'La contraseña debe tener al menos 6 caracteres.';

  @override
  String accountCreated(Object email) {
    return 'Su cuenta ha sido creada. Verifíquela utilizando el enlace enviado a $email. Compruebe su carpeta de correo no deseado si no encuentra el correo.';
  }

  @override
  String get unexpectedRegisterError =>
      'Ocurrió un error inesperado al crear la cuenta.';

  @override
  String get emailAlreadyInUse =>
      'Esta dirección de correo electrónico ya está registrada.';

  @override
  String get weakPassword => 'La contraseña es demasiado débil.';

  @override
  String registerFailed(Object error) {
    return 'Error en el registro: $error';
  }

  @override
  String get register => 'Registrarse';

  @override
  String get backToLogin => 'Volver a iniciar sesión';

  @override
  String get resetYourPassword => 'Restablezca su contraseña';

  @override
  String get resetPasswordSubtitle =>
      'Le enviaremos un enlace para ayudarle a acceder a su cuenta';

  @override
  String get enterValidEmail =>
      'Introduzca una dirección de correo electrónico válida.';

  @override
  String get resetLinkSent =>
      'Enlace de restablecimiento de contraseña enviado. Compruebe su bandeja de entrada y su carpeta de correo no deseado.';

  @override
  String get tooManyRequests =>
      'Demasiadas solicitudes. Por favor, espere e inténtelo de nuevo.';

  @override
  String get resetLinkFailed =>
      'No se pudo enviar el enlace. Compruebe su dirección de correo electrónico.';

  @override
  String get sendResetLink => 'Enviar enlace de restablecimiento';

  @override
  String get smartInvestmentTracking =>
      'Seguimiento inteligente de inversiones';

  @override
  String get portfolioSummary => 'Resumen del portafolio';

  @override
  String get totalPortfolio => 'Portafolio total';

  @override
  String costWithValue(Object value) {
    return 'Costo: $value';
  }

  @override
  String get financialAssets => 'Activos financieros';

  @override
  String get cashManagement => 'Gestión de efectivo';

  @override
  String get investments => 'Inversiones';

  @override
  String get tryCash => 'Efectivo TRY';

  @override
  String get totalAssets => 'Activos totales';

  @override
  String get currentValue => 'Valor actual';

  @override
  String get investmentAndCash => 'Inversiones + Efectivo';

  @override
  String get askMyFinAi => 'Preguntar a MyFin AI';

  @override
  String get talkAboutPortfolioOrMarket =>
      'Hable sobre su portafolio o el mercado';

  @override
  String get aiPoweredPortfolioCenter =>
      'Centro de portafolio impulsado por IA';

  @override
  String get quickPerformance => 'Rendimiento rápido';

  @override
  String get detail => 'Detalles';

  @override
  String get lastSevenDaysPerformance => 'Rendimiento de los últimos 7 días';

  @override
  String get trend => 'Tendencia';

  @override
  String get portfolioDistribution => 'Distribución del portafolio';

  @override
  String get portfolioPulse => 'Pulso del portafolio';

  @override
  String get smartInsights => 'Perspicacia inteligente';

  @override
  String get watchlist => 'Lista de seguimiento';

  @override
  String get watch => 'Seguir';

  @override
  String get transactions => 'Transacciones';

  @override
  String get all => 'Todo';

  @override
  String get newItem => 'Nuevo';

  @override
  String get market => 'Mercado';

  @override
  String get history => 'Historial';

  @override
  String get best => 'Mejor';

  @override
  String get weakest => 'Más débil';

  @override
  String get noData => 'Sin datos';

  @override
  String get momentum => 'Impulso';

  @override
  String get risk => 'Riesgo';

  @override
  String get dailyTrend => 'Tendencia diaria';

  @override
  String get positive => 'Positivo';

  @override
  String get low => 'Bajo';

  @override
  String get waiting => 'Esperando';

  @override
  String get distributionNoData => 'Sin datos de distribución';

  @override
  String get distributionNoDataDescription =>
      'Añada activos a su portafolio para ver la distribución.';

  @override
  String get portfolioPulseWaiting => 'El pulso del portafolio está en espera';

  @override
  String get portfolioPulseWaitingDescription =>
      'Añada activos para generar un análisis de equilibrio del portafolio.';

  @override
  String get smartInsightsWaiting =>
      'Las perspicacias inteligentes están en espera';

  @override
  String get smartInsightsWaitingDescription =>
      'Las perspicacias aparecerán una vez que haya datos disponibles del portafolio.';

  @override
  String get portfolioBalanceStrong => 'El equilibrio del portafolio es sólido';

  @override
  String get portfolioBalanceWatch =>
      'El equilibrio del portafolio requiere atención';

  @override
  String get highRiskConcentration => 'Alto riesgo de concentración';

  @override
  String get other => 'Otro';

  @override
  String get aiPositiveOutlook => 'Perspectiva positiva de IA';

  @override
  String get aiAttentionAlert => 'Alerta de atención de IA';

  @override
  String get aiBalancedOutlook => 'Perspectiva equilibrada de IA';

  @override
  String get newTransaction => 'Nueva transacción';

  @override
  String get transactionHistory => 'Historial de transacciones';

  @override
  String get priceAlert => 'Alerta de precio';

  @override
  String get liveMarket => 'Mercado en vivo';

  @override
  String get profitLoss => 'Ganancia / Pérdida';

  @override
  String get cost => 'Costo';

  @override
  String get diversity => 'Diversificación';

  @override
  String get sector => 'Sector';

  @override
  String get currency => 'Moneda';

  @override
  String get gold => 'Oro';

  @override
  String get stock => 'Acción';

  @override
  String get foreignCurrency => 'Divisas';

  @override
  String get crypto => 'Cripto';

  @override
  String get current => 'Actual';

  @override
  String get reportCreate => 'Crear informe';

  @override
  String get searchAsset => 'Buscar activos...';

  @override
  String get myFinUserFallback => 'Usuario MyFin';

  @override
  String get notSignedIn => 'Sesión no iniciada';

  @override
  String get guestUser => 'Usuario invitado';

  @override
  String get myAccountSettings => 'Ajustes de la cuenta';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get portfolioEmpty => 'Su portafolio está vacío.';

  @override
  String get refresh => 'Actualizar';

  @override
  String get performanceHistoryBuilding =>
      'Construyendo su historial de rendimiento real.';

  @override
  String get distributionWaiting => 'Esperando datos de distribución.';

  @override
  String assetCountDistributionTracked(Object count) {
    return '$count activos • Distribución monitoreada';
  }

  @override
  String get fund => 'Fondo';

  @override
  String get index => 'Índice';

  @override
  String get commodity => 'Materia prima';

  @override
  String get trendChartWaiting => 'El gráfico de tendencia está en espera';

  @override
  String get trendChartWaitingDescription =>
      'Se creará un historial de rendimiento de 7 días después de añadir activos.';

  @override
  String get historyBuilding => 'Construyendo historial';

  @override
  String get directionPositive => 'Dirección positiva';

  @override
  String get directionWeakening => 'Dirección debilitándose';

  @override
  String get actualSevenDayCloses =>
      'Cierres reales del portafolio durante los últimos 7 días.';

  @override
  String get firstDailyCloseSaved => 'Se ha guardado el primer cierre diario.';

  @override
  String dominantControlledStrong(Object category) {
    return 'La exposición a $category está bajo control. La perspectiva general de la IA es sólida.';
  }

  @override
  String dominantPercentWatch(Object category, Object percent) {
    return 'La exposición a $category es del $percent%. Monitoree la distribución regularmente.';
  }

  @override
  String get portfolioWatchBalanced =>
      'El portafolio se encuentra en un nivel manejable. Manténgalo equilibrado con nuevas compras.';

  @override
  String dominantCategoryHigh(Object category) {
    return '$category domina el portafolio. Considere la diversificación en las nuevas compras.';
  }

  @override
  String get portfolioRiskSignalHigh =>
      'Las señales de riesgo del portafolio son altas. Revise la distribución y el tamaño de las posiciones.';

  @override
  String aiEvidence(
    Object category,
    Object count,
    Object percent,
    Object score,
  ) {
    return '$category $percent% • $count activos • Puntaje de IA $score';
  }

  @override
  String actionReduceConcentration(Object category, Object percent) {
    return 'La exposición a $category es del $percent%. Considere mejorar el equilibrio con nuevas incorporaciones.';
  }

  @override
  String get actionKeepDiversification =>
      'La distribución parece equilibrada. Continúe monitoreando mientras mantiene la diversificación.';

  @override
  String get actionReviewProfitTargets =>
      'La zona de ganancias es sólida. Revise los activos con mayor rendimiento y los niveles de ganancia objetivo.';

  @override
  String get actionReviewLossRisk =>
      'Se ha formado una presión de pérdidas. Revise el costo promedio, los niveles de stop y el tamaño de las posiciones.';

  @override
  String get actionWaitForDirection =>
      'El rendimiento es neutral. Observe la dirección del mercado durante unos días más antes de actuar.';

  @override
  String get actionAddAlternatives =>
      'Hay pocos activos en el portafolio. Añadir alternativas a la lista de seguimiento puede reducir el riesgo.';

  @override
  String actionCompareWeekly(Object count) {
    return 'Se realiza el seguimiento de $count activos. Compare los cambios utilizando el gráfico de rendimiento semanal.';
  }

  @override
  String get strong => 'Sólido';

  @override
  String get attention => 'Atención';

  @override
  String get balanced => 'Equilibrado';

  @override
  String get aiHealthyMessage =>
      'El portafolio muestra señales saludables tanto en rendimiento como en distribución.';

  @override
  String aiConcentrationMessage(Object category) {
    return 'La concentración de $category y el rendimiento deben ser monitoreados en conjunto.';
  }

  @override
  String get aiBalancedMessage =>
      'No hay una alarma clara en el portafolio; el monitoreo y el control de la distribución parecen suficientes.';

  @override
  String get addFirstAssetForAnalysis =>
      'Añada su primer activo y MyFin comenzará a analizar su portafolio.';

  @override
  String get portfolioConcentrationHighSummary =>
      'La concentración del portafolio es alta. Hay margen para mejorar la diversificación.';

  @override
  String get portfolioHealthySummary =>
      'El equilibrio del portafolio se ve saludable. La distribución del riesgo está bajo control.';

  @override
  String get portfolioMediumSummary =>
      'El equilibrio del portafolio es moderado. Es útil monitorear las concentraciones principales.';

  @override
  String get todayFocusReduceConcentration =>
      'Enfoque de hoy: Reducir la concentración';

  @override
  String get todayFocusKeepBalance => 'Enfoque de hoy: Mantener el equilibrio';

  @override
  String get largestShare => 'Mayor participación';

  @override
  String get whatsOnYourMind => '¿Qué tiene en mente?';

  @override
  String get riskAnalysis => 'Análisis de riesgo';

  @override
  String get reviewDistribution => 'Revisar distribución';

  @override
  String get marketAgenda => 'Agenda del mercado';

  @override
  String get balancePlan => 'Plan de equilibrio';

  @override
  String get riskAnalysisQuestion =>
      '¿Puede explicarme los riesgos más importantes de mi portafolio y 3 pasos que puedo seguir para reducirlos?';

  @override
  String get distributionQuestion =>
      'Revise la distribución de mi portafolio y explique las áreas concentradas y las alternativas para equilibrarlo.';

  @override
  String get marketAgendaQuestion =>
      '¿Puede resumirme la agenda del mercado de hoy y los acontecimientos que podrían afectar a mi portafolio?';

  @override
  String get balancePlanQuestion =>
      'Cree un plan corto y priorizado para mejorar la distribución desequilibrada de mi portafolio.';

  @override
  String get addFavoriteFromLiveMarket =>
      'Añada activos favoritos desde la pantalla de Mercado en vivo.';

  @override
  String get recentTransactionsError =>
      'Hubo un problema al cargar las transacciones recientes.';

  @override
  String get noTransactionsYet => 'Aún no hay transacciones';

  @override
  String get noTransactionsDescription =>
      'Las transacciones de compra y venta aparecerán aquí.';

  @override
  String unitsWithDate(Object date, Object quantity) {
    return '$quantity unidades • $date';
  }

  @override
  String get buy => 'Comprar';

  @override
  String get sell => 'Vender';

  @override
  String confidencePercent(Object percent) {
    return '$percent% de confianza';
  }

  @override
  String get myAssets => 'Mis activos';

  @override
  String get asset => 'Activo';

  @override
  String get assets => 'Activos';

  @override
  String get portfolioAssets => 'Activos del portafolio';

  @override
  String get pdfReport => 'Informe PDF';

  @override
  String get excelReport => 'Informe Excel';

  @override
  String get reportDataWaiting =>
      'Esperando los datos del portafolio para el informe.';

  @override
  String get reportCouldNotBeCreated => 'No se pudo crear el informe.';

  @override
  String get portfolioLoadError =>
      'Hubo un problema al cargar los datos del portafolio.';

  @override
  String get clear => 'Limpiar';

  @override
  String get clearSearch => 'Limpiar búsqueda';

  @override
  String get sort => 'Ordenar';

  @override
  String get selectSort => 'Seleccionar ordenamiento';

  @override
  String get assetsTitle => 'Activos';

  @override
  String get allAssets => 'Todos los activos';

  @override
  String get noMatchingAssets => 'Ningún activo coincide con su búsqueda.';

  @override
  String get noPortfolioAssets => 'Aún no hay activos en el portafolio.';

  @override
  String get noAssetsInCategory => 'No hay activos en esta categoría.';

  @override
  String get quantity => 'Cantidad';

  @override
  String get livePrice => 'Precio en vivo';

  @override
  String get assetDetails => 'Detalles del activo';

  @override
  String get category => 'Categoría';

  @override
  String get purchaseDate => 'Fecha de compra';

  @override
  String get unitCost => 'Costo unitario';

  @override
  String get totalCost => 'Costo total';

  @override
  String get paymentSource => 'Fuente de pago';

  @override
  String get tryCashSource => 'Efectivo TRY';

  @override
  String get externalSource => 'Fuente externa';

  @override
  String get unspecified => 'No especificado';

  @override
  String get viewTransactionHistory => 'Ver historial de transacciones';

  @override
  String get dateUnavailable => 'Fecha no disponible';

  @override
  String get marketOpen => 'Mercado abierto';

  @override
  String get marketClosed => 'Mercado cerrado';

  @override
  String get preMarket => 'Premercado';

  @override
  String get afterHours => 'Fuera de horario';

  @override
  String get alwaysOpen => 'Abierto 24/7';

  @override
  String get marketStatusUnknown => 'Estado del mercado desconocido';

  @override
  String get retry => 'Intentar de nuevo';

  @override
  String get lastUpdate => 'Última actualización';

  @override
  String get cashTitle => 'Efectivo TRY';

  @override
  String get availableCash => 'Efectivo TRY disponible';

  @override
  String get cashDescription =>
      'Independiente del rendimiento de la inversión; incluido en el total de activos financieros.';

  @override
  String get addMoney => 'Añadir dinero';

  @override
  String get withdrawMoney => 'Retirar dinero';

  @override
  String get cashMovements => 'Movimientos de efectivo';

  @override
  String get deposit => 'Depósito';

  @override
  String get withdrawal => 'Retiro';

  @override
  String get assetPurchase => 'Compra de activos';

  @override
  String get assetSale => 'Venta de activos';

  @override
  String get balanceAdjustment => 'Ajuste de saldo';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Eliminar';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get enterValidAmount => 'Introduzca un monto válido.';

  @override
  String get movementActions => 'Acciones de movimiento';

  @override
  String get deleteCashMovement => 'Eliminar movimiento de efectivo';

  @override
  String get deleteCashMovementQuestion =>
      '¿Eliminar este movimiento de efectivo? El saldo se recalculará.';

  @override
  String get cashMovementEdited => 'Editado';

  @override
  String get editCashMovement => 'Editar movimiento de efectivo';

  @override
  String get addTryCash => 'Añadir efectivo TRY';

  @override
  String get withdrawTryCash => 'Retirar efectivo TRY';

  @override
  String get amount => 'Monto';

  @override
  String get optionalNote => 'Nota (opcional)';

  @override
  String get addToBalance => 'Añadir al saldo';

  @override
  String get withdrawFromBalance => 'Retirar del saldo';

  @override
  String get noCashMovements =>
      'Aún no hay movimientos de efectivo. Puede crear su primer saldo TRY mediante “Añadir dinero”.';

  @override
  String get mixed => 'Mixto';

  @override
  String get liveMarketDataLoading => 'Cargando datos del mercado en vivo...';

  @override
  String get livePriceUnavailable =>
      'El precio en vivo para este activo aún no está disponible.';

  @override
  String get currencyMismatch =>
      'El costo y el precio en vivo utilizan diferentes monedas.';

  @override
  String get priceLoading => 'Cargando precio...';

  @override
  String get noLivePrice => 'Sin precio en vivo';

  @override
  String get sevenDays => '7 días';

  @override
  String get oneMonth => '1 mes';

  @override
  String get threeMonths => '3 meses';

  @override
  String get sixMonths => '6 meses';

  @override
  String get custom => 'Personalizado';

  @override
  String get dateRange => 'Seleccionar rango de fechas';

  @override
  String get start => 'Inicio';

  @override
  String get end => 'Fin';

  @override
  String get notSelected => 'No seleccionado';

  @override
  String get applyDateRange => 'Aplicar rango de fechas';

  @override
  String transactionRecordsFound(Object count) {
    return 'Registros de transacciones encontrados: $count';
  }

  @override
  String get noTransactionRecords =>
      'No se encontraron registros de transacciones.';

  @override
  String get view => 'Ver';

  @override
  String get transactionAmount => 'Monto de la transacción';

  @override
  String get unitPrice => 'Precio unitario';

  @override
  String get transactionDate => 'Fecha de la transacción';

  @override
  String get transactionType => 'Tipo de transacción';

  @override
  String get note => 'Nota';

  @override
  String get editTransaction => 'Editar transacción';

  @override
  String get deleteTransaction => 'Eliminar transacción';

  @override
  String get deleteTransactionQuestion =>
      'Esta transacción se eliminará permanentemente. ¿Desea continuar?';

  @override
  String get transactionDeleted => 'Transacción eliminada.';

  @override
  String get changeHistory => 'Historial de cambios';

  @override
  String get lastEdit => 'Última edición';

  @override
  String get editedWithoutHistory =>
      'Esta transacción fue editada. Los detalles de los cambios anteriores no se guardaron.';

  @override
  String get previousTransactionVersion => 'Versión anterior de la transacción';

  @override
  String get newTransactionVersion => 'Nueva versión de la transacción';

  @override
  String get transactionDetail => 'Detalle de la transacción';

  @override
  String get myPortfolio => 'Mi portafolio';

  @override
  String get assetSearchLabel => 'Buscar activo';

  @override
  String get assetSearchHint => 'Ej. ASELS, USD, Oro...';

  @override
  String get clearAsset => 'Limpiar activo';

  @override
  String get requiredField => 'Este campo es obligatorio.';

  @override
  String get enterValidNumber => 'Introduzca un número válido.';

  @override
  String get salesProceeds => 'Ingresos por ventas';

  @override
  String get transferToTryCash => 'Transferir a efectivo TRY';

  @override
  String get outsidePortfolio => 'Fuera del portafolio';

  @override
  String get currentTryCash => 'Efectivo TRY actual';

  @override
  String get insufficient => 'Insuficiente';

  @override
  String get afterTransaction => 'Después';

  @override
  String get externalSourceNoCashImpact =>
      'Fuente externa seleccionada; el efectivo TRY no se verá afectado.';

  @override
  String get calculatingTryEquivalent =>
      'Calculando el equivalente en TRY a la tasa de cambio actual…';

  @override
  String get approximateCashDeduction =>
      'Monto aproximado a deducir del efectivo TRY';

  @override
  String get addNoteHint => 'Añadir una nota...';

  @override
  String get saving => 'Guardando...';

  @override
  String get transactionSaved => 'Transacción guardada';

  @override
  String get saveTransaction => 'Guardar transacción';

  @override
  String get transactionCouldNotBeSaved => 'No se pudo guardar la transacción';

  @override
  String get selectTransactionDate => 'Seleccionar fecha de la transacción';

  @override
  String get applyDate => 'Aplicar fecha';

  @override
  String get priceAlerts => 'Alertas de precio';

  @override
  String get deleteAlertQuestion => '¿Eliminar alerta?';

  @override
  String get deleteAlertDescription =>
      'Se eliminará la alerta de precio para este activo.';

  @override
  String get checkPricesNow => 'Comprobar precios ahora';

  @override
  String get noPriceAlerts => 'Aún no tiene ninguna alerta de precio';

  @override
  String get noPriceAlertsDescription =>
      'Seleccione un activo y cree alertas independientes para los niveles de precio superior e inferior.';

  @override
  String get addFirstAlert => 'Añadir primera alerta';

  @override
  String get myAlerts => 'Mis alertas';

  @override
  String get alertCheckingInfo =>
      'Las alertas se comprueban cuando se abre la aplicación y se actualizan los precios. El monitoreo continuo en segundo plano se habilitará más adelante con notificaciones del servidor.';

  @override
  String get addAlert => 'Añadir alerta';

  @override
  String get priceTracking => 'Seguimiento de precios';

  @override
  String get activeAlerts => 'activas';

  @override
  String get totalAlerts => 'alertas totales';

  @override
  String get aboveTarget => 'Sube por encima de';

  @override
  String get belowTarget => 'Cae por debajo de';

  @override
  String get once => 'Una sola vez';

  @override
  String get everyThresholdCrossing => 'Cada vez que cruce un nuevo umbral';

  @override
  String get deleteAlert => 'Eliminar alerta';

  @override
  String get newPriceAlert => 'Nueva alerta de precio';

  @override
  String get selectAssetFromList => 'Seleccione un activo de la lista.';

  @override
  String get checkAssetAndTargetPrice =>
      'Compruebe los campos de activo y precio objetivo.';

  @override
  String get alertCouldNotBeSaved => 'No se pudo guardar la alerta';

  @override
  String get livePriceLoading => 'Cargando precio en vivo...';

  @override
  String get manualTargetPrice =>
      'No se pudo obtener el precio en vivo; puede introducir el objetivo manualmente.';

  @override
  String get currentPrice => 'Precio actual';

  @override
  String get targetPrice => 'Precio objetivo';

  @override
  String get enterValidTargetPrice => 'Introduzca un precio objetivo válido.';

  @override
  String get notificationFrequency => 'Frecuencia de notificación';

  @override
  String get notifyOnceAndDisable => 'Notificar una vez y desactivar la alerta';

  @override
  String get notifyEveryCrossing =>
      'Notificar cada vez que se cruce un nuevo umbral';

  @override
  String get saveAlert => 'Guardar alerta';

  @override
  String get categories => 'categorías';

  @override
  String get totalCategoryValue => 'Valor total de la categoría';

  @override
  String get quantityDescending => 'Cantidad ↓: Descendente';

  @override
  String get quantityAscending => 'Cantidad ↑: Ascendente';

  @override
  String get costDescending => 'Costo ↓: Descendente';

  @override
  String get costAscending => 'Costo ↑: Ascendente';

  @override
  String get liveData => 'Datos en vivo';

  @override
  String get catalogReady => 'Catálogo listo';

  @override
  String get comingSoon => 'Próximamente';

  @override
  String get marketsMoving => 'Los mercados se están moviendo';

  @override
  String get marketInformationNotice =>
      'Esta pantalla es solo de carácter informativo. Para buscar más instrumentos de inversión y añadir una transacción, utilice el buscador en la pantalla de Transacción.';

  @override
  String get dataUpdating => 'Actualizando datos';

  @override
  String get refreshMarket => 'Actualizar mercado';

  @override
  String get favorites => 'Favoritos';

  @override
  String get usa => 'EE. UU.';

  @override
  String get metal => 'Metales';

  @override
  String get removeFromFavorites => 'Eliminar de favoritos';

  @override
  String get addToFavorites => 'Añadir a favoritos';

  @override
  String get portfolioAiScore => 'Puntaje de IA del portafolio';

  @override
  String get attentionRequired => 'Requiere atención';

  @override
  String get good => 'Bueno';

  @override
  String get stable => 'Estable';

  @override
  String get aiStrongMessage =>
      'La IA considera que su portafolio está sólido hoy.';

  @override
  String get aiImprovementMessage =>
      'La IA detecta áreas de mejora en su portafolio.';

  @override
  String get aiRiskMessage =>
      'La IA detecta riesgos en su portafolio que requieren atención.';

  @override
  String get reviewPortfolioTogether => 'Revisemos su portafolio juntos';

  @override
  String get distributionBalance => 'Equilibrio de distribución';

  @override
  String get askAiToBalancePortfolio =>
      'Pregunte a MyFin AI cómo equilibrar su portafolio';

  @override
  String get reduceConcentrationQuestion =>
      '¿Cómo puedo reducir la concentración?';

  @override
  String get balancedDistributionQuestion =>
      '¿Cómo sería una distribución más equilibrada?';

  @override
  String get searchResults => 'Resultados de búsqueda';

  @override
  String get minimumTwoCharacters =>
      'Introduzca al menos 2 caracteres para buscar.';

  @override
  String get noAssetsToDisplay =>
      'No hay activos disponibles para mostrar en esta sección.';

  @override
  String get marketMood => 'Estado del mercado';

  @override
  String get marketRiskAppetite =>
      'Apetito de riesgo en el mercado global y local';

  @override
  String get marketIndicatorsLoading => 'Cargando indicadores de mercado...';

  @override
  String get marketBreadth => 'Amplitud del mercado';

  @override
  String get dataConfidence => 'Confianza de los datos';

  @override
  String get coverage => 'Cobertura';

  @override
  String indicatorCount(int count) {
    return '$count indicadores';
  }

  @override
  String get featuredIndicators => 'Indicadores destacados';

  @override
  String get limitedDataNotice =>
      'La cobertura de datos es limitada; este resultado es preliminar.';

  @override
  String get marketMoodMethod =>
      'Calculado a partir de señales de BIST, índices globales, criptomonedas, oro y divisas.';

  @override
  String get aiDecision => 'Decisión de IA';

  @override
  String get strengths => 'Fortalezas';

  @override
  String get riskLevel => 'Nivel de riesgo';

  @override
  String get investmentStyle => 'Estilo de inversión';

  @override
  String get aiTimeline => 'Cronología de IA';

  @override
  String get noTimelineData => 'Aún no hay datos de cronología disponibles.';

  @override
  String get aiRecommendations => 'Recomendaciones de IA';

  @override
  String get noRecommendations => 'Sin recomendaciones.';

  @override
  String get priceUnavailable => 'Precio no disponible';

  @override
  String get dataUnavailable => 'Datos no disponibles';

  @override
  String get marketDataLoadError =>
      'No se pudieron cargar los datos del mercado.';

  @override
  String anomalousDataExcluded(String indicators) {
    return 'Se detectaron datos diarios anormales para $indicators y se excluyeron del puntaje.';
  }

  @override
  String get strongRiskAppetite => 'Fuerte apetito de riesgo';

  @override
  String get riskAppetite => 'Apetito de riesgo';

  @override
  String get neutral => 'Neutral';

  @override
  String get cautious => 'Cauteloso';

  @override
  String get riskOff => 'Aversión al riesgo';

  @override
  String get insufficientData => 'Datos insuficientes';

  @override
  String get myProfile => 'Mi perfil';

  @override
  String get emailNotFound => 'Correo electrónico no encontrado';

  @override
  String get standardMembership => 'Membresía estándar';

  @override
  String get personalInformation => 'Información personal';

  @override
  String get profileUpdated =>
      'La información de su perfil ha sido actualizada.';

  @override
  String get profileUpdateFailed =>
      'No se pudo actualizar su perfil. Por favor, inténtelo de nuevo.';

  @override
  String get fullNameTooShort =>
      'El nombre completo debe tener al menos 2 caracteres.';

  @override
  String get fullNameTooLong =>
      'El nombre completo puede tener como máximo 60 caracteres.';

  @override
  String get emailIdentityDescription =>
      'Su dirección de correo electrónico se utiliza como la identidad de su cuenta.';

  @override
  String get newPortfolioProfile => 'Nuevo perfil de portafolio';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get profileName => 'Nombre del perfil';

  @override
  String get profileNameExample => 'Ej. Cuenta de mi pareja';

  @override
  String get icon => 'Ícono';

  @override
  String get color => 'Color';

  @override
  String get lockThisProfile => 'Bloquear este perfil';

  @override
  String get optionalSixDigitPin => 'PIN de 6 dígitos opcional';

  @override
  String get sixDigitPin => 'PIN de 6 dígitos';

  @override
  String get repeatPin => 'Introduzca el PIN de nuevo';

  @override
  String get allowBiometricUnlock => 'Permitir desbloqueo biométrico';

  @override
  String get pinMustBeSixDigits => 'El PIN debe contener 6 dígitos.';

  @override
  String get pinsDoNotMatch => 'Los PIN no coinciden.';

  @override
  String get createProfile => 'Crear perfil';

  @override
  String get save => 'Guardar';

  @override
  String get portfolioProfilesDescription =>
      'El portafolio, el efectivo, las transacciones y los análisis de cada perfil son completamente independientes.';

  @override
  String get defaultProfile => 'Perfil predeterminado';

  @override
  String get activeProfileStatus => 'Perfil activo';

  @override
  String get independentPortfolio => 'Portafolio independiente';

  @override
  String get profileLock => 'Bloqueo de perfil';

  @override
  String get createNewProfile => 'Crear nuevo perfil';

  @override
  String get performanceReport => 'Informe de rendimiento';

  @override
  String get today => 'Hoy';

  @override
  String get threeDays => '3 días';

  @override
  String get sevenDayRange => '7 días';

  @override
  String get oneMonthRange => '1 mes';

  @override
  String get performanceDateRange => 'Rango de fechas de rendimiento';

  @override
  String reportCreateFailed(String error) {
    return 'No se pudo crear el informe: $error';
  }

  @override
  String rangePerformance(String range) {
    return 'Rendimiento de $range';
  }

  @override
  String get actualDailyPortfolioCloses =>
      'Cierres diarios reales del portafolio.';

  @override
  String get totalProfitLoss => 'Ganancia / Pérdida total';

  @override
  String get returnRate => 'Tasa de rendimiento';

  @override
  String get netCapitalMovement => 'Movimiento neto de capital';

  @override
  String get trackedAssets => 'Activos monitoreados';

  @override
  String get smartFinanceChat => 'Chat financiero inteligente';

  @override
  String get smartFinanceChatDescription =>
      'Revise su portafolio, comprenda los riesgos, simplifique los acontecimientos del mercado y tome decisiones más informadas.';

  @override
  String get scanPortfolioNews => 'Escanear noticias del portafolio';

  @override
  String get tapToAsk => 'Presione para preguntar';

  @override
  String get distributionChart => 'Gráfico de distribución';

  @override
  String get profitLossChart => 'Gráfico de ganancias/pérdidas';

  @override
  String get askMyFinAiHint => 'Preguntar a MyFin AI...';

  @override
  String get profitLossDetail => 'Detalle de ganancia / pérdida';

  @override
  String get portfolioDataUnavailable =>
      'No se pudieron cargar los datos del portafolio.';

  @override
  String get noAssetsForPerformance =>
      'No hay activos cuyo rendimiento se pueda mostrar.';

  @override
  String get winners => 'Ganadores';

  @override
  String get losers => 'Perdedores';

  @override
  String get assetPerformance => 'Rendimiento del activo';

  @override
  String get price => 'Precio';

  @override
  String get sortHighestToLowest => 'De mayor a menor';

  @override
  String get sortLowestToHighest => 'De menor a mayor';

  @override
  String get noAssetsForFilter => 'Ningún activo coincide con este filtro.';

  @override
  String currentPortfolioValue(String value) {
    return 'Valor actual del portafolio $value';
  }

  @override
  String get edited => 'Editado';

  @override
  String profileSaveFailed(String error) {
    return 'No se pudo guardar el perfil: $error';
  }

  @override
  String deleteProfileQuestion(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String get deleteProfileWarning =>
      'Se eliminarán el portafolio, las transacciones, el efectivo y los datos de historial pertenecientes a este perfil. Esto no se puede deshacer.';

  @override
  String get deleteProfile => 'Eliminar perfil';

  @override
  String profileLockTitle(String name) {
    return 'Bloqueo de perfil $name';
  }

  @override
  String get profileLockDescription =>
      'Puede cambiar el PIN o eliminar el bloqueo para este perfil.';

  @override
  String get forgotPin => 'Olvidé mi PIN';

  @override
  String get removeLock => 'Eliminar bloqueo';

  @override
  String get changePin => 'Cambiar PIN';

  @override
  String get profileLockRemoved => 'Bloqueo de perfil eliminado.';

  @override
  String get setNewPin => 'Establecer un nuevo PIN';

  @override
  String get addProfileLock => 'Añadir bloqueo de perfil';

  @override
  String setPinForProfile(String name) {
    return 'Establezca un PIN de 6 dígitos para $name.';
  }

  @override
  String get saveLock => 'Guardar bloqueo';

  @override
  String get profileLockEnabled => 'Bloqueo de perfil activado.';

  @override
  String profileLocked(String name) {
    return '$name está bloqueado';
  }

  @override
  String get invalidPin => 'PIN incorrecto.';

  @override
  String get profilePin => 'PIN de perfil';

  @override
  String get unlockProfile => 'Abrir perfil';

  @override
  String get resetPin => 'Restablecer PIN';

  @override
  String quantityWithUnit(String quantity) {
    return '$quantity unidades';
  }

  @override
  String get couldNotCalculate => 'No se pudo calcular';

  @override
  String get contactUs => 'Contáctanos';

  @override
  String get contactSettingsSubtitle =>
      'Envíanos una pregunta, sugerencia o problema';

  @override
  String get contactTitle => '¿Cómo podemos ayudarte?';

  @override
  String get contactDescription =>
      'Envía tu mensaje de forma segura a nuestro equipo. Responderemos al correo que indiques abajo.';

  @override
  String get contactReplyEmail => 'Correo de respuesta';

  @override
  String get contactSubject => 'Asunto';

  @override
  String get contactCategoryFeedback => 'Comentario general';

  @override
  String get contactCategoryTechnical => 'Problema técnico';

  @override
  String get contactCategoryAccount => 'Cuenta y seguridad';

  @override
  String get contactCategorySuggestion => 'Sugerencia o solicitud de función';

  @override
  String get contactMessage => 'Tu mensaje';

  @override
  String get contactNameRequired => 'Introduce tu nombre completo.';

  @override
  String get contactMessageRequired =>
      'El mensaje debe tener al menos 10 caracteres.';

  @override
  String get contactPrivacyNote =>
      'Tus datos de contacto se usan solo para responder a esta solicitud. La dirección del destinatario permanece oculta por seguridad.';

  @override
  String get contactSend => 'Enviar mensaje';

  @override
  String get contactSending => 'Enviando...';

  @override
  String get contactSent =>
      'Hemos recibido tu mensaje. Te responderemos pronto.';

  @override
  String get contactSendFailed =>
      'No se pudo enviar el mensaje. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get contactServiceUnavailable =>
      'El servicio de contacto aún no está activado. Inténtalo de nuevo más tarde.';

  @override
  String get contactRateLimited =>
      'Espera un minuto antes de enviar otro mensaje.';

  @override
  String get exploreDemo => 'Explorar con una cartera de ejemplo';

  @override
  String get demoStartFailed =>
      'No se pudo iniciar la demo. Inténtalo de nuevo.';

  @override
  String get demoSaveTitle => 'Ya puedes crear tu propia cartera';

  @override
  String get demoSaveDescription =>
      'Crea una cuenta gratuita para guardar tus operaciones y sincronizarlas entre dispositivos.';

  @override
  String get demoCreateAccount => 'Crear cuenta gratuita';

  @override
  String get demoPortfolioBanner => 'Estás viendo la cartera de demostración';

  @override
  String get deleteAccountQuestion => '¿Eliminar permanentemente tu cuenta?';

  @override
  String get deleteAccountWarning =>
      'Tus carteras, operaciones, movimientos de efectivo, perfiles y cuenta se eliminarán permanentemente. Escribe SİL para continuar.';

  @override
  String get deleteAccountConfirmation => 'Escribe SİL para confirmar';

  @override
  String get deleteAccountSubtitle =>
      'Eliminar permanentemente la cuenta y todos los datos';

  @override
  String get deletingAccount => 'Eliminando la cuenta y los datos...';

  @override
  String get deleteAccountFailed =>
      'No se pudo eliminar la cuenta. Inténtalo de nuevo más tarde.';

  @override
  String get premiumTitle => 'MyFin Premium';

  @override
  String get premiumSubtitle =>
      'Controla tu cartera sin límites y accede a análisis avanzados y más IA.';

  @override
  String get premiumMonthly => 'Mensual';

  @override
  String get premiumYearly => 'Anual';

  @override
  String get premiumMonthlyPrice => '4,99 € / mes';

  @override
  String get premiumYearlyPrice => '39,99 € / año';

  @override
  String get premiumYearlySaving => 'Precio ventajoso con el plan anual';

  @override
  String get premiumSubscribe => 'Mejorar a Premium';

  @override
  String get premiumRestore => 'Restaurar compras';

  @override
  String get premiumComingSoon =>
      'La conexión con las suscripciones de las tiendas está en preparación.';

  @override
  String get premiumProcessing => 'Procesando...';

  @override
  String get premiumSignInRequired =>
      'Inicia sesión en tu cuenta gratuita o crea una para comprar Premium.';

  @override
  String get premiumPurchaseSuccess => 'Tu suscripción Premium ya está activa.';

  @override
  String get premiumActive => 'Premium activo';

  @override
  String get premiumActiveSubtitle =>
      'Todas las funciones Premium están activas en tu cuenta.';

  @override
  String get premiumPurchaseCancelled => 'La compra se canceló.';

  @override
  String get premiumPurchaseFailed =>
      'No se pudo completar la compra. Inténtalo de nuevo.';

  @override
  String get premiumRestoreSuccess => 'Tu compra Premium se ha restaurado.';

  @override
  String get premiumRestoreEmpty =>
      'No se encontró ninguna compra activa para esta cuenta de Apple.';

  @override
  String get premiumFeatureAssets => 'Activos activos ilimitados';

  @override
  String get premiumFeatureProfiles => '5 perfiles de cartera separados';

  @override
  String get premiumFeatureAi => '60 créditos de IA al mes';

  @override
  String get premiumFeatureReports => 'Informes PDF y Excel';

  @override
  String get premiumFeatureAlerts => '20 alertas de precio';

  @override
  String get premiumRequiredTitle => 'Esta función está incluida en Premium';

  @override
  String get premiumAssetLimit =>
      'El plan gratuito admite hasta 10 activos activos.';

  @override
  String get premiumProfileLimit =>
      'El plan gratuito admite un perfil de cartera.';

  @override
  String get premiumAlertLimit =>
      'El plan gratuito admite hasta 3 alertas de precio.';

  @override
  String get premiumReportRequired =>
      'Mejora a Premium para exportar informes PDF o Excel.';

  @override
  String aiCreditsRemaining(int count) {
    return 'Te quedan $count créditos de IA este mes';
  }
}
