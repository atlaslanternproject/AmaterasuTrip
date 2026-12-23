// Viaggiatori: sezioni e righe delle informazioni, card dei messaggi
// (parte di trip_travellers_settings_page.dart).

part of 'trip_travellers_settings_page.dart';

class _InfoSection extends StatelessWidget {
  const _InfoSection({required this.title, required this.rows});

  final String title;
  final List<_InfoRowData> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      decoration: BoxDecoration(
        color: _surfaceRaisedColor,
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
        border: Border.all(color: _borderColor.withValues(alpha: 0.55)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: _titleColor,
              fontSize: AmaterasuTextSize.body,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.sm2),
          for (var index = 0; index < rows.length; index++) ...[
            _InfoRow(data: rows[index]),
            if (index != rows.length - 1) const Divider(height: 20),
          ],
        ],
      ),
    );
  }
}

class _InfoRowData {
  const _InfoRowData({required this.label, required this.value});

  final String label;
  final String value;
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.data});

  final _InfoRowData data;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Text(
            data.label,
            style: const TextStyle(
              color: _secondaryTextColor,
              fontSize: AmaterasuTextSize.label,
            ),
          ),
        ),
        const SizedBox(width: AmaterasuSpacing.sm2),
        Expanded(
          flex: 5,
          child: Text(
            data.value,
            textAlign: TextAlign.right,
            style: const TextStyle(
              color: _titleColor,
              fontSize: AmaterasuTextSize.bodySmall,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }
}

class _MessageCard extends StatelessWidget {
  const _MessageCard({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AmaterasuSpacing.legacy20),
      decoration: BoxDecoration(
        color: _surfaceColor,
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
        border: Border.all(color: _borderColor.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          Icon(icon, color: _secondaryTextColor),
          const SizedBox(width: AmaterasuSpacing.sm2),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: _secondaryTextColor,
                fontSize: AmaterasuTextSize.bodySmall,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
