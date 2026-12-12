import 'package:url_launcher/url_launcher.dart';

import '../../core/api/api_config.dart';

/// Deep link return target registered in Android/iOS manifests.
const oauthCallbackDeepLink = 'ayanlabhrm://oauth/callback';

typedef OauthProvider = String;

const oauthProviders = <OauthProvider>['google', 'facebook', 'github', 'linkedin'];

Uri buildOauthStartUri(OauthProvider provider, {String appKey = 'hrm'}) {
  final base = ApiConfig.platformBaseUrl.replaceAll(RegExp(r'/$'), '');
  return Uri.parse('$base/core/api/oauth/$provider/start').replace(
    queryParameters: {
      'appKey': appKey,
      'returnUrl': oauthCallbackDeepLink,
    },
  );
}

Future<bool> launchOauth(OauthProvider provider) async {
  final uri = buildOauthStartUri(provider);
  return launchUrl(uri, mode: LaunchMode.externalApplication);
}

/// Parse tokens from `ayanlabhrm://oauth/callback?accessToken=...`
Map<String, String> parseOauthCallback(Uri uri) {
  if (uri.scheme != 'ayanlabhrm') return const {};
  if (uri.host != 'oauth' && !uri.path.contains('callback')) {
    // ayanlabhrm://oauth/callback → host=oauth, path=/callback
    if (uri.host != 'oauth') return const {};
  }
  return Map<String, String>.from(uri.queryParameters);
}
