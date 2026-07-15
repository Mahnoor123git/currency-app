import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class RateAlertsPage extends StatefulWidget {
  @override
  _RateAlertsPageState createState() => _RateAlertsPageState();
}

class _RateAlertsPageState extends State<RateAlertsPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _rateController = TextEditingController();
  String _fromCurrency = 'USD';
  String _toCurrency = 'EUR';

  final List<String> _currencies = ['USD', 'EUR', 'GBP', 'JPY', 'PKR'];
  List<Map<String, dynamic>> _rateAlerts = [];

  @override
  void initState() {
    super.initState();
    _loadRateAlerts();
  }

  Future<void> _loadRateAlerts() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> alerts = prefs.getStringList('rate_alerts') ?? [];
    setState(() {
      _rateAlerts = alerts.map((item) => json.decode(item) as Map<String, dynamic>).toList();
    });
  }

  Future<void> _saveRateAlert() async {
    if (_formKey.currentState?.validate() ?? false) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      double rate = double.parse(_rateController.text);
      Map<String, dynamic> alert = {
        'fromCurrency': _fromCurrency,
        'toCurrency': _toCurrency,
        'rate': rate,
      };
      _rateAlerts.add(alert);
      List<String> alerts = _rateAlerts.map((item) => json.encode(item)).toList();
      await prefs.setStringList('rate_alerts', alerts);
      _rateController.clear();
      setState(() {});
    }
  }

  Future<void> _deleteRateAlert(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _rateAlerts.removeAt(index);
    List<String> alerts = _rateAlerts.map((item) => json.encode(item)).toList();
    await prefs.setStringList('rate_alerts', alerts);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Rate Alerts'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            Form(
              key: _formKey,
              child: Column(
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _fromCurrency,
                          decoration: InputDecoration(
                            labelText: 'From',
                            border: OutlineInputBorder(),
                          ),
                          items: _currencies.map((String currency) {
                            return DropdownMenuItem<String>(
                              value: currency,
                              child: Text(currency),
                            );
                          }).toList(),
                          onChanged: (newValue) {
                            setState(() {
                              _fromCurrency = newValue!;
                            });
                          },
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _toCurrency,
                          decoration: InputDecoration(
                            labelText: 'To',
                            border: OutlineInputBorder(),
                          ),
                          items: _currencies.map((String currency) {
                            return DropdownMenuItem<String>(
                              value: currency,
                              child: Text(currency),
                            );
                          }).toList(),
                          onChanged: (newValue) {
                            setState(() {
                              _toCurrency = newValue!;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _rateController,
                    decoration: InputDecoration(
                      labelText: 'Rate',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a rate';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  MaterialButton(
                    onPressed: _saveRateAlert,
                    child: Text(
                      'Set Alert',
                      style: TextStyle(color: Colors.white),
                    ),
                    color: Color(0xFF03193B), // Change background color
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _rateAlerts.length,
                itemBuilder: (context, index) {
                  final alert = _rateAlerts[index];
                  return ListTile(
                    title: Text(
                      '${alert['fromCurrency']} to ${alert['toCurrency']} - Rate: ${alert['rate']}',
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () {
                        _deleteRateAlert(index);
                      },
                    ),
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
