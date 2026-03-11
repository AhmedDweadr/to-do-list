import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socioal_media_app/Presentation/Homepage.dart';

import 'package:socioal_media_app/Presentation/ListPagee.dart';
import 'package:socioal_media_app/cubit/Note/add%20note/addNoteCubit.dart';
import 'package:socioal_media_app/cubit/Note/add%20note/addNoteState.dart';

class Addnewnote extends StatefulWidget {
  const Addnewnote({super.key});

  @override
  State<Addnewnote> createState() => _AddnewnoteState();
}

class _AddnewnoteState extends State<Addnewnote> {
  final TextEditingController _controller = TextEditingController();

  List<String> tasks = [];
  List<bool> done = [];

  void _addTask() {
    final task = _controller.text.trim();
    if (task.isNotEmpty) {
      setState(() {
        tasks.add(task);
        done.add(false); // كل مهمة جديدة مش متأشرة
        _controller.clear();
      });
    }
  }

  final TextEditingController _dialogController = TextEditingController();
  void _showAddTaskDialog() {
    TextDirection _textDirection = TextDirection.ltr;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return BlocListener<Addnotecubit, AddNoteState>(
          listener: (context, state) {
            if (state is AddNoteSuccess) {
              Navigator.pushAndRemoveUntil(
                dialogContext,
                MaterialPageRoute(builder: (context) => Homepage()),
                (route) => false,
              );

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Note Add Successfully")),
              );
            } else if (state is AddNoteFailure) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.error)));
            }
          },
          child: StatefulBuilder(
            builder: (context, setStateDialog) {
              return AlertDialog(
                title: const Text("Add Title"),
                content: TextField(
                  controller: _dialogController,
                  textDirection: _textDirection,
                  textAlign:
                      _textDirection == TextDirection.rtl
                          ? TextAlign.right
                          : TextAlign.left,
                  onChanged: (text) {
                    final isArabic = RegExp(r'^[\u0600-\u06FF]').hasMatch(text);

                    setStateDialog(() {
                      _textDirection =
                          isArabic ? TextDirection.rtl : TextDirection.ltr;
                    });
                  },
                  decoration: const InputDecoration(hintText: "Enter title..."),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    child: const Text("Cancel"),
                  ),

                  // زر الإضافةI
                  if (_dialogController.text.trim().isNotEmpty)
                    ElevatedButton(
                      onPressed: () {
                        if (_dialogController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please enter a title"),
                            ),
                          );
                          return;
                        }

                        dialogContext.read<Addnotecubit>().addNote(
                          title: _dialogController.text.trim(),
                          content: tasks,
                          done: done,
                        );
                      },
                      child: const Text("Add"),
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListPage(
      addTask: _addTask,
      showAddTaskDialog: _showAddTaskDialog,
      tasks: tasks,
      done: done,
      controller: _controller,
    );
  }
}
