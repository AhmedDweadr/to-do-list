 import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socioal_media_app/cubit/Note/add%20note/addNoteState.dart';

class Addnotecubit extends Cubit<AddNoteState> {
  Addnotecubit() : super(AddNoteInitial());

  void addNote({required String title, required List content, required List done}) async {
    emit(AddNoteLoading());
    try {
     FirebaseFirestore firestore = FirebaseFirestore.instance;
      await firestore.collection('notes').add({
        'id': FirebaseAuth.instance.currentUser?.uid,
        'title': title,
        'content': content,
        'isDone': done,
        
      });
      
      emit(AddNoteSuccess());
    } catch (e) {
      emit(AddNoteFailure(e.toString()));
    }
  }
  
}