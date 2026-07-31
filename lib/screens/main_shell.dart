import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/app_startup_coordinator.dart';
import '../services/price_alert_service.dart';
import '../services/portfolio_profile_service.dart';
import '../widgets/navigation/myfin_bottom_nav.dart';
import 'intelligence/intelligence_page.dart';
import 'my_fin_home.dart';
import 'portfolio/portfolio_page.dart';
import 'settings/settings_page.dart';
import 'transactions/transaction_entry_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> with WidgetsBindingObserver {
  int _selectedIndex = 0;

  late final List<Widget> _pages = const [
    MyFinHome(showBottomNav: false),
    PortfolioPage(showBottomNav: false),
    TransactionEntryPage(showBottomNav: false),
    IntelligencePage(showBottomNav: false),
    SettingsPage(showBottomNav: false),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    PortfolioProfileService.instance.activeProfileId.addListener(
      _profileChanged,
    );
    PortfolioProfileService.instance.initialize();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppStartupCoordinator.instance.preloadSecondary();
      PriceAlertService.instance.checkNow();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    PortfolioProfileService.instance.activeProfileId.removeListener(
      _profileChanged,
    );
    super.dispose();
  }

  void _profileChanged() {
    if (!mounted) return;
    // activeProfileId bildirilirken alt sayfalarda da ValueListenableBuilder
    // çalışıyor olabilir. Sekme ağacını aynı bildirim turunda sökmek Flutter'ın
    // inherited bağımlılık assertion'ına yol açar; yeniden kurulumu bir sonraki
    // kareye bırakıyoruz.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() => _selectedIndex = 0);
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      PriceAlertService.instance.checkNow();
    }
  }

  void _selectPage(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final isDemo = FirebaseAuth.instance.currentUser?.isAnonymous == true;
    return Scaffold(
      body: Column(
        children: [
          if (isDemo)
            SafeArea(
              bottom: false,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                color: const Color(0xFFFFF7E6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.visibility_outlined,
                      size: 18,
                      color: Color(0xFFB45309),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        context.l10n.demoPortfolioBanner,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF92400E),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Expanded(
            child: IndexedStack(index: _selectedIndex, children: _pages),
          ),
        ],
      ),
      bottomNavigationBar: MyFinBottomNav(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectPage,
      ),
    );
  }
}
