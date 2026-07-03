import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/failure.dart';
import '../../../core/routing/route_paths.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../application/scheme_list_provider.dart';
import '../application/scheme_search_provider.dart';
import 'widgets/scheme_list_tile.dart';
import 'widgets/scheme_search_bar.dart';

class SchemeListScreen extends ConsumerStatefulWidget {
  const SchemeListScreen({super.key});

  @override
  ConsumerState<SchemeListScreen> createState() => _SchemeListScreenState();
}

class _SchemeListScreenState extends ConsumerState<SchemeListScreen> {
  final _scrollController = ScrollController();
  bool _loadingMore = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _onScroll() async {
    if (_loadingMore) {
      return;
    }
    if (_scrollController.position.pixels <
        _scrollController.position.maxScrollExtent - 300) {
      return;
    }

    setState(() => _loadingMore = true);
    await ref.read(schemeListProvider.notifier).loadMore();
    if (mounted) setState(() => _loadingMore = false);
  }

  @override
  Widget build(BuildContext context) {
    final filteredSchemes = ref.watch(filteredSchemesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Mutual Fund Schemes')),
      body: Column(
        children: [
          const SchemeSearchBar(),
          Expanded(
            child: filteredSchemes.when(
              loading: () => const LoadingView(),
              error: (error, stackTrace) => ErrorView(
                failure:
                    error is Failure ? error : Failure.unknown(error.toString()),
                onRetry: () => ref.invalidate(schemeListProvider),
              ),
              data: (schemes) {
                if (schemes.isEmpty) {
                  return const Center(child: Text('No schemes found'));
                }
                return ListView.builder(
                  controller: _scrollController,
                  itemCount: schemes.length + 1,
                  itemBuilder: (context, index) {
                    if (index == schemes.length) {
                      return _buildBottomLoader();
                    }
                    final scheme = schemes[index];
                    return SchemeListTile(
                      scheme: scheme,
                      onTap: () => context.push(
                        RoutePaths.schemeDetailPath(scheme.schemeCode),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomLoader() {
    return _loadingMore
        ? const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          )
        : const SizedBox.shrink();
  }
}
