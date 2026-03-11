import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socioal_media_app/Presentation/Homepage.dart';
import 'package:socioal_media_app/Presentation/Login.dart';
import 'package:socioal_media_app/Presentation/Register.dart';
import 'package:socioal_media_app/cubit/Note/GetNotes/GetNotesCubit.dart';
import 'package:socioal_media_app/cubit/Note/UpdateNote/UpdateNoteCubit.dart';
import 'package:socioal_media_app/cubit/Note/add%20note/addNoteCubit.dart';
import 'package:socioal_media_app/cubit/sginIn/SignInCubit.dart';
import 'package:socioal_media_app/cubit/signup/RegesrerCubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => RegisterCubit()),
        BlocProvider(create: (_) => Signincubit()),
        BlocProvider(create: (_) => Addnotecubit()),
        BlocProvider(create: (_) => Getnotescubit()),
        BlocProvider(create: (_) => Updatenotecubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  void initState() {
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user == null) {
        print('User is currently signed out!');
      } else {
        print('User is signed in!');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      routes: {
        'login': (context) => Login(),
        'register': (context) => Register(),
        'homepage': (context) => Homepage(),
      },
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

      home: (FirebaseAuth.instance.currentUser == null) ? Login() : Homepage(),
    );
  }
}
