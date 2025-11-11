import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.title});
  final String title;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  TextEditingController controller = TextEditingController();
  bool? isChacked = false;
  bool isSwitched = false;
  double sliderValue = 0.0;
  String? DropdownValue = 'e1';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Snackbar here!'),
                      duration: Duration(seconds: 1),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                child: Text('Open Snackbar'),
              ),
              Divider(
                color: Colors.blue,
                thickness: 1,
                endIndent: 0, // right padding
                indent: 0, // left padding
              ),
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text('Dialog Title'),
                        content: Text('This is the dialog content.'),
                        actions: [
                          FilledButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text('Close'),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: Text('Open Dialog'),
              ),
              DropdownButton(
                value: DropdownValue,
                items: [
                  DropdownMenuItem(child: Text('Element 1'), value: 'e1'),
                  DropdownMenuItem(child: Text('Element 2'), value: 'e2'),
                  DropdownMenuItem(child: Text('Element 3'), value: 'e3'),
                ],
                onChanged: (value) {
                  setState(() {
                    DropdownValue = value;
                  });
                },
              ),
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Name',
                ),
                onEditingComplete: () {
                  setState(() {});
                },
              ),
              Text(controller.text),
              Checkbox(
                tristate: true,
                value: isChacked,
                onChanged: (bool? value) {
                  setState(() {
                    isChacked = value;
                  });
                },
              ),
              CheckboxListTile.adaptive(
                tristate: true,
                value: isChacked,
                title: const Text('Click in ios style'),
                onChanged: (bool? value) {
                  setState(() {
                    isChacked = value;
                  });
                },
              ),
              Switch(
                value: isSwitched,
                onChanged: (bool value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),
              SwitchListTile.adaptive(
                value: isSwitched,
                onChanged: (bool value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
                title: Text('Switch in ios style'),
              ),
              Slider(
                max: 10.0,
                divisions: 10,
                value: sliderValue,
                onChanged: (double value) {
                  setState(() {
                    sliderValue = value;
                  });
                  print(value);
                },
              ),
              InkWell(
                splashColor: Colors.blue,
                child: Container(
                  width: double.infinity,
                  height: 70,
                  color: Colors.white12,
                ),
                onTap: () {
                  print('image clicked');
                },
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  foregroundColor: Colors.white,
                ),
                child: Text('Chick Me!'),
              ),
              ElevatedButton(onPressed: () {}, child: Text('Chick Me!')),
              FilledButton(onPressed: () {}, child: Text('Chick Me!')),
              TextButton(onPressed: () {}, child: Text('Chick Me!')),
              OutlinedButton(onPressed: () {}, child: Text('Chick Me!')),
              CloseButton(),
              BackButton(),
            ],
          ),
        ),
      ),
    );
  }
}
