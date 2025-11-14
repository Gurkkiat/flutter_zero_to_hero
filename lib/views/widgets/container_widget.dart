import 'package:flutter/material.dart';
import 'package:my_application/data/constants.dart';

class ContainerWidget extends StatelessWidget {
  const ContainerWidget({
    super.key,
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: 10.0),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: KTextStyle.titleTealTex),
              Container(padding: EdgeInsets.only(bottom: 10.0)),
              Text(description, style: KTextStyle.description),
            ],
          ),
        ),
      ),
    );
  }
}
