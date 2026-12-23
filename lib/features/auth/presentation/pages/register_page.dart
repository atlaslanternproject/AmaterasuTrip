// Pagina di registrazione: sfondo, intestazione e card di registrazione.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_frame.dart';
import '../../../../core/widgets/layout/amaterasu_background.dart';
import '../../../../core/widgets/layout/amaterasu_hero.dart';
import '../widgets/register_card.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key, this.returnTo});

  final String? returnTo;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AmaterasuBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: AmaterasuPageFrame(
                      kind: AmaterasuPageKind.form,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const AmaterasuHero(),
                          const SizedBox(height: AmaterasuSpacing.sm2),
                          RegisterCard(returnTo: returnTo),
                          const SizedBox(height: AmaterasuSpacing.legacy40),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
