import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'This screen was opened using Named Route',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // pop = go back
                Navigator.pop(context);
              },
              child: const Text('Go Back (pop)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // pushNamedAndRemoveUntil = navigate to a route and clear the stack
                // Useful for logout or resetting the app state
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                  (route) => false,
                );
              },
              child: const Text(
                'Go to Home and Clear Stack (pushNamedAndRemoveUntil)',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
