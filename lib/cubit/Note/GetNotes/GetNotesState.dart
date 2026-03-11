
import 'package:cloud_firestore/cloud_firestore.dart';

class GetNoteState {}
class GetNoteInitial extends GetNoteState {}
class GetNoteLoading extends GetNoteState {}  
class GetNoteSuccess extends GetNoteState {
  final QuerySnapshot notes;
  GetNoteSuccess(this.notes);
}
class GetNoteFailure extends GetNoteState {
  final String error;
  GetNoteFailure(this.error);
}