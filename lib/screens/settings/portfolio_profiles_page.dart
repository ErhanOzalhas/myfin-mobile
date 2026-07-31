import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/portfolio_profile.dart';
import '../../l10n/l10n.dart';
import '../../services/portfolio_profile_service.dart';
import '../../services/profile_lock_service.dart';
import '../../services/subscription_service.dart';
import '../../utils/premium_gate.dart';
import '../../widgets/navigation/myfin_back_button.dart';
import '../../widgets/navigation/myfin_bottom_nav.dart';

class PortfolioProfilesPage extends StatelessWidget {
  const PortfolioProfilesPage({super.key});

  static const _colors = <int>[
    0xFF0284C7,
    0xFF7C3AED,
    0xFF16A34A,
    0xFFF97316,
    0xFFDB2777,
  ];

  IconData _icon(String key) => switch (key) {
    'family' => Icons.family_restroom_rounded,
    'child' => Icons.child_care_rounded,
    'wallet' => Icons.account_balance_wallet_rounded,
    _ => Icons.person_rounded,
  };

  Future<void> _edit(BuildContext context, {PortfolioProfile? profile}) async {
    if (profile == null) {
      final profiles = await PortfolioProfileService.instance
          .watchProfiles()
          .first;
      final plan = await SubscriptionService.instance.refresh(force: true);
      if (!context.mounted) return;
      if (!plan.isPremium && profiles.length >= plan.portfolioProfileLimit) {
        await showPremiumPaywall(
          context,
          reason: context.l10n.premiumProfileLimit,
        );
        return;
      }
    }
    var profileName = profile?.name ?? '';
    var colorValue = profile?.colorValue ?? _colors[1];
    var iconKey = profile?.iconKey ?? 'person';
    final canUseBiometrics =
        profile == null && await ProfileLockService.instance.canUseBiometrics();
    if (!context.mounted) return;
    var addLock = false;
    var pin = '';
    var repeatedPin = '';
    var biometricEnabled = canUseBiometrics;
    String? pinError;
    final result = await showModalBottomSheet<_ProfileFormResult>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            4,
            20,
            MediaQuery.viewInsetsOf(context).bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile == null
                      ? context.l10n.newPortfolioProfile
                      : context.l10n.editProfile,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  initialValue: profileName,
                  autofocus: true,
                  maxLength: 30,
                  onChanged: (value) => profileName = value,
                  decoration: InputDecoration(
                    labelText: context.l10n.profileName,
                    hintText: context.l10n.profileNameExample,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                Text(context.l10n.icon),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  children: [
                    for (final entry in const {
                      'person': Icons.person_rounded,
                      'family': Icons.family_restroom_rounded,
                      'child': Icons.child_care_rounded,
                      'wallet': Icons.account_balance_wallet_rounded,
                    }.entries)
                      ChoiceChip(
                        selected: iconKey == entry.key,
                        label: Icon(entry.value, size: 20),
                        onSelected: (_) =>
                            setSheetState(() => iconKey = entry.key),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(context.l10n.color),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 12,
                  children: [
                    for (final color in _colors)
                      InkWell(
                        onTap: () => setSheetState(() => colorValue = color),
                        borderRadius: BorderRadius.circular(99),
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: Color(color),
                            shape: BoxShape.circle,
                            border: colorValue == color
                                ? Border.all(color: Colors.black87, width: 3)
                                : null,
                          ),
                        ),
                      ),
                  ],
                ),
                if (profile == null) ...[
                  const SizedBox(height: 16),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    secondary: const Icon(Icons.lock_outline_rounded),
                    title: Text(context.l10n.lockThisProfile),
                    subtitle: Text(context.l10n.optionalSixDigitPin),
                    value: addLock,
                    onChanged: (value) => setSheetState(() {
                      addLock = value;
                      pinError = null;
                    }),
                  ),
                  if (addLock) ...[
                    const SizedBox(height: 8),
                    TextFormField(
                      keyboardType: TextInputType.number,
                      obscureText: true,
                      maxLength: 6,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (value) => pin = value,
                      decoration: InputDecoration(
                        labelText: context.l10n.sixDigitPin,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      keyboardType: TextInputType.number,
                      obscureText: true,
                      maxLength: 6,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (value) => repeatedPin = value,
                      decoration: InputDecoration(
                        labelText: context.l10n.repeatPin,
                        border: const OutlineInputBorder(),
                        errorText: pinError,
                      ),
                    ),
                    if (canUseBiometrics)
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Face ID / Touch ID'),
                        subtitle: Text(context.l10n.allowBiometricUnlock),
                        value: biometricEnabled,
                        onChanged: (value) =>
                            setSheetState(() => biometricEnabled = value),
                      ),
                  ],
                ],
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      final name = profileName.trim();
                      if (name.isEmpty) return;
                      if (addLock && (pin.length != 6 || pin != repeatedPin)) {
                        setSheetState(() {
                          pinError = pin.length != 6
                              ? context.l10n.pinMustBeSixDigits
                              : context.l10n.pinsDoNotMatch;
                        });
                        return;
                      }
                      Navigator.pop(
                        context,
                        _ProfileFormResult(
                          name: name,
                          colorValue: colorValue,
                          iconKey: iconKey,
                          pin: addLock ? pin : null,
                          biometricEnabled: addLock && biometricEnabled,
                        ),
                      );
                    },
                    child: Text(
                      profile == null
                          ? context.l10n.createProfile
                          : context.l10n.save,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (result == null || !context.mounted) return;
    try {
      if (profile == null) {
        final id = await PortfolioProfileService.instance.createProfile(
          name: result.name,
          colorValue: result.colorValue,
          iconKey: result.iconKey,
        );
        if (result.pin != null) {
          await ProfileLockService.instance.setLock(
            id,
            result.pin!,
            biometricEnabled: result.biometricEnabled,
          );
        }
        // Aktif profil bildirimini bu route kapanırken göndermek Flutter'ın
        // inherited bağımlılık ağacıyla çakışabiliyor. Seçilecek kimliği üst
        // sayfaya döndür; route tamamen dispose edildikten sonra etkinleştir.
        if (context.mounted) Navigator.pop(context, id);
      } else {
        await PortfolioProfileService.instance.updateProfile(
          profile.id,
          name: result.name,
          colorValue: result.colorValue,
          iconKey: result.iconKey,
        );
      }
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.profileSaveFailed('$error'))),
      );
    }
  }

  Future<void> _delete(BuildContext context, PortfolioProfile profile) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: Text(context.l10n.deleteProfileQuestion(profile.name)),
        content: Text(context.l10n.deleteProfileWarning),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: Text(context.l10n.deleteProfile),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await PortfolioProfileService.instance.deleteProfile(profile.id);
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.toString())));
    }
  }

  Future<void> _configureLock(
    BuildContext context,
    PortfolioProfile profile,
  ) async {
    final lockService = ProfileLockService.instance;
    final hasLock = await lockService.hasLock(profile.id);
    if (!context.mounted) return;

    if (hasLock) {
      final action = await showDialog<String>(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          title: Text(context.l10n.profileLockTitle(profile.name)),
          content: Text(context.l10n.profileLockDescription),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(context.l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, 'forgot'),
              child: Text(context.l10n.forgotPin),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, 'remove'),
              child: Text(context.l10n.removeLock),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, 'change'),
              child: Text(context.l10n.changePin),
            ),
          ],
        ),
      );
      if (action == null || !context.mounted) return;
      if (action == 'forgot') {
        await _resetForgottenPin(context, profile);
        return;
      }
      if (action == 'remove') {
        final unlocked = await _unlockProfile(context, profile);
        if (!unlocked || !context.mounted) return;
        await lockService.removeLock(profile.id);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.profileLockRemoved)),
          );
        }
        return;
      }
      final unlocked = await _unlockProfile(context, profile);
      if (!unlocked || !context.mounted) return;
    }

    final canUseBiometrics = await lockService.canUseBiometrics();
    if (!context.mounted) return;
    var firstPin = '';
    var secondPin = '';
    var useBiometrics = canUseBiometrics;
    String? validationError;
    final result = await showDialog<_PinSetupResult>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          title: Text(
            hasLock ? context.l10n.setNewPin : context.l10n.addProfileLock,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.setPinForProfile(profile.name),
                style: const TextStyle(color: Color(0xFF64748B)),
              ),
              const SizedBox(height: 16),
              TextFormField(
                autofocus: true,
                keyboardType: TextInputType.number,
                obscureText: true,
                maxLength: 6,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (value) => firstPin = value,
                decoration: InputDecoration(
                  labelText: context.l10n.sixDigitPin,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                keyboardType: TextInputType.number,
                obscureText: true,
                maxLength: 6,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (value) => secondPin = value,
                decoration: InputDecoration(
                  labelText: context.l10n.repeatPin,
                  border: const OutlineInputBorder(),
                  errorText: validationError,
                ),
              ),
              if (canUseBiometrics)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Face ID / Touch ID'),
                  subtitle: Text(context.l10n.allowBiometricUnlock),
                  value: useBiometrics,
                  onChanged: (value) =>
                      setDialogState(() => useBiometrics = value),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(context.l10n.cancel),
            ),
            FilledButton(
              onPressed: () {
                if (firstPin.length != 6 || firstPin != secondPin) {
                  setDialogState(() {
                    validationError = firstPin.length != 6
                        ? context.l10n.pinMustBeSixDigits
                        : context.l10n.pinsDoNotMatch;
                  });
                  return;
                }
                Navigator.pop(
                  context,
                  _PinSetupResult(firstPin, useBiometrics),
                );
              },
              child: Text(context.l10n.saveLock),
            ),
          ],
        ),
      ),
    );
    if (result == null) return;
    await lockService.setLock(
      profile.id,
      result.pin,
      biometricEnabled: result.biometricEnabled,
    );
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.profileLockEnabled)));
    }
  }

  Future<bool> _unlockProfile(
    BuildContext context,
    PortfolioProfile profile,
  ) async {
    final lockService = ProfileLockService.instance;
    if (!await lockService.hasLock(profile.id)) return true;
    if (!context.mounted) return false;

    final biometricEnabled =
        await lockService.isBiometricEnabled(profile.id) &&
        await lockService.canUseBiometrics();
    if (biometricEnabled &&
        await lockService.authenticateBiometrically(profile.name)) {
      return true;
    }
    if (!context.mounted) return false;

    var pin = '';
    String? errorText;
    final result = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          title: Text(context.l10n.profileLocked(profile.name)),
          content: TextFormField(
            autofocus: true,
            keyboardType: TextInputType.number,
            obscureText: true,
            maxLength: 6,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (value) => pin = value,
            onFieldSubmitted: (_) async {
              if (await lockService.verifyPin(profile.id, pin) &&
                  context.mounted) {
                Navigator.pop(context, 'verified');
              } else {
                setDialogState(() => errorText = context.l10n.invalidPin);
              }
            },
            decoration: InputDecoration(
              labelText: context.l10n.profilePin,
              border: const OutlineInputBorder(),
              errorText: errorText,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, 'cancel'),
              child: Text(context.l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, 'forgot'),
              child: Text(context.l10n.forgotPin),
            ),
            FilledButton(
              onPressed: () async {
                if (await lockService.verifyPin(profile.id, pin)) {
                  if (context.mounted) Navigator.pop(context, 'verified');
                } else {
                  setDialogState(() => errorText = context.l10n.invalidPin);
                }
              },
              child: Text(context.l10n.unlockProfile),
            ),
          ],
        ),
      ),
    );
    if (result == 'verified') return true;
    if (result == 'forgot' && context.mounted) {
      return _resetForgottenPin(context, profile);
    }
    return false;
  }

  Future<bool> _resetForgottenPin(
    BuildContext context,
    PortfolioProfile profile,
  ) async {
    final user = FirebaseAuth.instance.currentUser;
    final email = user?.email;
    final supportsPassword =
        user?.providerData.any(
          (provider) => provider.providerId == 'password',
        ) ??
        false;
    if (user == null || email == null || !supportsPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Bu hesap parola ile giriş yapmıyor. PIN sıfırlama için hesap giriş yöntemiyle yeniden doğrulama gerekir.',
          ),
        ),
      );
      return false;
    }

    var password = '';
    var isVerifying = false;
    String? errorText;
    final verified = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          title: const Text('Yönetici hesabını doğrula'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$email hesabının giriş şifresini yazın. Doğrulama başarılı olursa ${profile.name} profilinin PIN’i sıfırlanır.',
                style: const TextStyle(color: Color(0xFF64748B)),
              ),
              const SizedBox(height: 16),
              TextFormField(
                autofocus: true,
                obscureText: true,
                enabled: !isVerifying,
                onChanged: (value) => password = value,
                decoration: InputDecoration(
                  labelText: 'Hesap giriş şifresi',
                  border: const OutlineInputBorder(),
                  errorText: errorText,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: isVerifying
                  ? null
                  : () => Navigator.pop(context, false),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              onPressed: isVerifying
                  ? null
                  : () async {
                      if (password.isEmpty) {
                        setDialogState(
                          () => errorText = 'Hesap şifresini girin.',
                        );
                        return;
                      }
                      setDialogState(() {
                        isVerifying = true;
                        errorText = null;
                      });
                      try {
                        final credential = EmailAuthProvider.credential(
                          email: email,
                          password: password,
                        );
                        await user.reauthenticateWithCredential(credential);
                        await ProfileLockService.instance.removeLock(
                          profile.id,
                        );
                        if (context.mounted) Navigator.pop(context, true);
                      } on FirebaseAuthException catch (error) {
                        setDialogState(() {
                          isVerifying = false;
                          errorText = switch (error.code) {
                            'wrong-password' ||
                            'invalid-credential' => 'Hesap şifresi hatalı.',
                            'too-many-requests' =>
                              'Çok fazla deneme yapıldı. Biraz sonra tekrar deneyin.',
                            'network-request-failed' =>
                              'İnternet bağlantısı kurulamadı.',
                            _ => 'Hesap doğrulanamadı.',
                          };
                        });
                      }
                    },
              child: isVerifying
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(context.l10n.resetPin),
            ),
          ],
        ),
      ),
    );
    if (verified == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('PIN sıfırlandı. Profil kilidi kaldırıldı.'),
        ),
      );
    }
    return verified == true;
  }

  @override
  Widget build(BuildContext context) {
    final service = PortfolioProfileService.instance;
    return Scaffold(
      appBar: AppBar(
        leading: const MyFinBackButton(),
        title: Text(context.l10n.portfolioProfiles),
      ),
      body: StreamBuilder<List<PortfolioProfile>>(
        stream: service.watchProfiles(),
        builder: (context, snapshot) {
          final profiles = snapshot.data ?? const <PortfolioProfile>[];
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          return ValueListenableBuilder<String>(
            valueListenable: service.activeProfileId,
            builder: (context, activeId, child) => ValueListenableBuilder<int>(
              valueListenable: ProfileLockService.instance.lockRevision,
              builder: (context, lockRevision, child) => ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
                children: [
                  Text(
                    context.l10n.portfolioProfilesDescription,
                    style: const TextStyle(
                      color: Color(0xFF64748B),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  for (final profile in profiles)
                    Card(
                      color: Colors.white,
                      surfaceTintColor: Colors.white,
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Color(
                            profile.colorValue,
                          ).withValues(alpha: .14),
                          child: Icon(
                            _icon(profile.iconKey),
                            color: Color(profile.colorValue),
                          ),
                        ),
                        title: Text(profile.name),
                        subtitle: Text(
                          profile.id == activeId
                              ? context.l10n.activeProfileStatus
                              : profile.isDefault
                              ? context.l10n.defaultProfile
                              : context.l10n.independentPortfolio,
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FutureBuilder<bool>(
                              future: ProfileLockService.instance.hasLock(
                                profile.id,
                              ),
                              builder: (context, snapshot) =>
                                  snapshot.data == true
                                  ? const Padding(
                                      padding: EdgeInsets.only(right: 4),
                                      child: Icon(
                                        Icons.lock_rounded,
                                        size: 18,
                                        color: Color(0xFF64748B),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                            if (profile.id == activeId)
                              const Icon(
                                Icons.check_circle_rounded,
                                color: Color(0xFF16A34A),
                              ),
                            PopupMenuButton<String>(
                              color: Colors.white,
                              onSelected: (value) {
                                if (value == 'edit') {
                                  _edit(context, profile: profile);
                                }
                                if (value == 'lock') {
                                  _configureLock(context, profile);
                                }
                                if (value == 'delete') {
                                  _delete(context, profile);
                                }
                              },
                              itemBuilder: (_) => [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Text(context.l10n.edit),
                                ),
                                PopupMenuItem(
                                  value: 'lock',
                                  child: Text(context.l10n.profileLock),
                                ),
                                if (!profile.isDefault)
                                  PopupMenuItem(
                                    value: 'delete',
                                    child: Text(context.l10n.delete),
                                  ),
                              ],
                            ),
                          ],
                        ),
                        onTap: profile.id == activeId
                            ? null
                            : () async {
                                if (await _unlockProfile(context, profile) &&
                                    context.mounted) {
                                  Navigator.pop(context, profile.id);
                                }
                              },
                        onLongPress: () => _edit(context, profile: profile),
                      ),
                    ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => _edit(context),
                    icon: const Icon(Icons.add_rounded),
                    label: Text(context.l10n.createNewProfile),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: const MyFinBottomNav(selectedIndex: 4),
    );
  }
}

class _ProfileFormResult {
  const _ProfileFormResult({
    required this.name,
    required this.colorValue,
    required this.iconKey,
    this.pin,
    this.biometricEnabled = false,
  });

  final String name;
  final int colorValue;
  final String iconKey;
  final String? pin;
  final bool biometricEnabled;
}

class _PinSetupResult {
  const _PinSetupResult(this.pin, this.biometricEnabled);

  final String pin;
  final bool biometricEnabled;
}
