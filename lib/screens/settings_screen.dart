import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // push = add new screen on top
                Navigator.pushNamed(context, '/profile');
              },
              child: const Text('Go to Profile Screen (push)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // popUntil = pop screens until a specific route is reached
                // ModalRoute.withName('/') keeps the home screen and removes all above it
                Navigator.popUntil(context, ModalRoute.withName('/'));
              },
              child: const Text('Go Back to Home (popUntil first route)'),
            ),
          ],
        ),
      ),
    );
  }
}
