import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../utils/no_animation_route.dart';
import 'login_page.dart';
import 'register_page.dart';

class DemoConversionPage extends StatelessWidget {
  const DemoConversionPage({super.key, this.showBackButton = false});

  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: showBackButton ? AppBar() : null,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.lock_person_rounded,
                color: Color(0xFF008DB9),
                size: 72,
              ),
              const SizedBox(height: 24),
              Text(
                context.l10n.demoSaveTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                context.l10n.demoSaveDescription,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 15,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).push(
                    noAnimationRoute(builder: (_) => const RegisterPage()),
                  ),
                  child: Text(context.l10n.demoCreateAccount),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.of(
                    context,
                  ).push(noAnimationRoute(builder: (_) => const LoginPage())),
                  child: Text(context.l10n.login),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
