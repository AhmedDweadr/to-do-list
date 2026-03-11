import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socioal_media_app/cubit/signup/regesterState.dart';

class RegisterCubit extends Cubit<Regesterstate> {
  RegisterCubit() : super(Regesterinitial());

  void registerUser({required String email, required String password}) async {
    emit(Regesterloading());
    try {
      var auth = FirebaseAuth.instance;

      // تسجيل المستخدم
      await auth.createUserWithEmailAndPassword(email: email, password: password);

      

      print("✅ User registered successfully");
      emit(Regestersuccess());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('⚠️ The password provided is too weak.');
        emit(Regesterfailure('The password provided is too weak.'));
      } else if (e.code == 'email-already-in-use') {
        print('⚠️ The account already exists for that email.');
        emit(Regesterfailure('The account already exists for that email.'));
      } else if (e.code == 'invalid-email') {
        print('⚠️ The email address is badly formatted.');
        emit(Regesterfailure('Invalid email format.'));
      } else {
        emit(Regesterfailure(e.message ?? 'Unknown error'));
      }
    } catch (e) {
      emit(Regesterfailure(e.toString()));
    }
  }
}
