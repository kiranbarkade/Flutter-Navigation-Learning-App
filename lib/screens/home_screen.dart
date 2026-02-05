import 'package:flutter/material.dart';
import 'details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // push = add new screen on top of stack
                // This keeps the current screen underneath
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const DetailsScreen(message: 'Hello from Home Screen'),
                  ),
                );
              },
              child: const Text('Go to Details Screen (push)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // pushReplacement = replace current screen with new one
                // The Home Screen will be removed from the stack
                Navigator.pushReplacementNamed(context, '/settings');
              },
              child: const Text('Go to Settings Screen (pushReplacement)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // pushNamed = open a screen using its registered name
                Navigator.pushNamed(context, '/profile');
              },
              child: const Text('Go to Profile Screen (pushNamed)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // pushNamedAndRemoveUntil = push a new route and remove all previous routes
                // until the condition is met (here, no routes left)
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/profile',
                  (route) => false,
                );
              },
              child: const Text(
                'Go to Details and Remove All Previous Screens',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
