// Modifica del proprio profilo organizzativo nel viaggio.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/features/trips/models/trip_member.dart';
import 'package:amaterasutrip/features/trips/models/trip_organizational_profile.dart';
import 'package:amaterasutrip/features/trips/providers/trip_member_provider.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_dialog_frame.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';

class TripTravellerProfileEditPage extends ConsumerStatefulWidget {
  const TripTravellerProfileEditPage({super.key, required this.tripId});

  final String tripId;

  @override
  ConsumerState<TripTravellerProfileEditPage> createState() =>
      _TripTravellerProfileEditPageState();
}

class _TripTravellerProfileEditPageState
    extends ConsumerState<TripTravellerProfileEditPage> {
  static const _background = amaterasuSpacesV2Enabled
      ? AmaterasuColors.background
      : AmaterasuLegacySurfaces.cFF120E0B;
  static const _surface = AmaterasuLegacySurfaces.cFF211812;
  static const _cream = AmaterasuLegacyTones.cFFF4E7D3;
  static const _muted = AmaterasuLegacyTones.cFFCDBDA8;
  static const _gold = AmaterasuLegacyTones.cFFD6A34A;
  static const _vermilion = AmaterasuLegacyTones.cFFB9432F;

  bool? _internet;
  bool? _checked;
  bool? _cabin;

  bool _initialized = false;
  bool _dirty = false;
  bool _saving = false;

  bool get _complete => _internet != null && _checked != null && _cabin != null;

  void _load(TripMember member) {
    if (_initialized) return;

    final profile = member.organizationalProfile;

    _internet = profile?.hasEsimOrInternet;
    _checked = profile?.hasCheckedBaggage;
    _cabin = profile?.hasCabinBaggage10Kg;

    _initialized = true;
  }

  void _changeInternet(bool value) {
    setState(() {
      _internet = value;
      _dirty = true;
    });
  }

  void _changeChecked(bool value) {
    setState(() {
      _checked = value;
      _dirty = true;
    });
  }

  void _changeCabin(bool value) {
    setState(() {
      _cabin = value;
      _dirty = true;
    });
  }

  Future<bool> _save() async {
    if (!_complete || _saving) return false;

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return false;

    setState(() => _saving = true);

    try {
      final profile = TripOrganizationalProfile(
        hasEsimOrInternet: _internet,
        hasCheckedBaggage: _checked,
        hasCabinBaggage10Kg: _cabin,
      );

      await ref
          .read(tripMemberRepositoryProvider)
          .saveMyOrganizationalProfile(tripId: widget.tripId, profile: profile);

      ref.invalidate(tripMembersProvider(widget.tripId));

      if (!mounted) return false;

      setState(() => _dirty = false);
      return true;
    } catch (error) {
      if (mounted) {
        showAmaterasuMessage(
          context,
          AppLocalizations.of(context)!.tripTravellerQuizSaveError,
        );
      }
      return false;
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<bool> _confirmDiscard() async {
    if (!_dirty) return true;

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AmaterasuDialogFrame(
        mood: HikariMoods.form,
        title: Text(
          AppLocalizations.of(context)!.tripTravellerQuizUnsavedTitle,
        ),
        content: Text(
          AppLocalizations.of(context)!.tripTravellerQuizUnsavedBody,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(AppLocalizations.of(context)!.tripTravellerQuizStay),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(AppLocalizations.of(context)!.tripTravellerQuizLeave),
          ),
        ],
      ),
    );

    return result == true;
  }

  Future<void> _back() async {
    if (_saving) return;

    if (await _confirmDiscard() && mounted) {
      context.pop();
    }
  }

  Future<void> _saveAndExit() async {
    if (await _save() && mounted) {
      context.pop();
    }
  }

  Widget _question({
    required String title,
    required bool? value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(AmaterasuSpacing.legacy20),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
        border: Border.all(color: _gold.withValues(alpha: 0.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: _cream,
              fontSize: AmaterasuTextSize.legacy16,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.md),
          SegmentedButton<bool>(
            showSelectedIcon: false,
            emptySelectionAllowed: true,
            selected: value == null ? <bool>{} : <bool>{value},
            segments: [
              ButtonSegment<bool>(
                value: true,
                label: Text(AppLocalizations.of(context)!.tripTravellerQuizYes),
                icon: const Icon(Icons.check_rounded),
              ),
              ButtonSegment<bool>(
                value: false,
                label: Text(AppLocalizations.of(context)!.tripTravellerQuizNo),
                icon: const Icon(Icons.close_rounded),
              ),
            ],
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.resolveWith((states) {
                return states.contains(WidgetState.selected)
                    ? _vermilion
                    : AmaterasuLegacySurfaces.cFF30231B;
              }),
              foregroundColor: const WidgetStatePropertyAll(_cream),
            ),
            onSelectionChanged: _saving
                ? null
                : (selection) {
                    if (selection.isNotEmpty) {
                      onChanged(selection.first);
                    }
                  },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final members = ref.watch(tripMembersProvider(widget.tripId));
    final uid = FirebaseAuth.instance.currentUser?.uid;

    return PopScope(
      canPop: !_dirty && !_saving,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !_saving) {
          _back();
        }
      },
      child: Scaffold(
        backgroundColor: _background,
        appBar: AppBar(
          backgroundColor: _background,
          foregroundColor: _cream,
          leading: IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: _saving ? null : _back,
            icon: const Icon(Icons.arrow_back_rounded),
          ),
          title: Text(AppLocalizations.of(context)!.tripTravellerQuizTitle),
        ),
        body: members.when(
          loading: () => const Center(child: AmaterasuLoader()),
          error: (error, stack) => Center(
            child: Padding(
              padding: const EdgeInsets.all(AmaterasuSpacing.lg),
              child: Text(
                AppLocalizations.of(context)!.tripTravellerQuizLoadError,
                style: const TextStyle(color: _cream),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          data: (items) {
            TripMember? me;

            for (final item in items) {
              if (item.uid == uid) {
                me = item;
                break;
              }
            }

            if (me == null) {
              return Center(
                child: Text(
                  AppLocalizations.of(context)!.tripTravellerQuizNotMember,
                  style: const TextStyle(color: _cream),
                ),
              );
            }

            _load(me);

            return SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AmaterasuLayout.questionnaireMaxWidth,
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(
                      AmaterasuSpacing.legacy20,
                      AmaterasuSpacing.md,
                      AmaterasuSpacing.legacy20,
                      AmaterasuSpacing.legacy40,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(AmaterasuSpacing.lg),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              AmaterasuRadius.lg,
                            ),
                            gradient: const LinearGradient(
                              colors: [
                                AmaterasuLegacyTones.cFF70261D,
                                AmaterasuLegacySurfaces.cFF302018,
                              ],
                            ),
                            border: Border.all(
                              color: _gold.withValues(alpha: 0.5),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                (amaterasuRoundedIconsEnabled
                                    ? Icons.wb_sunny_rounded
                                    : Icons.wb_sunny_outlined),
                                color: _gold,
                                size: 34,
                              ),
                              const SizedBox(height: AmaterasuSpacing.md),
                              Text(
                                AppLocalizations.of(
                                  context,
                                )!.tripTravellerQuizHeading,
                                style: const TextStyle(
                                  color: _cream,
                                  fontSize: AmaterasuTextSize.legacy26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: AmaterasuSpacing.legacy10),
                              Text(
                                AppLocalizations.of(
                                  context,
                                )!.tripTravellerQuizIntro,
                                style: const TextStyle(
                                  color: _muted,
                                  fontSize: AmaterasuTextSize.body,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AmaterasuSpacing.lg),
                        _question(
                          title: AppLocalizations.of(
                            context,
                          )!.tripTravellerQuizQuestionInternet,
                          value: _internet,
                          onChanged: _changeInternet,
                        ),
                        const SizedBox(height: AmaterasuSpacing.legacy14),
                        _question(
                          title: AppLocalizations.of(
                            context,
                          )!.tripTravellerQuizQuestionChecked,
                          value: _checked,
                          onChanged: _changeChecked,
                        ),
                        const SizedBox(height: AmaterasuSpacing.legacy14),
                        _question(
                          title: AppLocalizations.of(
                            context,
                          )!.tripTravellerQuizQuestionCabin,
                          value: _cabin,
                          onChanged: _changeCabin,
                        ),
                        const SizedBox(height: AmaterasuSpacing.lg),
                        FilledButton.icon(
                          onPressed: _complete && !_saving
                              ? _saveAndExit
                              : null,
                          icon: _saving
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: AmaterasuLoader(),
                                )
                              : const Icon(
                                  (amaterasuRoundedIconsEnabled
                                      ? Icons.save_rounded
                                      : Icons.save_outlined),
                                ),
                          label: Text(
                            _saving
                                ? AppLocalizations.of(
                                    context,
                                  )!.tripTravellerQuizSaving
                                : AppLocalizations.of(
                                    context,
                                  )!.tripTravellerQuizSave,
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: _vermilion,
                            foregroundColor: _cream,
                            padding: const EdgeInsets.symmetric(
                              vertical: AmaterasuSpacing.legacy17,
                            ),
                          ),
                        ),
                        const SizedBox(height: AmaterasuSpacing.sm),
                        TextButton(
                          onPressed: _saving ? null : _back,
                          child: Text(
                            AppLocalizations.of(context)!.tripTravellerQuizBack,
                            style: const TextStyle(color: _muted),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
