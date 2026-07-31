import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../services/contact_service.dart';
import '../../widgets/common/surface_card.dart';
import '../../widgets/navigation/myfin_back_button.dart';
import '../../widgets/navigation/myfin_bottom_nav.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  final _contactService = ContactService();

  String _category = 'feedback';
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    final user = FirebaseAuth.instance.currentUser;
    _nameController.text = user?.displayName?.trim() ?? '';
    _emailController.text = user?.email?.trim() ?? '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  String _categoryLabel(BuildContext context, String value) {
    return switch (value) {
      'technical' => context.l10n.contactCategoryTechnical,
      'account' => context.l10n.contactCategoryAccount,
      'suggestion' => context.l10n.contactCategorySuggestion,
      _ => context.l10n.contactCategoryFeedback,
    };
  }

  Future<void> _submit() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (_sending || !_formKey.currentState!.validate()) return;
    setState(() => _sending = true);

    try {
      await _contactService.send(
        name: _nameController.text,
        email: _emailController.text,
        category: _categoryLabel(context, _category),
        message: _messageController.text,
      );
      if (!mounted) return;
      _messageController.clear();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.contactSent)));
    } on FirebaseFunctionsException catch (error) {
      if (!mounted) return;
      final message = switch (error.code) {
        'resource-exhausted' => context.l10n.contactRateLimited,
        'not-found' ||
        'failed-precondition' ||
        'unimplemented' => context.l10n.contactServiceUnavailable,
        _ => context.l10n.contactSendFailed,
      };
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.contactSendFailed)));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const MyFinBackButton(),
        title: Text(context.l10n.contactUs),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 36),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            children: [
              Text(
                context.l10n.contactTitle,
                style: const TextStyle(
                  color: Color(0xFF0F172A),
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                context.l10n.contactDescription,
                style: const TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 14,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 22),
              SurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextFormField(
                      controller: _nameController,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.name],
                      maxLength: 100,
                      decoration: InputDecoration(
                        labelText: context.l10n.fullName,
                        prefixIcon: const Icon(Icons.person_outline_rounded),
                        counterText: '',
                      ),
                      validator: (value) {
                        if ((value ?? '').trim().length < 2) {
                          return context.l10n.contactNameRequired;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.email],
                      maxLength: 254,
                      decoration: InputDecoration(
                        labelText: context.l10n.contactReplyEmail,
                        prefixIcon: const Icon(Icons.alternate_email_rounded),
                        counterText: '',
                      ),
                      validator: (value) {
                        final email = (value ?? '').trim();
                        if (!RegExp(
                          r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                        ).hasMatch(email)) {
                          return context.l10n.enterValidEmail;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                      initialValue: _category,
                      decoration: InputDecoration(
                        labelText: context.l10n.contactSubject,
                        prefixIcon: const Icon(Icons.topic_outlined),
                      ),
                      items: [
                        for (final value in const [
                          'feedback',
                          'technical',
                          'account',
                          'suggestion',
                        ])
                          DropdownMenuItem(
                            value: value,
                            child: Text(_categoryLabel(context, value)),
                          ),
                      ],
                      onChanged: _sending
                          ? null
                          : (value) {
                              if (value != null) {
                                setState(() => _category = value);
                              }
                            },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _messageController,
                      minLines: 6,
                      maxLines: 10,
                      maxLength: 5000,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        labelText: context.l10n.contactMessage,
                        alignLabelWithHint: true,
                      ),
                      validator: (value) {
                        if ((value ?? '').trim().length < 10) {
                          return context.l10n.contactMessageRequired;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.shield_outlined,
                          color: Color(0xFF008DB9),
                          size: 19,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            context.l10n.contactPrivacyNote,
                            style: const TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _sending ? null : _submit,
                        icon: _sending
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.send_rounded),
                        label: Text(
                          _sending
                              ? context.l10n.contactSending
                              : context.l10n.contactSend,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const MyFinBottomNav(selectedIndex: 4),
    );
  }
}
