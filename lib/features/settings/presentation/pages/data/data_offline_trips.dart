// Dati offline (blocco F): spazio occupato, una riga per viaggio con
// "Scarica per usarlo senza rete" / "Togli dal dispositivo" e cosa non
// funziona senza rete. Solo consultazione; parte di data_storage_page.

part of 'data_storage_page.dart';

/// "1,2 MB" / "850 KB" in the reader's language.
String dataOfflineSize(int bytes, String locale) {
  final f = NumberFormat('#,##0.#', locale);
  if (bytes < 1024 * 1024) return '${f.format(bytes / 1024)} KB';
  return '${f.format(bytes / (1024 * 1024))} MB';
}

class DataOfflineTrips extends ConsumerStatefulWidget {
  const DataOfflineTrips({super.key, this.inGroup = false});

  /// In the one-page "Dati e offline" the page writes the group title and
  /// the space used comes after the trips.
  final bool inGroup;

  @override
  ConsumerState<DataOfflineTrips> createState() => _DataOfflineTripsState();
}

class _DataOfflineTripsState extends ConsumerState<DataOfflineTrips> {
  Map<String, OfflineTrip> _saved = const {};
  int? _used;
  String? _busy;

  OfflineTripsActions get _actions => ref.read(offlineTripsActionsProvider);

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final saved = await _actions.load();
    final used = await _actions.storageUsed();
    if (!mounted) return;
    setState(() {
      _saved = saved;
      _used = used;
    });
  }

  Future<void> _download(Trip trip, AppLocalizations l10n) async {
    setState(() => _busy = trip.id);
    try {
      await _actions.download(trip.id);
      if (mounted) {
        showAmaterasuMessage(context, l10n.dataOfflineDone(trip.name));
      }
    } catch (_) {
      if (mounted) showAmaterasuMessage(context, l10n.dataOfflineFailed);
    }
    if (mounted) setState(() => _busy = null);
    await _refresh();
  }

  Future<void> _remove(Trip trip, AppLocalizations l10n) async {
    final ok = await confirmAmaterasuAction(
      context,
      title: l10n.dataOfflineRemoveTitle,
      body: l10n.dataOfflineRemoveBody,
      confirmLabel: l10n.dataOfflineRemove,
      keyPrefix: 'offline-remove',
    );
    if (ok) await _actions.remove(trip.id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final trips = ref.watch(userTripsProvider).asData?.value ?? const [];
    final used = _used;
    final space = _StorageItem(
      key: const Key('data-offline-space'),
      icon: Icons.sd_storage_rounded,
      title: l10n.dataOfflineSpace,
      subtitle: used == null
          ? l10n.dataOfflineSpaceUnknown
          : l10n.dataOfflineSpaceValue(dataOfflineSize(used, locale)),
      enabled: true,
    );
    if (widget.inGroup) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final trip in trips) ...[
            _tripRow(trip, l10n, locale),
            const SizedBox(height: AmaterasuSpacing.sm),
          ],
          space,
          const SizedBox(height: AmaterasuSpacing.sm),
          _limits(l10n),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AmaterasuSpacing.sm),
        space,
        const SizedBox(height: AmaterasuSpacing.md),
        AmaterasuGroupLabel(l10n.dataOfflineTrips),
        for (final trip in trips) ...[
          _tripRow(trip, l10n, locale),
          const SizedBox(height: AmaterasuSpacing.sm),
        ],
        _limits(l10n),
      ],
    );
  }

  Widget _limits(AppLocalizations l10n) => Text(
    l10n.dataOfflineLimits,
    key: const Key('data-offline-limits'),
    style: const TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.label,
      height: 1.3,
    ),
  );

  Widget _tripRow(Trip trip, AppLocalizations l10n, String locale) {
    final saved = _saved[trip.id];
    final busy = _busy == trip.id;
    final label = saved == null
        ? l10n.dataOfflineDownload
        : l10n.dataOfflineRemove;
    VoidCallback? act() => _busy != null
        ? null
        : () => saved == null ? _download(trip, l10n) : _remove(trip, l10n);
    return _StorageItem(
      key: Key('data-offline-trip-${trip.id}'),
      icon: saved == null ? Icons.cloud_rounded : Icons.offline_pin_rounded,
      title: trip.name,
      subtitle: saved == null
          ? l10n.dataOfflineNotDownloaded
          : l10n.dataOfflineDownloaded(
              dataOfflineSize(saved.bytes, locale),
              AmaterasuDates.day(context, saved.at),
            ),
      enabled: true,
      onTap: act(),
      trailing: busy
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : IconButton(
              key: Key('data-offline-action-${trip.id}'),
              tooltip: label,
              onPressed: act(),
              icon: Icon(
                saved == null
                    ? Icons.download_rounded
                    : Icons.delete_outline_rounded,
                color: AmaterasuColors.accentSettings,
              ),
            ),
    );
  }
}
