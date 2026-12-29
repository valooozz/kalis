import 'dart:convert';
import 'dart:typed_data';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kalis/l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../providers/core_providers.dart';
import '../../services/user_data_export_service.dart';
import '../../widgets/back_aware_flexible_space_bar.dart';
import 'package:go_router/go_router.dart';

const _privacyPolicyUrl = 'https://valooozz.github.io/privacy-policies/kalis/';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _isExporting = false;

  @override
  Widget build(BuildContext context) {
    final lbl = AppLocalizations.of(context)!;
    final isLinkedToGoogle = ref.watch(isLinkedToGoogleProvider);
    final user =
        ref.watch(authStateProvider).valueOrNull ??
        FirebaseAuth.instance.currentUser;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 120,
            flexibleSpace: BackAwareFlexibleSpaceBar(
              title: Text(lbl.settingsTitle),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              // Section aide
              _SectionHeader(label: lbl.settingsHelpSection),
              _SettingsTile(
                icon: Icons.explore_outlined,
                title: lbl.settingsReplayOnboarding,
                subtitle: lbl.settingsReplayOnboardingSubtitle,
                onTap: () => context.push('/onboarding'),
              ),
              SwitchListTile(
                secondary: Icon(
                  Icons.help_outline,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(lbl.settingsHelpBubbles),
                subtitle: Text(lbl.settingsHelpBubblesSubtitle),
                value: ref.watch(helpBubblesEnabledProvider),
                onChanged: (enabled) {
                  ref
                      .read(helpBubblesEnabledProvider.notifier)
                      .setEnabled(enabled);
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.language,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(lbl.settingsLanguage),
                subtitle: Text(
                  ref.watch(appLocaleProvider).valueOrNull?.languageCode == 'en'
                      ? lbl.languageEnglish
                      : lbl.languageFrench,
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _chooseLanguage(context, ref, lbl),
              ),
              _SettingsTile(
                icon: Icons.privacy_tip_outlined,
                title: lbl.settingsPrivacyPolicy,
                subtitle: lbl.settingsPrivacyPolicySubtitle,
                onTap: () => launchUrl(
                  Uri.parse(_privacyPolicyUrl),
                  mode: LaunchMode.externalApplication,
                ),
              ),

              // Section compte
              _SectionHeader(label: lbl.settingsAccountSection),
              _SettingsTile(
                icon: Icons.archive_outlined,
                title: lbl.archivedFiguresTitle,
                subtitle: lbl.archivedFiguresSubtitle,
                onTap: () => context.push('/archived-figures'),
              ),
              ListTile(
                leading: Icon(
                  Icons.download_outlined,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(lbl.settingsExportData),
                subtitle: Text(lbl.settingsExportDataSubtitle),
                trailing: _isExporting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.chevron_right),
                onTap: _isExporting ? null : () => _exportUserData(user, lbl),
              ),
              _SettingsTile(
                icon: Icons.delete_outline,
                title: lbl.settingsDeleteAccount,
                subtitle: lbl.settingsDeleteAccountSubtitle,
                onTap: () => _requestAccountDeletion(context, user, lbl),
              ),
              if (!isLinkedToGoogle)
                _SettingsTile(
                  icon: Icons.account_circle,
                  title: lbl.settingsLinkGoogle,
                  subtitle: lbl.settingsLinkGoogleSubtitle,
                  onTap: () => _linkGoogle(context, ref, lbl),
                )
              else
                _SettingsTile(
                  icon: Icons.check_circle,
                  title: lbl.settingsLinkedGoogle,
                  subtitle:
                      ref.watch(authStateProvider).valueOrNull?.email ?? '',
                  iconColor: Colors.green,
                  onTap: null,
                ),
            ]),
          ),
        ],
      ),
    );
  }

  Future<void> _exportUserData(User? user, AppLocalizations lbl) async {
    final userId = user?.uid;
    if (userId == null || userId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(lbl.settingsExportDataUnavailable)),
      );
      return;
    }

    setState(() => _isExporting = true);
    try {
      final data = await UserDataExportService(
        firestore: ref.read(firestoreProvider),
      ).exportUserData(userId);
      final jsonBytes = Uint8List.fromList(
        utf8.encode(const JsonEncoder.withIndent('  ').convert(data)),
      );
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile.fromData(jsonBytes, mimeType: 'application/json')],
          fileNameOverrides: [
            'kalis-data-${DateTime.now().millisecondsSinceEpoch}.json',
          ],
          subject: lbl.settingsExportData,
        ),
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(lbl.settingsExportDataError)));
      }
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  Future<void> _requestAccountDeletion(
    BuildContext context,
    User? user,
    AppLocalizations lbl,
  ) async {
    final uid = user?.uid;
    if (uid == null || uid.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(lbl.settingsDeleteAccountUnavailable)),
      );
      return;
    }

    final email = user?.email;
    final body = email == null || email.isEmpty
        ? lbl.settingsDeleteAccountEmailBodyWithoutEmail(uid)
        : lbl.settingsDeleteAccountEmailBodyWithEmail(uid, email);
    final uri = Uri.parse(
      'mailto:valentin.yvre@gmail.com'
      '?subject=${Uri.encodeComponent(lbl.settingsDeleteAccountEmailSubject)}'
      '&body=${Uri.encodeComponent(body)}',
    );

    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(lbl.settingsDeleteAccountMailUnavailable)),
      );
    }
  }

  Future<void> _chooseLanguage(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations lbl,
  ) async {
    final currentLocale = ref.read(appLocaleProvider).valueOrNull;
    final selectedLocale = await showDialog<Locale>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(lbl.settingsLanguage),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, const Locale('fr')),
            child: _LanguageOption(
              label: lbl.languageFrench,
              selected: currentLocale?.languageCode == 'fr',
            ),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, const Locale('en')),
            child: _LanguageOption(
              label: lbl.languageEnglish,
              selected: currentLocale?.languageCode == 'en',
            ),
          ),
        ],
      ),
    );

    if (selectedLocale != null) {
      await ref.read(appLocaleProvider.notifier).setLocale(selectedLocale);
    }
  }

  Future<void> _linkGoogle(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations lbl,
  ) async {
    try {
      final googleSignIn = ref.read(googleSignInProvider);
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) return;

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Liaison du compte anonyme au compte Google
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw FirebaseAuthException(code: 'no-current-user');
      }
      await user.linkWithCredential(credential);

      // Forcer le rechargement pour mettre à jour les providers
      await FirebaseAuth.instance.currentUser?.reload();
      ref.invalidate(isLinkedToGoogleProvider);

      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(lbl.settingsLinkGoogleSuccess)));
      }
    } on FirebaseAuthException catch (e) {
      if (context.mounted) {
        // Si le compte Google est déjà lié à un autre compte Firebase
        if (e.code == 'credential-already-in-use') {
          _showAlreadyLinkedDialog(context, ref, e.credential!, lbl);
        } else {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(lbl.settingsLinkGoogleError)));
        }
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(lbl.settingsLinkGoogleError)));
      }
    }
  }

  Future<void> _showAlreadyLinkedDialog(
    BuildContext context,
    WidgetRef ref,
    AuthCredential credential,
    AppLocalizations lbl,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        var isSigningIn = false;

        return StatefulBuilder(
          builder: (dialogContext, setDialogState) => AlertDialog(
            title: Text(lbl.settingsAlreadyLinkedTitle),
            content: Text(lbl.settingsAlreadyLinkedContent),
            actions: [
              TextButton(
                onPressed: isSigningIn
                    ? null
                    : () => Navigator.of(dialogContext).pop(),
                child: Text(lbl.buttonCancel),
              ),
              FilledButton(
                onPressed: isSigningIn
                    ? null
                    : () async {
                        setDialogState(() => isSigningIn = true);
                        try {
                          await FirebaseAuth.instance.signInWithCredential(
                            credential,
                          );
                          if (dialogContext.mounted) {
                            Navigator.of(dialogContext).pop();
                          }
                        } catch (_) {
                          if (dialogContext.mounted) {
                            setDialogState(() => isSigningIn = false);
                          }
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(lbl.settingsLinkGoogleError),
                              ),
                            );
                          }
                        }
                      },
                child: isSigningIn
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(lbl.buttonConfirm),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(
        selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
      ),
      const SizedBox(width: 12),
      Text(label),
    ],
  );
}

class _SectionHeader extends StatelessWidget {
  final String label;

  const _SectionHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
      child: Text(
        label,
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final Color? iconColor;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon, color: iconColor ?? theme.colorScheme.primary),
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: onTap,
      trailing: onTap != null ? const Icon(Icons.chevron_right) : null,
    );
  }
}
