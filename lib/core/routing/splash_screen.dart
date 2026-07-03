import 'package:flutter/material.dart';

import '../widgets/loading_view.dart';

/// Rendered only for the brief async gap while the stored auth token is
/// being read at cold start. The router's redirect logic (see
/// app_router.dart) moves off this route the instant that check resolves,
/// so this exists purely to avoid a blank frame — never a "real" screen.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: LoadingView());
  }
}
