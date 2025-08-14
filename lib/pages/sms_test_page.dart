import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SmsTestPage extends StatelessWidget {
  const SmsTestPage({super.key});

  Future<void> _sendSms(String phoneNumber, String message) async {
    final Uri smsUri = Uri(
      scheme: 'sms',
      path: phoneNumber,
      queryParameters: <String, String>{'body': message},
    );

    if (await canLaunchUrl(smsUri)) {
      await launchUrl(smsUri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('SMS gönderilemiyor');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SMS Test')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            _sendSms('5550000000', 'Merhaba, bu bir test mesajıdır!');
          },
          child: const Text('SMS Gönder'),
        ),
      ),
    );
  }
}
