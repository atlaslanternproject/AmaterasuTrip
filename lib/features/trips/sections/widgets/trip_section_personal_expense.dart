// Spesa PERSONALE collegata a un elemento del viaggio (1.104.2): si ricava
// tra le MIE spese personali quella con origine uguale all'elemento
// (sezione + id), senza scrivere nulla nell'elemento condiviso; quindi la
// vede solo chi l'ha creata. Selettore comune "Collega spesa esistente"
// con spese di gruppo e personali, etichettate. Alloggi e sezioni.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

typedef TripExpenseDoc = QueryDocumentSnapshot<Map<String, dynamic>>;

bool _active(Map<String, dynamic> d) => d['lifecycle'] != 'cancelled';

/// My personal expense created from (or linked to) [section]/[id].
TripExpenseDoc? tripSectionPersonalOf(
  Iterable<TripExpenseDoc> mine,
  String section,
  String id,
) {
  for (final doc in mine) {
    final source = doc.data()['source'];
    if (source is Map &&
        source['section'] == section &&
        source['id'] == id &&
        _active(doc.data())) {
      return doc;
    }
  }
  return null;
}

/// [personal] when I have a personal expense for this item, else [none].
class TripSectionPersonalExpense extends StatelessWidget {
  const TripSectionPersonalExpense({
    super.key,
    required this.api,
    required this.section,
    required this.id,
    required this.personal,
    required this.none,
  });

  final BudgetApi api;

  /// Firestore collection of the item ('stays', 'transports', ...).
  final String section;
  final String id;
  final Widget Function(BuildContext, String expenseId, Map<String, dynamic>)
  personal;
  final Widget none;

  @override
  Widget build(BuildContext context) => StreamBuilder(
    stream: api.privateExpenses(),
    builder: (context, snapshot) {
      final doc = tripSectionPersonalOf(
        snapshot.data?.docs ?? const [],
        section,
        id,
      );
      return doc == null ? none : personal(context, doc.id, doc.data());
    },
  );
}

/// Total of an expense document in its currency ('' when unknown).
String tripExpenseDocAmount(Map<String, dynamic> expense) {
  final total = expense['snapshot'] is Map
      ? (expense['snapshot'] as Map)['total']
      : null;
  if (total is! Map ||
      total['minorUnits'] is! int ||
      total['currency'] is! String) {
    return '';
  }
  return BudgetMoneyFormatter.format(
    total['minorUnits'] as int,
    total['currency'] as String,
  );
}

/// "Collega spesa esistente": my shared and personal expenses, labelled.
/// Returns the chosen ID and whether it is personal.
Future<(String, bool)?> pickTripSectionExpense(
  BuildContext context,
  BudgetApi api, {
  required String keyPrefix,
}) {
  final l10n = AppLocalizations.of(context)!;
  Widget tile(BuildContext dialog, TripExpenseDoc doc, bool personal) =>
      ListTile(
        key: Key('$keyPrefix-pick-${doc.id}'),
        title: Text(doc.data()['title']?.toString() ?? ''),
        subtitle: Text(tripExpenseDocAmount(doc.data())),
        trailing: Chip(
          avatar: Icon(
            personal
                ? Icons.lock_outline_rounded
                : (amaterasuRoundedIconsEnabled
                      ? Icons.groups_rounded
                      : Icons.groups_outlined),
            size: 14,
            color: AmaterasuColors.accentGold,
          ),
          label: Text(
            personal ? l10n.budgetKindPersonal : l10n.budgetKindGroup,
            style: const TextStyle(fontSize: AmaterasuTextSize.label),
          ),
        ),
        onTap: () => Navigator.pop(dialog, (doc.id, personal)),
      );
  return showDialog<(String, bool)>(
    context: context,
    builder: (dialog) => AlertDialog(
      backgroundColor: AmaterasuColors.surfaceCard,
      title: Text(
        l10n.sectionsExpensePickAnyTitle,
        style: const TextStyle(color: AmaterasuColors.textPrimary),
      ),
      content: SizedBox(
        width: 460,
        child: StreamBuilder(
          stream: api.sharedExpenses(),
          builder: (context, shared) => StreamBuilder(
            stream: api.privateExpenses(),
            builder: (context, mine) {
              if (shared.hasError && mine.hasError) {
                return Text(l10n.sectionsExpenseLoadError);
              }
              if (!shared.hasData && !mine.hasData) {
                return const AmaterasuLoader();
              }
              final group = [
                for (final d in shared.data?.docs ?? const <TripExpenseDoc>[])
                  if (_active(d.data())) d,
              ];
              final personal = [
                for (final d in mine.data?.docs ?? const <TripExpenseDoc>[])
                  if (_active(d.data())) d,
              ];
              if (group.isEmpty && personal.isEmpty) {
                return Text(l10n.sectionsExpensePickEmpty);
              }
              return ListView(
                shrinkWrap: true,
                children: [
                  for (final d in group) tile(dialog, d, false),
                  for (final d in personal) tile(dialog, d, true),
                ],
              );
            },
          ),
        ),
      ),
      actions: [
        AmaterasuButton.tertiary(
          onPressed: () => Navigator.pop(dialog),
          label: l10n.sectionsCancel,
        ),
      ],
    ),
  );
}

/// Links a personal expense: only its source changes, in my budget.
Future<void> linkTripSectionPersonalExpense(
  BuildContext context,
  BudgetApi api,
  String expenseId,
  (String, String) source,
) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  try {
    await api.setPrivateExpenseSource(expenseId, source);
    showAmaterasuMessageOn(messenger, l10n.sectionsExpensePersonalLinked);
  } catch (_) {
    showAmaterasuMessageOn(messenger, l10n.sectionsSaveError);
  }
}
