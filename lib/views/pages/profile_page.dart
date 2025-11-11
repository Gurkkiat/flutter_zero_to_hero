import 'package:flutter/material.dart';
import 'package:my_application/data/notifiers.dart';
import 'package:my_application/views/pages/welcome_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(child: Column(
          children: [
            ListTile(
              title: Text('Logout'),
              onTap: () {
                selectedPageNotifier.value = 0;
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return WelcomePage();
                      },
                    ),
                  );
              },
            )
          ],
        )),
      ),
    );
  }
}
