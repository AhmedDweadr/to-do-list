import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socioal_media_app/Presentation/Homepage.dart';

import 'package:socioal_media_app/Presentation/ListPagee.dart';
import 'package:socioal_media_app/cubit/Note/UpdateNote/UpdateNoteCubit.dart';
import 'package:socioal_media_app/cubit/Note/UpdateNote/UpdateNoteState.dart';

// ignore: must_be_immutable
class Updatenote extends StatefulWidget {
  List notes = [];
  List done = [];
  String title;
  String documentId;

  Updatenote({
    super.key,
    required this.notes,
    required this.done,
    required this.documentId,
    required this.title,
  });

  @override
  State<Updatenote> createState() => _UpdatenoteState();

}

class _UpdatenoteState extends State<Updatenote> {
  final TextEditingController _controller = TextEditingController();
  final TextEditingController _dialogController = TextEditingController();
  @override
  void initState() {
    super.initState();
    

    // نحافظ إن done تكون لنفس عدد notes
    if (widget.done.length != widget.notes.length) {
      widget.done = List.generate(widget.notes.length, (index) {
        // لو فيه done جاية أصلا
        if (index < widget.done.length) {
          return widget.done[index];
        }
        // لو زيادة
        return false;
      });
    }
    _dialogController.text = widget.title;
  }

  void _addTask() {
    final task = _controller.text.trim();
    if (task.isNotEmpty) {
      setState(() {
        widget.notes.add(task);
        widget.done.add(false); // كل مهمة جديدة مش متأشرة
        _controller.clear();
      });
    }
  }

  void _showAddTaskDialog() {
    TextDirection _textDirection = TextDirection.ltr;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return BlocListener<Updatenotecubit, Updatenotestate>(
          listener: (context, state) {
            if (state is Updatenotesuccessstate) {
              Navigator.pushAndRemoveUntil(
                dialogContext,
                MaterialPageRoute(builder: (context) => Homepage()),
                (route) => false,
              );

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Note Updated Successfully")),
              );
            } else if (state is Updatenotefailurestate) {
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
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    child: const Text("Cancel"),
                  ),

                  // زر الإضافة
                  ElevatedButton(
                    onPressed: () {
                      dialogContext.read<Updatenotecubit>().UpdateNote(
                        title: _dialogController.text.trim(),
                        content: widget.notes,
                        documentId: widget.documentId,
                        done: widget.done,
                      );
                    },
                    child: const Text("Update"),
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
      tasks: widget.notes,
      done: widget.done,
      controller: _controller,
    );
  }
}
