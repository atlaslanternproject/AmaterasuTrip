// Tutte le rotte dell'app (GoRouter): accesso, home, viaggi, workspace
// del viaggio, impostazioni e inviti, con i controlli di accesso.

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/checklists/trip_checklist_detail_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/checklists/trip_checklists_page.dart';
import 'package:amaterasutrip/features/auth/presentation/pages/auth_gate.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:amaterasutrip/app/trip_go_route.dart';

import 'package:amaterasutrip/core/changelog/amaterasu_whats_new_gate.dart';
import '../core/config/amaterasu_flags.dart';
import '../core/navigation/invite_auth_return.dart';
import '../core/navigation/auth_route_guard.dart';
import 'package:amaterasutrip/features/home/presentation/pages/home_page.dart';
import '../core/widgets/navigation/amaterasu_global_shell.dart';

import '../features/auth/presentation/pages/register_page.dart';
import '../features/auth/presentation/pages/verify_email_page.dart';
import '../features/auth/presentation/pages/create_username_page.dart';
import '../features/auth/presentation/pages/google_auth.dart';

import '../features/trips/presentation/pages/trips_page.dart';
import '../features/trips/presentation/pages/create_trip/create_trip_page.dart';
import '../features/trips/presentation/pages/invite/trip_invite_page.dart';
import '../features/trips/presentation/pages/invite/trip_readable_invite_page.dart';
import '../features/trips/presentation/pages/view/trip_view_page.dart';
import '../features/trips/presentation/pages/workspace/settings/travellers/links/trip_readable_links_page.dart';

import '../features/trips/presentation/pages/workspace/overview/trip_overview_page.dart';
import '../features/trips/presentation/pages/workspace/itinerary/trip_itinerary_page.dart';
import '../features/trips/presentation/pages/workspace/bucket_list/trip_bucket_list_page.dart';
import '../features/trips/presentation/pages/workspace/more/trip_more_page.dart';
import '../features/trips/presentation/pages/workspace/widgets/trip_workspace_shell.dart';

import '../features/trips/presentation/pages/workspace/map/trip_map_page.dart';
import '../features/trips/presentation/pages/workspace/expenses/trip_expenses_page.dart';

import '../features/trips/presentation/pages/workspace/more/restaurants/trip_restaurants_page.dart';
import '../features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart';
import '../features/trips/presentation/pages/workspace/more/shopping/trip_shopping_page.dart';
import '../features/trips/presentation/pages/workspace/more/transport/trip_transport_page.dart';
import '../features/trips/presentation/pages/workspace/more/bookings/trip_bookings_page.dart';
import '../features/trips/presentation/pages/workspace/more/saved_places/trip_saved_places_page.dart';
import '../features/trips/presentation/pages/workspace/more/memories/trip_memories_page.dart';
import '../features/trips/presentation/pages/workspace/more/notes/trip_notes_page.dart';

import '../features/trips/presentation/pages/workspace/settings/trip_settings_page.dart';
import '../features/trips/presentation/pages/workspace/settings/information/trip_information_settings_page.dart';
import '../features/trips/presentation/pages/workspace/settings/travellers/trip_travellers_settings_page.dart';
import '../features/trips/presentation/pages/workspace/settings/travellers/trip_roles_page.dart';
import '../features/trips/presentation/pages/workspace/widgets/trip_not_found_view.dart';
import '../features/trips/presentation/pages/workspace/settings/travellers/trip_traveller_profile_edit_page.dart';
import '../features/trips/presentation/pages/workspace/settings/privacy/trip_privacy_settings_page.dart';
import '../features/trips/presentation/pages/workspace/settings/management/trip_management_settings_page.dart';
import '../features/trips/presentation/pages/workspace/settings/drive/trip_drive_folder_page.dart';

import '../features/settings/presentation/pages/settings_page.dart';
import '../features/settings/presentation/pages/profile/profile_page.dart';
import '../features/settings/presentation/pages/language/language_page.dart';
import '../features/settings/presentation/pages/appearance/appearance_page.dart';
import '../features/settings/presentation/pages/accessibility/accessibility_page.dart';
import '../features/support/presentation/compliance_page.dart';
import '../features/support/presentation/support_page.dart';
import '../features/trips/tools/convert/trip_convert_page.dart';
import '../features/trips/tools/country_info/trip_country_info_page.dart';
import '../features/trips/tools/weather/trip_weather_page.dart';
import '../features/trips/tools/audit/trip_audit_page.dart';
import '../features/trips/tools/export/trip_export_page.dart';
import '../features/trips/tools/export/trip_calendar_page.dart';
import '../features/trips/tools/search/trip_search_page.dart';
import '../features/trips/tools/stats/trip_stats_page.dart';
import '../features/settings/presentation/pages/account/account_page.dart';
import '../features/settings/presentation/pages/account/account_security_recovery_page.dart';
import '../features/settings/presentation/pages/privacy/privacy_page.dart';
import '../features/settings/presentation/pages/data/data_sync_page.dart';
import '../features/settings/presentation/pages/information/information_page.dart';

// TODO(audit): file di ~546 righe in un'unica espressione: valutare liste di rotte separate per area (accesso, viaggi, impostazioni).
final amaterasuRouter = GoRouter(
  initialLocation: '/',
  // Giro 14 (punto 24): an address that leads nowhere shows Hikari with
  // "Questa pagina non esiste" and the way back to the trips.
  errorBuilder: (context, state) => const TripNotFoundView(page: true),

  // ==========================================================
  // REDIRECT AUTENTICAZIONE
  // ==========================================================
  redirect: (context, state) async {
    final user = FirebaseAuth.instance.currentUser;

    return AuthRouteGuard.redirect(
      isAuthenticated: user != null,
      isEmailVerified: user?.emailVerified ?? false,
      matchedLocation: state.matchedLocation,
      uri: state.uri,
    );
  },

  routes: [
    // ========================================================
    // AUTENTICAZIONE
    // ========================================================
    GoRoute(
      path: '/',
      builder: (context, state) {
        return AuthGate(
          returnTo: InviteAuthReturn.normalize(
            state.uri.queryParameters['returnTo'],
          ),
        );
      },
    ),

    GoRoute(
      path: '/register',
      builder: (context, state) {
        return RegisterPage(
          returnTo: InviteAuthReturn.normalize(
            state.uri.queryParameters['returnTo'],
          ),
        );
      },
    ),

    GoRoute(
      path: '/verify-email',
      builder: (context, state) {
        return VerifyEmailPage(
          returnTo: InviteAuthReturn.normalize(
            state.uri.queryParameters['returnTo'],
          ),
        );
      },
    ),

    GoRoute(
      path: '/google-auth',
      builder: (context, state) {
        return GoogleAuth(
          returnTo: InviteAuthReturn.normalize(
            state.uri.queryParameters['returnTo'],
          ),
        );
      },
    ),

    GoRoute(
      path: '/create-username',
      builder: (context, state) {
        return CreateUsernamePage(
          returnTo: InviteAuthReturn.normalize(
            state.uri.queryParameters['returnTo'],
          ),
        );
      },
    ),

    // ========================================================
    // INVITO VIAGGIO
    // ========================================================
    //
    // Rimane fuori dalla shell globale perché può essere
    // raggiunto anche dal flusso autenticazione/deep link.
    // ========================================================
    GoRoute(
      path: '/trip-invite/:tripId',
      builder: (context, state) {
        final tripId = state.pathParameters['tripId']!;
        final token = state.uri.queryParameters['token'] ?? '';

        return TripInvitePage(tripId: tripId, token: token);
      },
    ),

    // Giro 11, J (2.1.0): invito leggibile e viaggio in sola lettura,
    // anche senza account (AuthRouteGuard li lascia passare).
    if (amaterasuLinkLeggibiliEnabled) ...[
      GoRoute(
        path: '/invito/:slug',
        builder: (context, state) =>
            TripReadableInvitePage(slug: state.pathParameters['slug']!),
      ),
      GoRoute(
        path: '/vedi/:slug',
        builder: (context, state) =>
            TripViewPage(slug: state.pathParameters['slug']!),
      ),
    ],

    // ========================================================
    // APP GLOBALE
    // ========================================================
    //
    // HOME | VIAGGI | IMPOSTAZIONI
    //
    // Ogni branch mantiene il proprio Navigator.
    //
    // Il workspace di un singolo viaggio resta FUORI da questa
    // shell e usa TripWorkspaceShell.
    // ========================================================
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        // "What's new" once after an update (Extra A).
        return AmaterasuWhatsNewGate(
          child: AmaterasuGlobalShell(navigationShell: navigationShell),
        );
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) {
                return const HomePage();
              },
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/trips',
              builder: (context, state) {
                return const TripsPage();
              },
              routes: [
                GoRoute(
                  path: 'create',
                  builder: (context, state) {
                    return const CreateTripPage();
                  },
                ),
              ],
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              builder: (context, state) {
                return const SettingsPage();
              },
              routes: [
                GoRoute(
                  path: 'profile',
                  builder: (context, state) {
                    return const ProfilePage();
                  },
                ),
                GoRoute(
                  path: 'language',
                  builder: (context, state) {
                    return const LanguagePage();
                  },
                ),
                GoRoute(
                  path: 'appearance',
                  builder: (context, state) {
                    return const AppearancePage();
                  },
                ),
                // Blocco G: Accessibilità (decisione 8).
                GoRoute(
                  path: 'accessibility',
                  builder: (context, state) => const AccessibilityPage(),
                ),
                GoRoute(
                  path: 'support',
                  builder: (context, state) => const SupportPage(),
                ),
                GoRoute(
                  path: 'account',
                  builder: (context, state) {
                    return const AccountPage();
                  },
                  routes: [
                    GoRoute(
                      path: 'security-recovery',
                      builder: (context, state) {
                        return const AccountSecurityRecoveryPage();
                      },
                    ),
                  ],
                ),
                GoRoute(
                  path: 'privacy',
                  builder: (context, state) {
                    return const PrivacyPage();
                  },
                  routes: [
                    GoRoute(
                      path: 'compliance',
                      builder: (context, state) => const CompliancePage(),
                    ),
                  ],
                ),
                GoRoute(
                  path: 'data',
                  builder: (context, state) {
                    return const DataSyncPage();
                  },
                ),
                GoRoute(
                  path: 'information',
                  builder: (context, state) {
                    return const InformationPage();
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    ),

    // ========================================================
    // WORKSPACE DI UN SINGOLO VIAGGIO
    // ========================================================
    //
    // REGOLE ARCHITETTURALI:
    //
    // 1. Ogni viaggio usa le STESSE pagine Dart.
    // 2. I dati sono separati tramite tripId.
    // 3. Non esistono pagine Dart specifiche per "Giappone",
    //    "Roma", ecc.
    // 4. La bottom bar del viaggio appartiene SOLO alla ShellRoute.
    // 5. Le pagine interne NON montano una propria bottom bar.
    // 6. Tutte le sezioni non presenti direttamente nella bottom
    //    bar appartengono ad ALTRO.
    //
    // Bottom bar:
    //
    // VIAGGI | ITINERARIO | BUCKET LIST | ALTRO
    //
    // ========================================================
    ShellRoute(
      builder: (context, state, child) {
        final tripId = state.pathParameters['tripId']!;

        return TripWorkspaceShell(
          tripId: tripId,
          location: state.uri.path,
          child: child,
        );
      },
      routes: [
        // ------------------------------------------------------
        // PANORAMICA VIAGGIO
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripOverviewPage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // ITINERARIO
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/itinerary',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripItineraryPage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // BUCKET LIST
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/bucket-list',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripBucketListPage(
              tripId: tripId,
              focusId: state.uri.queryParameters['focus'],
              newForItinerary: state.uri.queryParameters['new'] == 'itinerary',
            );
          },
        ),

        // ======================================================
        // ALTRO
        // ======================================================
        tripGoRoute(
          path: '/trips/:tripId/more',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripMorePage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // ALTRO > MAPPA
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/more/map',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripMapPage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // ALTRO > SPESE
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/more/expenses',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripExpensesPage(
              tripId: tripId,
              openConti: state.uri.queryParameters['view'] == 'conti',
            );
          },
        ),

        // ------------------------------------------------------
        // ALTRO > RISTORANTI
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/more/restaurants',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripRestaurantsPage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // ALTRO > HOTEL / ALLOGGI
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/more/hotels',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripHotelsPage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // ALTRO > SHOPPING
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/more/shopping',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripShoppingPage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // ALTRO > CHECKLIST (elenco e singola lista)
        // ------------------------------------------------------
        // ALTRO > CONVERTI (nuova tappa 1)
        tripGoRoute(
          path: '/trips/:tripId/more/convert',
          builder: (context, state) =>
              TripConvertPage(tripId: state.pathParameters['tripId']!),
        ),
        // ALTRO > METEO (nuova tappa 1b)
        tripGoRoute(
          path: '/trips/:tripId/more/weather',
          builder: (context, state) =>
              TripWeatherPage(tripId: state.pathParameters['tripId']!),
        ),
        // ALTRO > INFO PAESE (nuova tappa 1c)
        tripGoRoute(
          path: '/trips/:tripId/more/country-info',
          builder: (context, state) =>
              TripCountryInfoPage(tripId: state.pathParameters['tripId']!),
        ),
        // ALTRO > CERCA (nuova tappa 2)
        tripGoRoute(
          path: '/trips/:tripId/more/search',
          builder: (context, state) =>
              TripSearchPage(tripId: state.pathParameters['tripId']!),
        ),
        // ALTRO > ESPORTA (nuova tappa 3)
        tripGoRoute(
          path: '/trips/:tripId/more/export',
          builder: (context, state) =>
              TripExportPage(tripId: state.pathParameters['tripId']!),
        ),
        // STRUMENTI > AGGIUNGI AL CALENDARIO (blocco F, decisione 16)
        tripGoRoute(
          path: '/trips/:tripId/more/calendar',
          builder: (context, state) =>
              TripCalendarPage(tripId: state.pathParameters['tripId']!),
        ),
        // ALTRO > STATISTICHE (nuova tappa 3b)
        tripGoRoute(
          path: '/trips/:tripId/more/stats',
          builder: (context, state) =>
              TripStatsPage(tripId: state.pathParameters['tripId']!),
        ),
        // ALTRO > AUDIT TRAIL (v1.58.0)
        tripGoRoute(
          path: '/trips/:tripId/more/audit',
          builder: (context, state) =>
              TripAuditPage(tripId: state.pathParameters['tripId']!),
        ),
        tripGoRoute(
          path: '/trips/:tripId/more/checklists',
          builder: (context, state) =>
              TripChecklistsPage(tripId: state.pathParameters['tripId']!),
        ),
        tripGoRoute(
          path: '/trips/:tripId/more/checklists/:listId',
          builder: (context, state) => TripChecklistDetailPage(
            tripId: state.pathParameters['tripId']!,
            listId: state.pathParameters['listId']!,
          ),
        ),

        // ------------------------------------------------------
        // ALTRO > TRASPORTI
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/more/transport',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripTransportPage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // ALTRO > PRENOTAZIONI
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/more/bookings',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripBookingsPage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // ALTRO > LUOGHI SALVATI
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/more/saved-places',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripSavedPlacesPage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // ALTRO > RICORDI
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/more/memories',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripMemoriesPage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // ALTRO > NOTE
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/more/notes',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripNotesPage(tripId: tripId);
          },
        ),

        // ======================================================
        // IMPOSTAZIONI DEL SINGOLO VIAGGIO
        // ======================================================
        //
        // Le impostazioni viaggio appartengono al workspace.
        // La bottom bar rimane quindi montata.
        //
        // Poiché Impostazioni non è una voce diretta della bottom
        // bar, viene rappresentata come sezione ALTRO.
        // ======================================================
        tripGoRoute(
          path: '/trips/:tripId/settings',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripSettingsPage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // IMPOSTAZIONI VIAGGIO > INFORMAZIONI
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/settings/information',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripInformationSettingsPage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // IMPOSTAZIONI VIAGGIO > VIAGGIATORI
        // ------------------------------------------------------
        // Giro 11 (E3): one road only, Altro > Viaggiatori; the old address
        // sends there.
        if (amaterasuImpostazioniUnicheEnabled)
          GoRoute(
            path: '/trips/:tripId/settings/travellers',
            redirect: (context, state) =>
                '/trips/${state.pathParameters['tripId']}/more/travellers',
          )
        else
          tripGoRoute(
            path: '/trips/:tripId/settings/travellers',
            builder: (context, state) {
              final tripId = state.pathParameters['tripId']!;

              return TripTravellersSettingsPage(tripId: tripId);
            },
          ),
        tripGoRoute(
          path: '/trips/:tripId/more/travellers',
          builder: (context, state) => TripTravellersSettingsPage(
            tripId: state.pathParameters['tripId']!,
          ),
        ),
        // Giro 11 (G, 2.1.0): what everyone can do in the trip.
        if (amaterasuRuoliEnabled)
          tripGoRoute(
            path: '/trips/:tripId/more/travellers/roles',
            builder: (context, state) =>
                TripRolesPage(tripId: state.pathParameters['tripId']!),
          ),
        // Giro 11 (J, 2.1.0): readable invite and read-only link.
        if (amaterasuLinkLeggibiliEnabled)
          tripGoRoute(
            path: '/trips/:tripId/more/travellers/links',
            builder: (context, state) =>
                TripReadableLinksPage(tripId: state.pathParameters['tripId']!),
          ),

        // ------------------------------------------------------
        // IMPOSTAZIONI VIAGGIO > VIAGGIATORI > MODIFICA PROFILO
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/settings/travellers/profile/edit',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripTravellerProfileEditPage(tripId: tripId);
          },
        ),
        // ------------------------------------------------------
        // IMPOSTAZIONI VIAGGIO > NOTIFICHE
        // ------------------------------------------------------

        // ------------------------------------------------------
        // IMPOSTAZIONI VIAGGIO > PRIVACY
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/settings/privacy',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripPrivacySettingsPage(tripId: tripId);
          },
        ),

        // ------------------------------------------------------
        // IMPOSTAZIONI VIAGGIO > GESTIONE
        // ------------------------------------------------------
        tripGoRoute(
          path: '/trips/:tripId/settings/management',
          builder: (context, state) {
            final tripId = state.pathParameters['tripId']!;

            return TripManagementSettingsPage(tripId: tripId);
          },
        ),

        // IMPOSTAZIONI VIAGGIO > CARTELLA DRIVE (giro 18)
        tripGoRoute(
          path: '/trips/:tripId/settings/drive',
          builder: (context, state) =>
              TripDriveFolderPage(tripId: state.pathParameters['tripId']!),
        ),
      ],
    ),
  ],
);
