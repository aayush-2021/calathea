import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/failure.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../application/scheme_detail_provider.dart';
import 'widgets/invest_bottom_sheet.dart';
import 'widgets/nav_list_tile.dart';

class SchemeDetailScreen extends ConsumerWidget {
  const SchemeDetailScreen({super.key, required this.schemeCode});

  final int schemeCode;

  void _openInvestSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => InvestBottomSheet(
        onConfirm: (amount) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Investment of Rs. ${amount.toStringAsFixed(2)} submitted successfully',
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(schemeDetailProvider(schemeCode));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          detailAsync.value?.meta.schemeName ?? 'Scheme details',
        ),
      ),
      body: detailAsync.when(
        loading: () => const LoadingView(),
        error: (error, stackTrace) => ErrorView(
          failure: error is Failure ? error : Failure.unknown(error.toString()),
          onRetry: () => ref.invalidate(schemeDetailProvider(schemeCode)),
        ),
        data: (detail) {
          if (detail.data.isEmpty) {
            return const Center(child: Text('No NAV history available'));
          }
          return ListView.builder(
            itemCount: detail.data.length,
            itemBuilder: (context, index) =>
                NavListTile(entry: detail.data[index]),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed:
                detailAsync.hasValue ? () => _openInvestSheet(context) : null,
            child: const Text('Invest'),
          ),
        ),
      ),
    );
  }
}
