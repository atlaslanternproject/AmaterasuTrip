// Campo password nello stile dell'app, con il bottone per mostrare/nascondere.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../../theme/amaterasu_colors.dart';
import '../../theme/amaterasu_radius.dart';

class AmaterasuPasswordField extends StatefulWidget {
  /// What the field holds, for password managers (e.g. AutofillHints.email).
  final Iterable<String>? autofillHints;

  /// The Enter key: next field or done; [onSubmitted] runs on Enter.
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final TextEditingController? controller;
  final String hintText;
  const AmaterasuPasswordField({
    super.key,
    this.controller,
    required this.hintText,
    this.autofillHints,
    this.textInputAction,
    this.onSubmitted,
  });
  @override
  State<AmaterasuPasswordField> createState() => _AmaterasuPasswordFieldState();
}

class _AmaterasuPasswordFieldState extends State<AmaterasuPasswordField> {
  bool _obscure = true;
  @override
  Widget build(BuildContext context) {
    return TextField(
      autofillHints: widget.autofillHints,
      textInputAction: widget.textInputAction,
      onSubmitted: widget.onSubmitted,
      controller: widget.controller,
      obscureText: _obscure,
      style: const TextStyle(color: AmaterasuColors.white),
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: AmaterasuColors.white54),
        prefixIcon: const Icon(
          (amaterasuRoundedIconsEnabled
              ? Icons.lock_rounded
              : Icons.lock_outline),
          color: AmaterasuColors.white54,
        ),
        suffixIcon: IconButton(
          tooltip: _obscure
              ? AppLocalizations.of(context)!.uiShowPassword
              : AppLocalizations.of(context)!.uiHidePassword,
          onPressed: () {
            setState(() {
              _obscure = !_obscure;
            });
          },
          icon: Icon(
            _obscure
                ? (amaterasuRoundedIconsEnabled
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_off)
                : (amaterasuRoundedIconsEnabled
                      ? Icons.visibility_rounded
                      : Icons.visibility),
            color: AmaterasuColors.white54,
          ),
        ),
        filled: true,
        fillColor: AmaterasuColors.card,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AmaterasuRadius.md),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AmaterasuRadius.md),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AmaterasuRadius.md),
          borderSide: const BorderSide(
            color: AmaterasuColors.primary,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}
