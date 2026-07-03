import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/nav_entry.dart';

final _displayDateFormat = DateFormat('dd MMM yyyy');

class NavListTile extends StatelessWidget {
  const NavListTile({super.key, required this.entry});

  final NavEntry entry;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      title: Text(_displayDateFormat.format(entry.parsedDate)),
      trailing: Text(
        entry.navValue.toStringAsFixed(4),
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
