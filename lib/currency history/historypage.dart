import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';

class HistoryPage extends StatefulWidget {
  @override
  _HistoryPageState createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<Map<String, dynamic>> _conversionHistory = [];
  String _userId = '';

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  void _fetchUserData() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      setState(() {
        _userId = user.uid;
      });
      _loadConversionHistory();
    }
  }

  Future<void> _loadConversionHistory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('conversion_history') ?? [];
    setState(() {
      _conversionHistory = history
          .map((item) => json.decode(item) as Map<String, dynamic>)
          .where((record) => record['userId'] == _userId)
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Conversion History'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _conversionHistory.isEmpty
            ? Center(child: Text('No conversion history available'))
            : ListView.builder(
          itemCount: _conversionHistory.length,
          itemBuilder: (context, index) {
            final record = _conversionHistory[index];
            return ListTile(
              title: Text('${record['amount']} ${record['fromCurrency']} to ${record['result']} ${record['toCurrency']}'),
              subtitle: Text('Date: ${DateTime.parse(record['date']).toLocal()}'),
            );
          },
        ),
      ),
    );
  }
}
