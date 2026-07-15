import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import 'package:project/help/helpCenterPage.dart';
import 'package:project/rateinfo/ratealert.dart';
import 'package:project/setting/settingpage.dart';
import 'package:project/currency%20news/currencynews.dart';
import 'package:project/currency/currencylist.dart';
import 'package:project/rateinfo/rateinfo.dart';
import 'package:project/welcomepage.dart';
import '../currency history/historypage.dart';
import '../feedback/feedback_form.dart';

class CurrencyConversionPage extends StatefulWidget {
  @override
  _CurrencyConversionPageState createState() => _CurrencyConversionPageState();
}

class _CurrencyConversionPageState extends State<CurrencyConversionPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _amountController = TextEditingController();
  String _fromCurrency = 'USD';
  String _toCurrency = 'EUR';
  double _conversionResult = 0.0;

  final List<String> _currencies = ['USD', 'EUR', 'GBP', 'JPY', 'PKR'];
  String _userName = '';
  String _userEmail = '';

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  void _fetchUserData() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      var userData = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (userData.exists) {
        setState(() {
          _userName = userData['fullname'] ?? '';
          _userEmail = userData['email'] ?? '';
        });
      }
    }
  }


  void _saveConversionHistory(String fromCurrency, String toCurrency, double amount, double result) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('conversion_history') ?? [];
    Map<String, dynamic> newRecord = {
      'date': DateTime.now().toIso8601String(),
      'fromCurrency': fromCurrency,
      'toCurrency': toCurrency,
      'amount': amount,
      'result': result,
      'userId': FirebaseAuth.instance.currentUser?.uid
    };
    history.add(json.encode(newRecord));
    await prefs.setStringList('conversion_history', history);
  }

  void _convertCurrency() {
    double amount = double.tryParse(_amountController.text) ?? 0.0;
    const double usdToEurRate = 0.85;
    const double eurToUsdRate = 1.18;
    const double usdToPkrRate = 163.00;
    const double pkrToUsdRate = 1 / usdToPkrRate;

    if (_fromCurrency == 'USD' && _toCurrency == 'EUR') {
      _conversionResult = amount * usdToEurRate;
    } else if (_fromCurrency == 'EUR' && _toCurrency == 'USD') {
      _conversionResult = amount * eurToUsdRate;
    } else if (_fromCurrency == 'USD' && _toCurrency == 'PKR') {
      _conversionResult = amount * usdToPkrRate;
    } else if (_fromCurrency == 'PKR' && _toCurrency == 'USD') {
      _conversionResult = amount * pkrToUsdRate;
    } else {
      _conversionResult = amount;
    }


    _saveConversionHistory(_fromCurrency, _toCurrency, amount, _conversionResult);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Currency Conversion'),
      ),
      backgroundColor: Colors.grey[200],
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFF03193B),
              ),
              accountName: Text(
                _userName,
                style: TextStyle(color: Colors.white, fontSize: 20),
                overflow: TextOverflow.ellipsis,
              ),
              accountEmail: Text(
                _userEmail,
                style: TextStyle(color: Colors.white70, fontSize: 14),
                overflow: TextOverflow.ellipsis,
              ),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 50, color: Color(0xFF03193B)),
              ),
            ),
            _createDrawerItem(
              icon: Icons.home,
              text: 'Home',
              onTap: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => CurrencyConversionPage()));
              },
            ),
            _createDrawerItem(
              icon: Icons.list,
              text: 'Currency List',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => CurrencyListPage()));
              },
            ),
            _createDrawerItem(
              icon: Icons.info,
              text: 'Rate Info',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ExchangeRateInfoPage()));
              },
            ),
            _createDrawerItem(
              icon: Icons.history,
              text: 'History',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => HistoryPage()));
              },
            ),
            _createDrawerItem(
              icon: Icons.add_alert,
              text: 'Rate Alerts',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => RateAlertsPage()));
              },
            ),
            _createDrawerItem(
              icon: Icons.newspaper,
              text: 'Currency News',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => CurrencyNewsPage()));
              },
            ),
            _createDrawerItem(
              icon: Icons.feedback,
              text: 'Feedback',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => FeedbackFormPage()));
              },
            ),
            _createDrawerItem(
              icon: Icons.settings,
              text: 'Settings',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsPage()));
              },
            ),
            _createDrawerItem(
              icon: Icons.help,
              text: 'Help',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => HelpCenterPage()));
              },
            ),
            _createDrawerItem(
              icon: Icons.logout,
              text: 'Logout',
              onTap: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => WelcomePage()),
                      (route) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: <Widget>[
              Center(
                child: Image.asset('assets/welcome_image.png', height: 150),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _amountController,
                decoration: InputDecoration(labelText: 'Amount', border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an amount';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              Row(
                children: <Widget>[
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _fromCurrency,
                      decoration: InputDecoration(labelText: 'From', border: OutlineInputBorder()),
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
                  SizedBox(width: 16),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _toCurrency,
                      decoration: InputDecoration(labelText: 'To', border: OutlineInputBorder()),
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
              MaterialButton(
                onPressed: () {
                  if (_formKey.currentState?.validate() == true) {
                    _convertCurrency();
                  }
                },
                child: Text(
                  'Convert',
                  style: TextStyle(color: Colors.white), // Change text color
                ),
                color: Color(0xFF03193B), // Change background color
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30), // Adjust padding
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0), // Adjust border radius
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Result: $_conversionResult $_toCurrency',
                style: TextStyle(fontSize: 23),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _createDrawerItem({required IconData icon, required String text, required GestureTapCallback onTap}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(text),
      onTap: onTap,
    );
  }
}
