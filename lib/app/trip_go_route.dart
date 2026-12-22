// Pagina di una sezione del viaggio nel router (decimo giro): go_router
// riusa la stessa pagina quando cambia solo il viaggio nell'indirizzo, e
// una pagina che ricorda il viaggio di prima mostrava i suoi numeri. Con
// l'interruttore la pagina ha la chiave del viaggio e riparte da zero.

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

GoRoute tripGoRoute({
  required String path,
  required GoRouterWidgetBuilder builder,
}) => GoRoute(
  path: path,
  builder: amaterasuCambioViaggioEnabled
      ? (context, state) => KeyedSubtree(
          key: ValueKey('trip-page-${state.pathParameters['tripId']}'),
          child: builder(context, state),
        )
      : builder,
);
