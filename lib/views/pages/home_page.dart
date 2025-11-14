import 'package:flutter/material.dart';
import 'package:my_application/data/constants.dart';
import 'package:my_application/views/widgets/container_widget.dart';
import 'package:my_application/views/widgets/hero_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> list = [
      KValue.keyConcepts,
      KValue.cleanUi,
      KValue.fixbugs,
      KValue.basicLayout,
    ];
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            HeroWidget(title: 'Home'),
            ...List.generate(list.length, (index) {
              return ContainerWidget(
                title: list.elementAt(index),
                description: 'this is a description',
              );
            }),
          ],
        ),
      ),
    );
  }
}
