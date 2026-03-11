import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socioal_media_app/cubit/sginIn/Signinstate.dart';

class Signincubit extends Cubit<Signinstate> {
  Signincubit() : super(Signininitial());

  void signInUser({
    required String email,
    required String password,
  }) async {
    emit(Signinloading());
    try {
      
  await FirebaseAuth.instance.signInWithEmailAndPassword(
    email: email,
    password: password,
  );
      emit(Signinsuccess());
    } catch (e) {
      emit(Signinfailure(e.toString()));
    }
  }
} 