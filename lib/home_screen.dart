import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'fcm_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _token = 'Loading token...';

  @override
  void initState() {
    super.initState();
    FCMService().initialize(context);
    _getToken();
  }

  Future<void> _getToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    if (mounted) {
      setState(() => _token = token ?? 'No token received');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity 14 - FCM'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'FCM Device Token:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            SelectableText(
              _token,
              style: const TextStyle(fontSize: 12, fontFamily: 'monospace'),
            ),
            const SizedBox(height: 40),
            const Text(
              'Test Instructions:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text('• Foreground: App is open'),
            const Text('• Background: Send app to background and tap notification'),
            const Text('• Terminated: Fully close app then tap notification'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _getToken,
              child: const Text('Refresh FCM Token'),
            ),
          ],
        ),
      ),
    );
  }
}