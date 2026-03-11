import 'package:flutter/material.dart';

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  String? selectedValue;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Widget')),
      body: Card(
        color: Colors.amber,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50.0),
        ),
        child: Column(
          children: [
            Radio(
              value: "ddoo",
              groupValue: selectedValue,
              onChanged: (val) {
                selectedValue = val;
                setState(() {});
              },
            ),
            Radio(
              value: "ddd",
              groupValue: selectedValue,
              onChanged: (val) {
                selectedValue = val;
                setState(() {});
              },
            ),
          ],
        ),
      ),
    );
  }
}
