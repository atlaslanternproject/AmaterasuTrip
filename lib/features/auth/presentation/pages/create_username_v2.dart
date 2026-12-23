// "Crea username" come la tavola CreaUsername (amaterasuAuthV2Enabled):
// "Come ti chiamiamo?", da 3 a 20 lettere e numeri, "Disponibile ✓" dopo
// una pausa nella scrittura (una lettura dell'indice usernames), Hikari
// che si presenta e "Inizia". Il salvataggio è lo stesso di oggi.

part of 'create_username_page.dart';

final RegExp _usernameFormat = RegExp(r'^[A-Za-z0-9]{3,20}$');

extension _CreateUsernameV2 on _CreateUsernamePageState {
  bool get _validFormat =>
      _usernameFormat.hasMatch(usernameController.text.trim());

  void _onChangedV2(String value) {
    _debounce?.cancel();
    _set(() {
      error = null;
      _available = null;
    });
    if (!_validFormat) return;
    final asked = value.trim();
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      try {
        final free = await ref
            .read(userRepositoryProvider)
            .isUsernameAvailable(asked);
        if (mounted && usernameController.text.trim() == asked) {
          _set(() => _available = free);
        }
      } catch (_) {
        // Senza risposta resta la verifica al salvataggio.
      }
    });
  }

  Widget _v2(AppLocalizations l10n) {
    final status = switch (_available) {
      true => '${l10n.createUsernameAvailable} · ',
      false => '${l10n.createUsernameTaken} · ',
      null => '',
    };
    return Scaffold(
      backgroundColor: AmaterasuColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: AmaterasuPageFrame(
            kind: AmaterasuPageKind.form,
            child: Column(
              children: [
                const SizedBox(height: AmaterasuSpacing.lg),
                AmaterasuLogo.mark(),
                const SizedBox(height: AmaterasuSpacing.lg),
                AuthFormLayout(
                  title: l10n.createUsernameAsk,
                  subtitle: l10n.createUsernameOnlyThis,
                  children: [
                    TextField(
                      key: const Key('create-username-field'),
                      controller: usernameController,
                      onChanged: _onChangedV2,
                      maxLength: 20,
                      decoration: InputDecoration(
                        labelText: l10n.createUsernameLabel,
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        helperText: '$status${l10n.createUsernameRules}',
                        errorText: error,
                        counterText: '',
                      ),
                    ),
                    const SizedBox(height: AmaterasuSpacing.lg),
                    AmaterasuHikariNote(
                      text: l10n.createUsernameHikari,
                      mood: HikariMoods.welcome,
                    ),
                    const SizedBox(height: AmaterasuSpacing.lg),
                    AmaterasuButton.primary(
                      key: const Key('create-username-start'),
                      label: l10n.createUsernameStart,
                      onPressed: loading || !_validFormat || _available == false
                          ? null
                          : () => _submit(l10n),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
