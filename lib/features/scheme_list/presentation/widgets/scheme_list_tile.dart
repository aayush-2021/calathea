import 'package:flutter/material.dart';

import '../../domain/mutual_fund_scheme.dart';

class SchemeListTile extends StatelessWidget {
  const SchemeListTile({super.key, required this.scheme, required this.onTap});

  final MutualFundScheme scheme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(scheme.schemeName, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text('Scheme code: ${scheme.schemeCode}'),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
