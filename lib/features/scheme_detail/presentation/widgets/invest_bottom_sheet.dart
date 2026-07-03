import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../domain/validators.dart';

/// Pure UI: the caller (the detail screen) owns `showModalBottomSheet` and
/// receives [onConfirm] with the validated amount so it can show the
/// success SnackBar itself, from a `BuildContext` that outlives this sheet.
class InvestBottomSheet extends StatefulWidget {
  const InvestBottomSheet({super.key, required this.onConfirm});

  final ValueChanged<double> onConfirm;

  @override
  State<InvestBottomSheet> createState() => _InvestBottomSheetState();
}

class _InvestBottomSheetState extends State<InvestBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _confirm() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final amount = double.parse(_amountController.text.trim());
    Navigator.of(context).pop();
    widget.onConfirm(amount);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Invest', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextFormField(
              controller: _amountController,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
              ],
              decoration: const InputDecoration(
                labelText: 'Amount (Rs.)',
                prefixText: 'Rs. ',
                border: OutlineInputBorder(),
              ),
              validator: validateInvestAmount,
            ),
            const SizedBox(height: 20),
            FilledButton(onPressed: _confirm, child: const Text('Confirm')),
          ],
        ),
      ),
    );
  }
}
