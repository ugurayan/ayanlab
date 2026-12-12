import 'package:flutter/material.dart';

import 'app/nav/transitions.dart';
import 'app/session/session.dart';
import 'app/theme/app_theme.dart';
import 'features/auth/login_page.dart';
import 'features/home/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CrmApp());
}

class CrmApp extends StatelessWidget {
  const CrmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ayanlab CRM',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const _Gate(),
    );
  }
}

/// Restores a saved session (if any) and routes to home or sign-in.
class _Gate extends StatefulWidget {
  const _Gate();

  @override
  State<_Gate> createState() => _GateState();
}

class _GateState extends State<_Gate> {
  late final Future<void> _restore = AppSession.instance.restore();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _restore,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        return AppSession.instance.isSignedIn ? const HomePage() : const LoginPage();
      },
    );
  }
}

/// Exposed so other screens can start a fresh drill-down with the shared transition.
Route<void> entryRoute(Widget page) => slideRoute<void>(page);
