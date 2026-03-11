import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socioal_media_app/cubit/Note/GetNotes/GetNotesState.dart';

class Getnotescubit extends Cubit<GetNoteState> {
  Getnotescubit() : super(GetNoteInitial());

  
  void getNotes() async {
    emit(GetNoteLoading());
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
     final user= FirebaseAuth.instance.currentUser!.uid;
      QuerySnapshot querySnapshot = await firestore.collection('notes').where('id',isEqualTo: user).get();
      emit(GetNoteSuccess(querySnapshot));
    } catch (e) {
      emit(GetNoteFailure(e.toString()));
    }
  }
}
