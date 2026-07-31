import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../screens/main_shell.dart';
import '../services/demo_session_service.dart';
import '../utils/no_animation_route.dart';
import 'auth_widgets.dart';
import 'forgot_password_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;
  bool obscurePassword = true;
  bool showVerificationHelp = false;
  String? errorMessage;

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      setState(() => errorMessage = context.l10n.fillEmailAndPassword);
      return;
    }
    setState(() {
      isLoading = true;
      errorMessage = null;
      showVerificationHelp = false;
    });
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      await credential.user?.reload();
      final user = FirebaseAuth.instance.currentUser;
      if (user != null && !user.emailVerified) {
        try {
          await user.sendEmailVerification();
        } on FirebaseAuthException catch (error) {
          if (error.code != 'too-many-requests') rethrow;
        }
        await FirebaseAuth.instance.signOut();
        if (!mounted) return;
        setState(() {
          errorMessage = context.l10n.emailNotVerified;
          showVerificationHelp = true;
        });
        return;
      }
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        noAnimationRoute(builder: (_) => const MainShell()),
        (route) => false,
      );
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      setState(() => errorMessage = _authErrorMessage(error));
    } catch (_) {
      if (!mounted) return;
      setState(() => errorMessage = context.l10n.unexpectedLoginError);
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future<void> startDemo() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });
    try {
      await DemoSessionService.instance.start();
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        noAnimationRoute(builder: (_) => const MainShell()),
        (route) => false,
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => errorMessage = context.l10n.demoStartFailed);
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  String _authErrorMessage(FirebaseAuthException error) {
    switch (error.code) {
      case 'invalid-email':
        return context.l10n.invalidEmail;
      case 'user-disabled':
        return context.l10n.userDisabled;
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return context.l10n.wrongCredentials;
      case 'too-many-requests':
        return context.l10n.tooManyAttempts;
      case 'network-request-failed':
        return context.l10n.networkError;
      default:
        return context.l10n.loginFailed(error.message ?? error.code);
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'MyFin',
      subtitle: context.l10n.loginSubtitle,
      children: [
        TextField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: context.l10n.email,
            prefixIcon: const Icon(Icons.email_outlined),
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: passwordController,
          obscureText: obscurePassword,
          onSubmitted: (_) => isLoading ? null : login(),
          decoration: InputDecoration(
            labelText: context.l10n.password,
            prefixIcon: const Icon(Icons.lock_outline_rounded),
            suffixIcon: IconButton(
              onPressed: () =>
                  setState(() => obscurePassword = !obscurePassword),
              icon: Icon(
                obscurePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
            ),
            border: const OutlineInputBorder(),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: isLoading
                ? null
                : () => Navigator.of(context).push(
                    noAnimationRoute(
                      builder: (_) => ForgotPasswordPage(
                        initialEmail: emailController.text.trim(),
                      ),
                    ),
                  ),
            child: Text(context.l10n.forgotPassword),
          ),
        ),
        if (errorMessage != null) AuthErrorBox(message: errorMessage!),
        if (showVerificationHelp) ...[
          const SizedBox(height: 6),
          Text(
            context.l10n.verificationMayBeDelayed,
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFFBDEFFF), fontSize: 12),
          ),
        ],
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton(
            onPressed: isLoading ? null : login,
            child: isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(context.l10n.login),
          ),
        ),
        const SizedBox(height: 10),
        TextButton(
          onPressed: isLoading
              ? null
              : () => Navigator.of(
                  context,
                ).push(noAnimationRoute(builder: (_) => const RegisterPage())),
          child: Text(context.l10n.registerPrompt),
        ),
        const SizedBox(height: 4),
        OutlinedButton.icon(
          onPressed: isLoading ? null : startDemo,
          icon: const Icon(Icons.explore_outlined),
          label: Text(context.l10n.exploreDemo),
        ),
      ],
    );
  }
}
