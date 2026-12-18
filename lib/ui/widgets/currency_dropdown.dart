import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ekiplatform/services/api_service.dart';
import 'package:ekiplatform/theme/app_theme.dart';

class CurrencyDropdown extends StatelessWidget {
  final String? initialValue;
  final ValueChanged<String?> onChanged;
  final bool readOnly;

  const CurrencyDropdown({
    Key? key,
    required this.initialValue,
    required this.onChanged,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    final currencyCode = initialValue ?? 'USD';

    return DropdownButtonFormField<String>(
      value: initialValue,
      decoration: const InputDecoration(
        labelText: 'Currency',
        border: OutlineInputBorder(),
        hintText: 'Select currency',
      ),
      items: CurrencyHelper.currencyList.map((String currency) {
        return DropdownMenuItem<String>(
          value: currency,
          child: Row(
            children: [
              Icon(
                _getCurrencyIcon(currency),
                size: 16,
                color: Colors.blueGrey,
              ),
              const SizedBox(width: 8),
              Text(currency),
            ],
          ),
        );
      }).toList(),
      onChanged: onChanged,
      readOnly: readOnly,
    );
  }

  String _getCurrencyIcon(String currency) {
    switch (currency) {
      case 'USD':
        return '\$';
      case 'EUR':
        return '€';
      case 'GBP':
        return '£';
      case 'JPY':
        return '¥';
      case 'CAD':
        return 'C\$';
      case 'AUD':
        return 'A\$';
      case 'CHF':
        return 'Fr';
      case 'CNY':
        return '¥';
      case 'HKD':
        return '\$';
      case 'NZD':
        return 'NZ\$';
      default:
        return '\$';
    }
  }
}