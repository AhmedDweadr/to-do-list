 import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socioal_media_app/cubit/Note/UpdateNote/UpdateNoteState.dart';

class Updatenotecubit extends Cubit<Updatenotestate> {
  
  Updatenotecubit() : super(Updatenotestate(),  );

  void UpdateNote({required String title, required List content,required String documentId,required List done}) async {
    emit(Updatenoteloadingstate());
    try {
     FirebaseFirestore firestore = FirebaseFirestore.instance;
      await firestore.collection('notes').doc(documentId).update({
        
        'content': content,
        'title': title,
        'isDone': done,
        
      });
      emit(Updatenotesuccessstate());
    } catch (e) {
      emit(Updatenotefailurestate(e.toString()));
    }
  }
  
}