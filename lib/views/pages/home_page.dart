import 'package:flutter/material.dart';
import 'package:my_application/views/widgets/container_widget.dart';
import 'package:my_application/views/widgets/hero_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            HeroWidget(title: 'Home'),
            ContainerWidget(
              title: 'Basic Layout',
              description: 'This is a description',
            ),
            ContainerWidget(
              title: 'Topice 1',
              description: 'This is a description',
            ),
            ContainerWidget(
              title: 'Topice 2',
              description: 'This is a description',
            ),
            ContainerWidget(
              title: 'Topice 3',
              description: 'This is a description',
            ),
            ContainerWidget(
              title: 'Topice 4',
              description: 'This is a description',
            ),
            ContainerWidget(
              title: 'Test Branch first time!',
              description: 'This is a description',
            ),
          ],
        ),
      ),
    );
  }
}
