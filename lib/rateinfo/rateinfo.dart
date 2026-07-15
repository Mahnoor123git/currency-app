import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class ExchangeRate {
  final String baseCurrency;
  final String targetCurrency;
  final double rate;
  final DateTime date;

  ExchangeRate({
    required this.baseCurrency,
    required this.targetCurrency,
    required this.rate,
    required this.date,
  });
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exchange Rate Info',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ExchangeRateInfoPage(),
    );
  }
}

class ExchangeRateInfoPage extends StatelessWidget {
  final List<ExchangeRate> _exchangeRates = [
    ExchangeRate(
      baseCurrency: 'USD',
      targetCurrency: 'EUR',
      rate: 0.85,
      date: DateTime.now().subtract(Duration(days: 1)),
    ),
    ExchangeRate(
      baseCurrency: 'EUR',
      targetCurrency: 'USD',
      rate: 1.18,
      date: DateTime.now().subtract(Duration(days: 1)),
    ),
    ExchangeRate(
      baseCurrency: 'USD',
      targetCurrency: 'GBP',
      rate: 0.73,
      date: DateTime.now(),
    ),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Exchange Rate Information'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: _exchangeRates.length,
          itemBuilder: (context, index) {
            final rate = _exchangeRates[index];
            return Card(
              child: ListTile(
                title: Text('${rate.baseCurrency} to ${rate.targetCurrency}'),
                subtitle: Text('Rate: ${rate.rate.toStringAsFixed(2)}'),
                trailing: Text('Date: ${_formatDate(rate.date)}'),
              ),
            );
          },
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
