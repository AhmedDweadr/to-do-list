import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socioal_media_app/colors.dart';
import 'package:socioal_media_app/cubit/sginIn/SignInCubit.dart';
import 'package:socioal_media_app/cubit/sginIn/Signinstate.dart';


class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: BlocListener<Signincubit, Signinstate>(
            listener: (context, state) {
              if (state is Signinsuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Login Successful!')),
                );
                Navigator.pushReplacementNamed(context, 'homepage');
              } else if (state is Signinfailure) {
                AwesomeDialog(
                  context: context,
                  dialogType: DialogType.error,
                  title: 'Login Failed',
                  desc: "Enter valid email and password",
                  btnOkOnPress: () {},
                ).show();
              }
            },
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "NILEBOOK",
                    style: TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      color: Appcolor.primarycolor,
                    ),
                  ),
                  const Icon(
                    Icons.lock,
                    size: 100,
                    color: Appcolor.primarycolor,
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    "Welcome Back, you've been missed!",
                    style: TextStyle(fontSize: 15, color: Colors.grey),
                  ),
                  const SizedBox(height: 30),

                  // Email
                  TextFormField(
                    controller: email,
                    decoration: InputDecoration(
                      labelText: "Email",
                      labelStyle: const TextStyle(
                        fontSize: 21,
                        color: Colors.grey,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 20,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 10),

                  // Password
                  TextFormField(
                    controller: password,
                    obscureText: _obscureText,
                    decoration: InputDecoration(
                      labelText: "Password",
                      labelStyle: const TextStyle(
                        fontSize: 21,
                        color: Colors.grey,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscureText = !_obscureText;
                          });
                        },
                        icon: Icon(
                          _obscureText
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                      filled: true,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 20,
                      ),
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Login Button
                  BlocBuilder<Signincubit, Signinstate>(
                    builder: (context, state) {
                      if (state is Signinloading) {
                        return const CircularProgressIndicator();
                      }
                      return SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Appcolor.primarycolor,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                          onPressed: () async {
                            context.read<Signincubit>().signInUser(
                              email: email.text.trim(),
                              password: password.text.trim(),
                            );
                          },
                          child:
                          // StreamBuilder(
                          //   stream:
                          //       FirebaseFirestore.instance
                          //           .collection("users")
                          //           .snapshots(),
                          //   builder: (context, snapshot) {
                          //     if (snapshot.hasData) {
                          //       final docs = snapshot.data!.docs;
                          //       print(docs[1].data());
                          //       return Text(
                          //         "Login (${docs.length})",
                          //         style: const TextStyle(
                          //           fontSize: 18,
                          //           color: Colors.white,
                          //         ),
                          //       );
                          //     } else {
                          //       return const Text(
                          //         "Login",
                          //         style: TextStyle(
                          //           fontSize: 18,
                          //           color: Colors.white,
                          //         ),
                          //       );
                          //     }
                          //   },
                          const Text(
                            "Login",
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 15),

                  // Register
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account? "),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, 'register');
                        },
                        child: const Text(
                          "Register",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
