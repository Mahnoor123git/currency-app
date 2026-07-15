import 'package:flutter/material.dart';

class CurrencyNewsPage extends StatelessWidget {
  final List<Map<String, String>> newsArticles = [
    {
      'title': 'USD Strengthens Against Major Currencies',
      'content': 'The US Dollar has strengthened against major currencies in recent trading sessions...',
    },
    {
      'title': 'Eurozone Economic Forecast',
      'content': 'The Eurozone economy is expected to grow by 1.2% this year, according to the latest forecasts...',
    },
    {
      'title': 'Impact of Brexit on GBP',
      'content': 'Brexit has had a significant impact on the British Pound, causing fluctuations in its value...',
    },
  ];

  final List<Map<String, String>> marketTrends = [
    {
      'title': 'USD/EUR',
      'trend': 'Bullish',
      'analysis': 'The USD/EUR pair is showing a bullish trend with a strong upward momentum...',
    },
    {
      'title': 'GBP/USD',
      'trend': 'Bearish',
      'analysis': 'The GBP/USD pair is currently bearish, facing downward pressure due to economic uncertainty...',
    },
    {
      'title': 'JPY/USD',
      'trend': 'Stable',
      'analysis': 'The JPY/USD pair is stable, with minimal fluctuations in recent trading sessions...',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Currency News and Market Trends'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Latest News',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              ...newsArticles.map((article) {
                return Card(
                  child: ListTile(
                    title: Text(article['title']!),
                    subtitle: Text(article['content']!),
                  ),
                );
              }).toList(),
              SizedBox(height: 20),
              Text(
                'Market Trends',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              ...marketTrends.map((trend) {
                return Card(
                  child: ListTile(
                    title: Text(trend['title']!),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Trend: ${trend['trend']!}'),
                        Text('Analysis: ${trend['analysis']!}'),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}
