import 'hrm_api_client.dart';

/// Shared HTTP client so login can write tokens and stores share one session.
class HrmApiClients {
  HrmApiClients._();

  static final HrmApiClient shared = HrmApiClient();

  static void setTokens({String? access, String? refresh}) {
    if (access != null) shared.accessToken = access;
    if (refresh != null) shared.refreshToken = refresh;
  }
}
