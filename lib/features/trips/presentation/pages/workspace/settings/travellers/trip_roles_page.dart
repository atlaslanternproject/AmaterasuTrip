// Pagina "Ruoli e privilegi" (giro 11, G, 2.1.0; tavola RuoliPrivilegi):
// cosa può fare ognuno nel viaggio, letto dalla tabella unica dei
// permessi (la stessa di regole e functions). Si apre da Viaggiatori.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_frame.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_note.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

String _actionName(AppLocalizations l10n, TripAction a) => switch (a) {
  TripAction.view => l10n.tripRolesActView,
  TripAction.addEdit => l10n.tripRolesActAddEdit,
  TripAction.deleteOwn => l10n.tripRolesActDeleteOwn,
  TripAction.deleteOthers => l10n.tripRolesActDeleteOthers,
  TripAction.addExpense => l10n.tripRolesActAddExpense,
  TripAction.decideExpenseChanges => l10n.tripRolesActDecide,
  TripAction.invite => l10n.tripRolesActInvite,
  TripAction.changeRoles => l10n.tripRolesActRoles,
  TripAction.tripSettings => l10n.tripRolesActSettings,
  TripAction.closeDeleteTrip => l10n.tripRolesActClose,
  TripAction.exportReport => l10n.tripRolesActExport,
};

class TripRolesPage extends StatelessWidget {
  const TripRolesPage({super.key});

  static const _roles = [TripRole.owner, TripRole.traveler, TripRole.viewer];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const head = TextStyle(
      color: AmaterasuColors.textPrimary,
      fontSize: AmaterasuTextSize.label,
      fontWeight: FontWeight.w700,
    );
    Widget cell(Widget child) => Padding(
      padding: const EdgeInsets.symmetric(vertical: AmaterasuSpacing.sm),
      child: child,
    );
    final names = {
      TripRole.owner: l10n.tripRolesOrganizer,
      TripRole.traveler: l10n.tripRolesEditor,
      TripRole.viewer: l10n.tripRolesViewer,
    };
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tripRolesTitle)),
      body: AmaterasuPageFrame(
        kind: AmaterasuPageKind.list,
        child: ListView(
          key: const Key('trip-roles'),
          padding: const EdgeInsets.all(AmaterasuSpacing.md),
          children: [
            Text(
              l10n.tripRolesSubtitle,
              style: const TextStyle(color: AmaterasuColors.textSecondary),
            ),
            const SizedBox(height: AmaterasuSpacing.md),
            Table(
              columnWidths: const {0: FlexColumnWidth(3)},
              defaultColumnWidth: const FlexColumnWidth(),
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              border: const TableBorder(
                horizontalInside: BorderSide(color: AmaterasuColors.borderWarm),
              ),
              children: [
                TableRow(
                  children: [
                    const SizedBox.shrink(),
                    for (final r in _roles)
                      cell(
                        Text(
                          names[r]!,
                          textAlign: TextAlign.center,
                          style: head,
                        ),
                      ),
                  ],
                ),
                for (final a in TripAction.values)
                  TableRow(
                    key: ValueKey('trip-roles-${a.name}'),
                    children: [
                      cell(
                        Text(
                          _actionName(l10n, a),
                          style: const TextStyle(
                            color: AmaterasuColors.textCream,
                          ),
                        ),
                      ),
                      for (final r in _roles)
                        tripPermissionTable[a]!.contains(r)
                            ? Icon(
                                Icons.check_rounded,
                                semanticLabel: l10n.tripRolesYes,
                                color: AmaterasuColors.accentSettings,
                              )
                            : Text(
                                '—',
                                semanticsLabel: l10n.tripRolesNo,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: AmaterasuColors.textMuted,
                                ),
                              ),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: AmaterasuSpacing.lg),
            AmaterasuHikariNote(text: l10n.tripRolesOneOrganizer),
          ],
        ),
      ),
    );
  }
}
