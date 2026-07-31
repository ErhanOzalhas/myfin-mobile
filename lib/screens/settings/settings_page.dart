import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:myfin_mobile/widgets/profile/active_profile_bar.dart';

import '../../auth/login_page.dart';
import '../../l10n/l10n.dart';
import '../../models/portfolio_profile.dart';
import '../../services/app_locale_service.dart';
import '../../services/account_service.dart';
import '../../services/price_alert_service.dart';
import '../../services/user_preferences_service.dart';
import '../../services/portfolio_profile_service.dart';
import '../../services/subscription_service.dart';
import '../../utils/no_animation_route.dart';
import '../../widgets/common/icon_box.dart';
import '../../widgets/common/section_title.dart';
import '../../widgets/common/surface_card.dart';
import '../../widgets/common/thin_divider.dart';
import '../../widgets/navigation/myfin_back_button.dart';
import '../../widgets/navigation/myfin_bottom_nav.dart';
import '../intelligence/intelligence_page.dart';
import '../premium/premium_page.dart';
import 'contact_page.dart';
import 'legal_documents_page.dart';
import 'profile_page.dart';
import 'portfolio_profiles_page.dart';

class SettingsPage extends StatefulWidget {
  final bool showBottomNav;

  const SettingsPage({super.key, this.showBottomNav = true});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String _currency = 'TRY';
  bool _loadingPreferences = true;
  bool _requestingNotifications = false;
  bool _deletingAccount = false;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final currency = await UserPreferencesService.instance.getPrimaryCurrency();
    if (!mounted) return;
    setState(() {
      _currency = currency;
      _loadingPreferences = false;
    });
  }

  Future<void> _openPortfolioProfiles() async {
    final selectedProfileId = await Navigator.of(context).push<String>(
      noAnimationRoute(builder: (_) => const PortfolioProfilesPage()),
    );
    if (selectedProfileId == null || !mounted) return;
    await PortfolioProfileService.instance.selectProfile(selectedProfileId);
  }

  Future<void> _requestNotificationPermission() async {
    if (_requestingNotifications) return;
    setState(() => _requestingNotifications = true);
    final allowed = await PriceAlertService.instance.requestPermission();
    if (!mounted) return;
    setState(() => _requestingNotifications = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          allowed
              ? context.l10n.notificationPermissionGranted
              : context.l10n.notificationPermissionDenied,
        ),
      ),
    );
  }

  Future<void> _selectLanguage() async {
    final current = AppLocaleService.instance.selectedCode;
    final selected = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        final l10n = sheetContext.l10n;
        final options = <(String, String)>[
          ('system', l10n.systemLanguage),
          ('tr', l10n.turkish),
          ('en', l10n.english),
          ('de', l10n.german),
          ('fr', l10n.french),
          ('es', l10n.spanish),
        ];
        final maxHeight = MediaQuery.sizeOf(sheetContext).height * 0.82;
        return SafeArea(
          top: false,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: Text(
                    l10n.language,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  subtitle: Text(l10n.languageDescription),
                ),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 12),
                    itemCount: options.length,
                    itemBuilder: (context, index) {
                      final option = options[index];
                      return ListTile(
                        leading: Icon(
                          option.$1 == current
                              ? Icons.radio_button_checked_rounded
                              : Icons.radio_button_off_rounded,
                          color: option.$1 == current
                              ? const Color(0xFF008DB9)
                              : const Color(0xFF64748B),
                        ),
                        title: Text(option.$2),
                        onTap: () => Navigator.pop(sheetContext, option.$1),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    if (selected == null || selected == current) return;
    await AppLocaleService.instance.selectLanguage(selected);
  }

  Future<void> _sendPasswordReset() async {
    final email = FirebaseAuth.instance.currentUser?.email;
    if (email == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.passwordReset),
        content: Text(context.l10n.sendPasswordResetQuestion(email)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.l10n.send),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.passwordResetSent)));
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.l10n.emailCouldNotBeSent(error.message ?? error.code),
          ),
        ),
      );
    }
  }

  Future<void> _selectCurrency() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                context.l10n.primaryCurrency,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
              ),
              subtitle: Text(context.l10n.primaryCurrencyDescription),
            ),
            for (final currency in const ['TRY', 'USD', 'EUR'])
              ListTile(
                leading: Icon(
                  currency == _currency
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_off_rounded,
                  color: currency == _currency
                      ? const Color(0xFF008DB9)
                      : const Color(0xFF64748B),
                ),
                title: Text(currency),
                subtitle: Text(
                  currency == 'TRY'
                      ? context.l10n.tryCurrency
                      : currency == 'USD'
                      ? context.l10n.usdCurrency
                      : context.l10n.eurCurrency,
                ),
                onTap: () => Navigator.pop(context, currency),
              ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
    if (selected == null || selected == _currency) return;
    await UserPreferencesService.instance.setPrimaryCurrency(selected);
    if (!mounted) return;
    setState(() => _currency = selected);
  }

  String _languageLabel(BuildContext context) {
    return switch (AppLocaleService.instance.selectedCode) {
      'tr' => context.l10n.turkish,
      'en' => context.l10n.english,
      'de' => context.l10n.german,
      'fr' => context.l10n.french,
      'es' => context.l10n.spanish,
      _ => context.l10n.systemLanguage,
    };
  }

  Future<void> _signOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.signOutQuestion),
        content: Text(context.l10n.signOutDescription),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.l10n.signOut),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await FirebaseAuth.instance.signOut();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      noAnimationRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  Future<void> _deleteAccount() async {
    if (_deletingAccount) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => const _DeleteAccountDialog(),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _deletingAccount = true);
    try {
      await AccountService().deleteCurrentAccount();
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        noAnimationRoute(builder: (_) => const LoginPage()),
        (route) => false,
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _deletingAccount = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.deleteAccountFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const MyFinBackButton(),
        title: Text(context.l10n.settings),
        bottom: const ActiveProfileBar(),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
          children: [
            SectionTitle(title: context.l10n.account),
            const SizedBox(height: 12),
            StreamBuilder<User?>(
              stream: FirebaseAuth.instance.userChanges(),
              builder: (context, snapshot) {
                final user = snapshot.data ?? FirebaseAuth.instance.currentUser;
                final name = user?.displayName?.trim();
                return InkWell(
                  borderRadius: BorderRadius.circular(24),
                  onTap: () => Navigator.of(
                    context,
                  ).push(noAnimationRoute(builder: (_) => const ProfilePage())),
                  child: SurfaceCard(
                    color: const Color(0xFFF1F5FF),
                    child: Row(
                      children: [
                        const IconBox(
                          icon: Icons.person_rounded,
                          color: Color(0xFF008DB9),
                          size: 52,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name?.isNotEmpty == true
                                    ? name!
                                    : context.l10n.myFinUser,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                user?.email ?? context.l10n.emailNotConnected,
                                style: const TextStyle(
                                  color: Color(0xFF64748B),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                context.l10n.viewAndEditProfile,
                                style: const TextStyle(
                                  color: Color(0xFF008DB9),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            ValueListenableBuilder<String>(
              valueListenable: PortfolioProfileService.instance.activeProfileId,
              builder: (context, activeId, child) =>
                  StreamBuilder<List<PortfolioProfile>>(
                    stream: PortfolioProfileService.instance.watchProfiles(),
                    builder: (context, snapshot) {
                      final profiles = snapshot.data ?? const [];
                      var activeName = context.l10n.personal;
                      for (final profile in profiles) {
                        if (profile.id == activeId) activeName = profile.name;
                      }
                      return SurfaceCard(
                        padding: EdgeInsets.zero,
                        child: _SettingsRow(
                          icon: Icons.switch_account_rounded,
                          title: context.l10n.portfolioProfiles,
                          subtitle: context.l10n.activeProfile(activeName),
                          onTap: _openPortfolioProfiles,
                        ),
                      );
                    },
                  ),
            ),
            const SizedBox(height: 22),
            SectionTitle(title: context.l10n.preferences),
            const SizedBox(height: 12),
            SurfaceCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  ValueListenableBuilder(
                    valueListenable: SubscriptionService.instance.plan,
                    builder: (context, plan, _) => _SettingsRow(
                      icon: Icons.workspace_premium_rounded,
                      title: context.l10n.premiumTitle,
                      subtitle: plan.isPremium
                          ? context.l10n.premiumActive
                          : context.l10n.aiCreditsRemaining(
                              plan.aiCreditsRemaining,
                            ),
                      onTap: () => Navigator.of(context).push(
                        noAnimationRoute(builder: (_) => const PremiumPage()),
                      ),
                    ),
                  ),
                  const ThinDivider(),
                  _SettingsRow(
                    icon: Icons.currency_exchange_rounded,
                    title: context.l10n.primaryCurrency,
                    subtitle: _loadingPreferences
                        ? context.l10n.loading
                        : _currency,
                    onTap: _loadingPreferences ? null : _selectCurrency,
                  ),
                  const ThinDivider(),
                  _SettingsRow(
                    icon: Icons.language_rounded,
                    title: context.l10n.language,
                    subtitle: _languageLabel(context),
                    onTap: _selectLanguage,
                  ),
                  const ThinDivider(),
                  _SettingsRow(
                    icon: Icons.notifications_active_outlined,
                    title: context.l10n.notifications,
                    subtitle: _requestingNotifications
                        ? context.l10n.checkingPermission
                        : context.l10n.allowPriceAlertNotifications,
                    onTap: _requestingNotifications
                        ? null
                        : _requestNotificationPermission,
                  ),
                  const ThinDivider(),
                  _SettingsRow(
                    icon: Icons.palette_outlined,
                    title: context.l10n.appearance,
                    subtitle: context.l10n.premiumLightTheme,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            SectionTitle(title: context.l10n.securityAndPrivacy),
            const SizedBox(height: 12),
            SurfaceCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _SettingsRow(
                    icon: Icons.lock_reset_rounded,
                    title: context.l10n.changePassword,
                    subtitle: context.l10n.sendSecureLink,
                    onTap: _sendPasswordReset,
                  ),
                  const ThinDivider(),
                  _SettingsRow(
                    icon: Icons.privacy_tip_outlined,
                    title: context.l10n.privacySummary,
                    subtitle: context.l10n.privacySummarySubtitle,
                    onTap: () => Navigator.of(context).push(
                      noAnimationRoute(
                        builder: (_) => const LegalDocumentsPage(),
                      ),
                    ),
                  ),
                  const ThinDivider(),
                  _SettingsRow(
                    icon: Icons.delete_forever_outlined,
                    title: context.l10n.deleteAccount,
                    subtitle: _deletingAccount
                        ? context.l10n.deletingAccount
                        : context.l10n.deleteAccountSubtitle,
                    onTap: _deletingAccount ? null : _deleteAccount,
                    destructive: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const SectionTitle(title: 'MyFin'),
            const SizedBox(height: 12),
            SurfaceCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _SettingsRow(
                    icon: Icons.auto_awesome_rounded,
                    title: 'MyFin Intelligence',
                    subtitle: context.l10n.intelligenceSubtitle,
                    onTap: () => Navigator.of(context).push(
                      noAnimationRoute(
                        builder: (_) => const IntelligencePage(),
                      ),
                    ),
                  ),
                  const ThinDivider(),
                  _SettingsRow(
                    icon: Icons.info_outline_rounded,
                    title: context.l10n.aboutApp,
                    subtitle: 'Myfin v1.0.2 / © ',
                  ),
                  const ThinDivider(),
                  _SettingsRow(
                    icon: Icons.support_agent_rounded,
                    title: context.l10n.contactUs,
                    subtitle: context.l10n.contactSettingsSubtitle,
                    onTap: () => Navigator.of(context).push(
                      noAnimationRoute(builder: (_) => const ContactPage()),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _signOut,
                icon: const Icon(Icons.logout_rounded),
                label: Text(context.l10n.signOut),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: widget.showBottomNav
          ? const MyFinBottomNav(selectedIndex: 4)
          : null,
    );
  }
}

class _DeleteAccountDialog extends StatefulWidget {
  const _DeleteAccountDialog();

  @override
  State<_DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<_DeleteAccountDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.l10n.deleteAccountQuestion),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.deleteAccountWarning),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
              labelText: context.l10n.deleteAccountConfirmation,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFDC2626),
          ),
          onPressed: () => Navigator.pop(
            context,
            _controller.text.trim().toUpperCase() == 'SİL',
          ),
          child: Text(context.l10n.deleteAccount),
        ),
      ],
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool destructive;

  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.destructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = destructive
        ? const Color(0xFFDC2626)
        : const Color(0xFF008DB9);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: destructive ? color : const Color(0xFF0F172A),
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF64748B),
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              const Icon(Icons.chevron_right_rounded, color: Colors.black38),
          ],
        ),
      ),
    );
  }
}
