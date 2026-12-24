import {initializeApp} from "firebase-admin/app";
import {setGlobalOptions} from "firebase-functions";

initializeApp();

setGlobalOptions({
  maxInstances: 10,
  region: "europe-west1",
});

// Le funzioni sono definite nei moduli qui sotto e riesportate con lo
// stesso nome: l'ordine conta, i moduli si caricano dopo l'inizializzazione.

export {createTripInvite} from "./trip-invites/create-trip-invite";
export {revokeTripInvite} from "./trip-invites/revoke-trip-invite";
export {getTripInviteStatus} from "./trip-invites/get-trip-invite-status";
export {validateTripInvite} from "./trip-invites/validate-trip-invite";
export {
  migrateOwnedTripsMembership,
} from "./trip-members/migrate-owned-trips-membership";
export {acceptTripInvite} from "./trip-invites/accept-trip-invite";
export {listTripMembers} from "./trip-members/list-trip-members";
export {
  saveMyTripOrganizationalProfile,
} from "./trip-members/save-my-trip-organizational-profile";
export {removeTripMember} from "./trip-members/remove-trip-member";
export {setTripMemberRole} from "./trip-members/set-trip-member-role";
export {
  transferTripOwnership,
} from "./trip-members/transfer-trip-ownership";
// Giro 11, J (2.1.0): inviti leggibili e link di sola lettura.
export {createReadableLink} from "./trip-links/create-readable-link";
export {revokeReadableLink} from "./trip-links/revoke-readable-link";
export {getReadableLinks} from "./trip-links/get-readable-links";
export {requestTripJoin} from "./trip-links/request-trip-join";
export {decideTripJoin} from "./trip-links/decide-trip-join";
export {getTripView} from "./trip-links/get-trip-view";

export {
  setTripStatus,
} from "./trip-management/set-trip-status";

export {
  updateTripCloudArchive,
} from "./trip-management/update-trip-cloud-archive";

// Giro 12 (B): ids of the Spese, Ricordi and Prenotazioni subfolders.
export {saveTripDriveFolders} from "./trip-management/save-trip-drive-folders";

export {
  duplicateTrip,
} from "./trip-management/duplicate-trip";

export {
  deleteTrip,
} from "./trip-management/delete-trip";

// TODO(audit): C4 funzione esportata ma mai chiamata dall'app.
// Cancellazione account (1.113.0): la pulizia lato server dei dati di
// viaggio è collegata (cleanupAccountTripData, chiamata dall'app prima di
// eliminare l'account); inspectAccountDeletionTrips resta in sola lettura.
export {inspectAccountDeletionTrips} from
  "./account-deletion/inspect-account-deletion-trips";
export {cleanupAccountTripData} from
  "./account-deletion/cleanup-account-trip-data";

export {
  approveBucketActivityDeletion,
} from "./bucket-list/approve-bucket-activity-deletion";

export {
  createBudgetExpense,
  proposeBudgetRevision,
  approveBudgetRevision,
  settleBudgetRevision,
  requestBudgetReimbursement,
  confirmBudgetReimbursement,
} from "./budget/budget-functions";

export {
  requestBudgetCancellation,
  decideBudgetCancellation,
  cancelPrivateBudgetExpense,
} from "./budget/budget-functions";

export {
  createBudgetCategory,
  updateBudgetExpenseCategory,
  ensureBudgetExpenseFx,
  overrideBudgetExpenseFx,
  syncBudgetParticipantNames,
  closeBudgetDebt,
  listBudgetHistory,
  declareBudgetPayment,
  voidBudgetPayment,
  setBudgetPrivateExpenseSource,
} from "./budget/budget-functions";

// Giro 12 (A): receipt of a shared expense, no revision needed.
export {setBudgetExpenseReceipt} from "./budget/budget-expense-receipt";

// Weather of the trip destination (v1.50.0), shared cache per trip.
export {getTripWeather} from "./weather/get-trip-weather";

// Audit Trail (v1.58.0): register written only by the server.
export {recordTripAudit} from "./audit/record-trip-audit";

// Violazioni della CSP in "Report-Only" (1.117.0), da Hosting /csp-report.
export {cspReport} from "./security/csp-report";

// "Hai speso X · gruppo Y" (terzo giro, blocco E): NON ancora pubblicata.
export {updateBudgetSpending} from "./budget/budget-spending-summary";
