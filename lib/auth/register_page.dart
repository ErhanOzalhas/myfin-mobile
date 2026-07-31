import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../services/firestore_service.dart';

import 'auth_widgets.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final passwordAgainController = TextEditingController();

  bool isLoading = false;
  bool isRegistered = false;
  String? errorMessage;
  String? successMessage;

  Future<void> register() async {
    final displayName = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final passwordAgain = passwordAgainController.text;

    if (displayName.length < 2 ||
        email.isEmpty ||
        password.isEmpty ||
        passwordAgain.isEmpty) {
      setState(() {
        errorMessage = context.l10n.fillAllFields;
      });
      return;
    }

    if (password != passwordAgain) {
      setState(() {
        errorMessage = context.l10n.passwordsDoNotMatch;
      });
      return;
    }

    if (password.length < 6) {
      setState(() {
        errorMessage = context.l10n.passwordMinLength;
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
      successMessage = null;
    });

    try {
      final auth = FirebaseAuth.instance;
      final currentUser = auth.currentUser;
      final credential = currentUser?.isAnonymous == true
          ? await currentUser!.linkWithCredential(
              EmailAuthProvider.credential(email: email, password: password),
            )
          : await auth.createUserWithEmailAndPassword(
              email: email,
              password: password,
            );

      final user = credential.user;
      if (user != null) {
        await user.updateDisplayName(displayName);
        try {
          await FirestoreService.instance.createOrUpdateUserProfile(
            email: user.email ?? '',
            displayName: displayName,
          );
        } catch (error) {
          debugPrint('REGISTER PROFILE WRITE ERROR: $error');
        }
        await user.sendEmailVerification();
        await FirebaseAuth.instance.signOut();
      }

      if (mounted) {
        setState(() {
          isRegistered = true;
          successMessage = context.l10n.accountCreated(email);
        });
      }
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = _authErrorMessage(e);
      });
    } catch (_) {
      setState(() {
        errorMessage = context.l10n.unexpectedRegisterError;
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  String _authErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
      case 'credential-already-in-use':
        return context.l10n.emailAlreadyInUse;
      case 'invalid-email':
        return context.l10n.invalidEmail;
      case 'weak-password':
        return context.l10n.weakPassword;
      default:
        return context.l10n.registerFailed(e.message ?? e.code);
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    passwordAgainController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: context.l10n.joinMyFin,
      subtitle: context.l10n.registerSubtitle,
      showBackButton: true,
      children: [
        TextField(
          controller: nameController,
          enabled: !isRegistered,
          keyboardType: TextInputType.name,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: context.l10n.fullName,
            prefixIcon: const Icon(Icons.person_outline_rounded),
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: emailController,
          enabled: !isRegistered,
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
          enabled: !isRegistered,
          obscureText: true,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: context.l10n.password,
            prefixIcon: const Icon(Icons.lock_outline_rounded),
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: passwordAgainController,
          enabled: !isRegistered,
          obscureText: true,
          onSubmitted: (_) => isLoading ? null : register(),
          decoration: InputDecoration(
            labelText: context.l10n.repeatPassword,
            prefixIcon: const Icon(Icons.lock_reset_rounded),
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 14),
        if (errorMessage != null) AuthErrorBox(message: errorMessage!),
        if (successMessage != null) AuthSuccessBox(message: successMessage!),
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton(
            onPressed: isLoading
                ? null
                : isRegistered
                ? () => Navigator.of(context).pop()
                : register,
            child: isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    isRegistered
                        ? context.l10n.backToLogin
                        : context.l10n.register,
                  ),
          ),
        ),
      ],
    );
  }
}
