import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/debouncer.dart';
import '../../application/scheme_search_provider.dart';

class SchemeSearchBar extends ConsumerStatefulWidget {
  const SchemeSearchBar({super.key});

  @override
  ConsumerState<SchemeSearchBar> createState() => _SchemeSearchBarState();
}

class _SchemeSearchBarState extends ConsumerState<SchemeSearchBar> {
  final _debouncer = Debouncer();

  @override
  void dispose() {
    _debouncer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: TextField(
        decoration: const InputDecoration(
          hintText: 'Search schemes by name',
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(),
          isDense: true,
        ),
        onChanged: (value) {
          _debouncer.run(() {
            ref.read(schemeSearchQueryProvider.notifier).update(value);
          });
        },
      ),
    );
  }
}
