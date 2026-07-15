import 'package:flutter/material.dart';

class Currency {
  final String name;
  final String symbol;

  Currency(this.name, this.symbol);
}

final List<Currency> currencies = [
  Currency('US Dollar', 'USD'),
  Currency('Euro', 'EUR'),
  Currency('British Pound', 'GBP'),
  Currency('Japanese Yen', 'JPY'),
  Currency('Pakistani Rupee', 'PKR'),
];

class CurrencyListPage extends StatefulWidget {
  @override
  _CurrencyListPageState createState() => _CurrencyListPageState();
}

class _CurrencyListPageState extends State<CurrencyListPage> {
  TextEditingController _searchController = TextEditingController();
  List<Currency> _filteredCurrencies = currencies;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      _filterCurrencies();
    });
  }

  void _filterCurrencies() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      _filteredCurrencies = currencies
          .where((currency) =>
      currency.name.toLowerCase().contains(query) ||
          currency.symbol.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Currency List'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Search',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: _filteredCurrencies.length,
                itemBuilder: (context, index) {
                  final currency = _filteredCurrencies[index];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(currency.symbol),
                    ),
                    title: Text(currency.name),
                    subtitle: Text(currency.symbol),
                    onTap: () {
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: CurrencyListPage(),
  ));
}
