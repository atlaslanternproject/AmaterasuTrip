// Campo di testo nello stile dell'app.

import 'package:flutter/material.dart';
import '../../theme/amaterasu_colors.dart';
import '../../theme/amaterasu_radius.dart';

class AmaterasuTextField extends StatelessWidget {
  /// What the field holds, for password managers (e.g. AutofillHints.email).
  final Iterable<String>? autofillHints;

  /// The Enter key: next field or done; [onSubmitted] runs on Enter.
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final TextEditingController? controller;
  final String hintText;
  final IconData? prefixIcon;
  final TextInputType keyboardType;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  const AmaterasuTextField({
    super.key,
    this.controller,
    required this.hintText,
    this.autofillHints,
    this.textInputAction,
    this.onSubmitted,
    this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.enabled = true,
    this.onChanged,
  });
  @override
  Widget build(BuildContext context) {
    return TextField(
      autofillHints: autofillHints,
      textInputAction: textInputAction,
      onSubmitted: onSubmitted,
      controller: controller,
      keyboardType: keyboardType,
      enabled: enabled,
      onChanged: onChanged,
      style: const TextStyle(color: AmaterasuColors.white),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: AmaterasuColors.white54),
        prefixIcon: prefixIcon == null
            ? null
            : Icon(prefixIcon, color: AmaterasuColors.white54),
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
