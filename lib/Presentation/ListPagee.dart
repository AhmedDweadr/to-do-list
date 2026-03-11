import 'package:flutter/material.dart';
import 'package:socioal_media_app/Presentation/Homepage.dart';
import 'package:socioal_media_app/colors.dart';

// ignore: must_be_immutable
class ListPage extends StatefulWidget {
  final TextEditingController controller;
  List tasks = [];
  List done = [];
  final VoidCallback addTask;
  final VoidCallback showAddTaskDialog;
  ListPage({
    super.key,
    required this.tasks,
    required this.done,
    required this.addTask,
    required this.showAddTaskDialog,
    required this.controller,
  });

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  TextDirection _textDirection = TextDirection.ltr;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() {
      final text = widget.controller.text;
      if (text.isNotEmpty) {
        final isArabic = RegExp(r'^[\u0600-\u06FF]').hasMatch(text);
        setState(() {
          _textDirection = isArabic ? TextDirection.rtl : TextDirection.ltr;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            widget.showAddTaskDialog();
          },
        ),
        title: const Text(
          "ADD TASK",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Appcolor.primarycolor,
        actions: [
          IconButton(
            icon: const Icon(Icons.save, size: 30, color: Colors.white),
            onPressed: () {
              widget.showAddTaskDialog();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextFormField(
                controller: widget.controller,
                textDirection: _textDirection,
                textAlign:
                    _textDirection == TextDirection.rtl
                        ? TextAlign.right
                        : TextAlign.left,
                decoration: InputDecoration(
                  labelText: "Add Your Task",
                  labelStyle: const TextStyle(
                    fontSize: 21,
                    color: Color.fromARGB(255, 85, 83, 83),
                  ),
                  suffix: IconButton(
                    onPressed: widget.addTask,
                    icon: Icon(
                      Icons.add_task,
                      size: 30,
                      color: Appcolor.primarycolor,
                    ),
                  ),
                  filled: true,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 20,
                  ),
                  fillColor: Colors.white,
                  border: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.tasks.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    ListTile(
                      title: Text(
                        widget.tasks[index],
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          decoration:
                              widget.done[index]
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,

                        children: [
                          Checkbox(
                            value: widget.done[index],
                            activeColor: Appcolor.primarycolor,
                            onChanged: (value) {
                              setState(() {
                                widget.done[index] = value!;
                              });
                            },
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                widget.tasks.removeAt(index);
                                widget.done.removeAt(index);
                              });
                            },
                            icon: Icon(Icons.delete_rounded, color: Colors.red),
                          ),
                        ],
                      ),
                    ),

                    const Divider(),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
