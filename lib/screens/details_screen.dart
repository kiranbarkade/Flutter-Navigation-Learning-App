import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  // Receiving data via constructor using a final variable
  final String message;

  const DetailsScreen({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Details Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Displaying the data received from the previous screen
            Text(
              'Data received: $message',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // pop = remove current screen and go back to the previous one
                Navigator.pop(context);
              },
              child: const Text('Go Back (pop)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // pushReplacement = remove current screen and push a new one
                // When on Profile, clicking back will go back to whatever was before Details
                Navigator.pushReplacementNamed(context, '/profile');
              },
              child: const Text(
                'Replace with Profile Screen (pushReplacement)',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
