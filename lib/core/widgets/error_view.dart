import 'package:flutter/material.dart';

import '../error/failure.dart';

/// Renders a [Failure] as a friendly message plus a Retry button. Shared by
/// every screen that fetches from the network so error handling reads and
/// behaves consistently across the app.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.failure, required this.onRetry});

  final Failure failure;
  final VoidCallback onRetry;

  String get _message => switch (failure) {
        NetworkFailure() => 'No internet connection. Please check your '
            'network and try again.',
        TimeoutFailure() => 'The request took too long. Please try again.',
        ServerFailure(:final statusCode) => statusCode != null
            ? 'Server error ($statusCode). Please try again later.'
            : 'Server error. Please try again later.',
        ParseFailure() => "Couldn't read the data from the server.",
        UnknownFailure() => 'Something went wrong. Please try again.',
      };

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 12),
            Text(
              _message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
