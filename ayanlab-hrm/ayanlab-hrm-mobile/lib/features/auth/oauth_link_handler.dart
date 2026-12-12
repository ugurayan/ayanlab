import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../core/api/hrm_api_clients.dart';
import '../../core/security/profile_store.dart';
import '../../core/state/app_state.dart';
import '../staffing/staffing_store.dart';
import '../worker/worker_store.dart';
import 'oauth.dart';

/// Listens for OAuth deep links and completes the mobile session.
class OauthLinkHandler extends StatefulWidget {
  const OauthLinkHandler({super.key, required this.child});

  final Widget child;

  @override
  State<OauthLinkHandler> createState() => _OauthLinkHandlerState();
}

class _OauthLinkHandlerState extends State<OauthLinkHandler> {
  final _appLinks = AppLinks();
  StreamSubscription<Uri>? _sub;

  @override
  void initState() {
    super.initState();
    _sub = _appLinks.uriLinkStream.listen(_onUri);
    // Cold start
    unawaited(_appLinks.getInitialLink().then((uri) {
      if (uri != null) _onUri(uri);
    }));
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  void _onUri(Uri uri) {
    if (!mounted) return;
    final params = parseOauthCallback(uri);
    final access = params['accessToken'];
    if (access == null || access.isEmpty) return;
    final refresh = params['refreshToken'];
    final email = params['email'] ?? 'oauth@ayanlab.local';

    HrmApiClients.setTokens(access: access, refresh: refresh);

    final session = context.read<SessionNotifier>();
    session.login(email: email);
    context.read<ProfileStore>().bootstrapForUser(
          email: session.email,
          name: session.name,
        );
    unawaited(context.read<WorkerStore>().refreshFromApi());
    unawaited(context.read<StaffingStore>().refreshFromApi());

    final nav = Navigator.of(context, rootNavigator: true);
    nav.pushNamedAndRemoveUntil('/shell', (_) => false);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
