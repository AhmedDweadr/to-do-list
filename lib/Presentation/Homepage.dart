import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socioal_media_app/Presentation/AddNewNote.dart';
import 'package:socioal_media_app/Presentation/UpdateNote.dart';
import 'package:socioal_media_app/colors.dart';
import 'package:socioal_media_app/cubit/Note/GetNotes/GetNotesCubit.dart';
import 'package:socioal_media_app/cubit/Note/GetNotes/GetNotesState.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<Getnotescubit>().getNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "TO DO App",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),

        backgroundColor: Appcolor.primarycolor,
        actions: [
          IconButton(
            icon: Icon(Icons.logout, size: 30, color: Colors.white),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushReplacementNamed(context, 'login');
            },
          ),
        ],
      ),
      backgroundColor: Appcolor.backgroundcolor,
      body: BlocBuilder<Getnotescubit, GetNoteState>(
        builder: (context, state) {
          if (state is GetNoteLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is GetNoteFailure) {
            return Center(child: Text('Error: ${state.error}'));
          } else if (state is GetNoteSuccess) {
            List title = state.notes.docs.map((doc) => doc['title']).toList();
            List notes = state.notes.docs.map((doc) => doc['content']).toList();
            List done = state.notes.docs.map((doc) => doc['isDone']).toList();

            return ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                print(state.notes.docs[index].id);
                return Card(
                  borderOnForeground: true,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => Updatenote(
                                notes: notes[index],
                                documentId: state.notes.docs[index].id,
                                done: done[index],
                                title: title[index],
                              ),
                        ),
                      );
                    },
                    child: Card(
                      color: Colors.white,
                      child: ListTile(
                        title: Text('${title[index]}'),
                        subtitle: Text('Task details go here'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.edit,
                                color: Appcolor.primarycolor,
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) => Updatenote(
                                          notes: notes[index],
                                          documentId:
                                              state.notes.docs[index].id,
                                          done: done[index],
                                          title: title[index],
                                        ),
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                FirebaseFirestore.instance
                                    .collection("notes")
                                    .doc(state.notes.docs[index].id)
                                    .delete();

                                context.read<Getnotescubit>().getNotes();
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          } else {
            return Center(child: Text('No notes available.'));
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Addnewnote()),
          );
        },
        backgroundColor: Appcolor.primarycolor,
        foregroundColor: Colors.white,
        shape: ShapeBorder.lerp(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          .6,
        ),
        child: Icon(Icons.add),
      ),
    );
  }
}
