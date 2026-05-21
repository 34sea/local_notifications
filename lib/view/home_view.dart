import 'package:flutter/material.dart';
import 'package:local_notifications/services/notification_service.dart';


class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final NotificationService service = NotificationService();

  @override
  void dispose() {
    service.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                service.startAlarm();
              },
              child: const Text("Play"),
            ),
            const SizedBox(width: 20),
            ElevatedButton(
              onPressed: () {
                service.stopAlarm();
              },
              child: const Text("Pause"),
            ),
          ],
        ),
      ),
    );
  }
}