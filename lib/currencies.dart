import 'dart:convert';

class CurrencyHelper {
  static final Map<String, String> currencySymbols = {
    'USD': '\$',
    'EUR': '€',
    'GBP': '£',
    'JPY': '¥',
    'CAD': 'C\$',
    'AUD': 'A\$',
    'CHF': 'Fr',
    'CNY': '¥',
    'HKD': '\$',
    'NZD': 'NZ\$',
    'SGD': '\$',
    'BRL': 'R\$',
    'MXN': 'MX\$',
    'ILS', '₪',
    'ZAR', '₦',
    'EGP', 'E£',
    'NGN', '₦',
    'KES', '₦',
    'GHS', '₵',
  };

  static String formatCurrency(String currencyCode, double amount) {
    final symbol = _currencies[currencyCode] ?? '\$';
    return amount.toStringAsFixed(2).replaceAll('.', ',').replaceAll(',', '.', 1) + ' ' + symbol;
  }

  static String formatPrice(double amount, {String currency = 'USD'}) {
    return '${amount.toStringAsFixed(2)} ${_currencies[currency] ?? '\$'}';
  }
}