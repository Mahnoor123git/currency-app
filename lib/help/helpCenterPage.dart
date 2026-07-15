import 'package:flutter/material.dart';
import 'package:project/help/contactsupport.dart';

class HelpCenterPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Help Center'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            SectionTitle(title: 'Frequently Asked Questions'),
            SizedBox(height: 10),
            FaqList(faqs: [
              FaqItem(
                question: 'How do I convert currencies?',
                answer: 'To convert currencies, go to the Currency Conversion page and enter the amount. Select the currencies you want to convert from and to, then click Convert.',
              ),
              FaqItem(
                question: 'Can I set rate alerts?',
                answer: 'Yes, you can set rate alerts for specific currency pairs. Go to the Rate Alerts page, enter your desired exchange rate threshold, and choose the currency pair.',
              ),
              FaqItem(
                question: 'How do I contact customer support?',
                answer: 'You can contact customer support by tapping the Contact Support button on this page. We are available 24/7 to assist you.',
              ),
            ]),
            SizedBox(height: 20),
            SectionTitle(title: 'User Guides'),
            SizedBox(height: 10),
            UserGuideList(userGuides: [
              UserGuide(
                title: 'Currency Conversion Guide',
                description: 'Learn how to use the currency conversion feature in the app.',
                url: 'https://example.com/currency-conversion-guide',
              ),
              UserGuide(
                title: 'Rate Alerts Setup',
                description: 'Follow these steps to set up and manage rate alerts for currency pairs.',
                url: 'https://example.com/rate-alerts-setup',
              ),
            ]),
            SizedBox(height: 20),
            MaterialButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ContactSupportPage()),
                );
              },
              child: Text(
                'Contact Support',
                style: TextStyle(color: Colors.white), // Change text color
              ),
              color: Color(0xFF03193B),
              padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;

  SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class FaqList extends StatelessWidget {
  final List<FaqItem> faqs;

  FaqList({required this.faqs});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: faqs.map((faq) {
        return ExpansionTile(
          title: Text(
            faq.question,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                faq.answer,
                style: TextStyle(fontSize: 14.0),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}

class UserGuideList extends StatelessWidget {
  final List<UserGuide> userGuides;

  UserGuideList({required this.userGuides});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: userGuides.map((guide) {
        return ListTile(
          title: Text(guide.title),
          subtitle: Text(guide.description),
          onTap: () {
          },
        );
      }).toList(),
    );
  }
}

class FaqItem {
  final String question;
  final String answer;

  FaqItem({required this.question, required this.answer});
}

class UserGuide {
  final String title;
  final String description;
  final String url;

  UserGuide({required this.title, required this.description, required this.url});
}
