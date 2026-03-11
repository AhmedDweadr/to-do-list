import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socioal_media_app/colors.dart';
import 'package:socioal_media_app/cubit/signup/RegesrerCubit.dart';
import 'package:socioal_media_app/cubit/signup/regesterState.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController fullName = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "NILEBOOK",
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Appcolor.primarycolor,
                ),
              ),
              Icon(Icons.person, size: 100, color: Appcolor.primarycolor),
              const SizedBox(height: 30),
              Text(
                "Let's Make A New Account",
                style: TextStyle(fontSize: 15, color: Appcolor.primarycolor),
              ),
              const SizedBox(height: 30),

              // 🔹 Name field
              _buildTextField(fullName, "Name"),

              const SizedBox(height: 12),

              // 🔹 Email field
              _buildTextField(email, "Email", type: TextInputType.emailAddress),

              const SizedBox(height: 12),

              // 🔹 Password field
              _buildTextField(password, "Password", isPassword: true),

              const SizedBox(height: 25),

              // 🔹 Register button + BlocBuilder
              BlocConsumer<RegisterCubit, Regesterstate>(
                listener: (context, state) {
                  if (state is Regestersuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Account created successfully!"),
                      ),
                    );
                    Navigator.pushReplacementNamed(context, 'homepage');
                  } else if (state is Regesterfailure) {
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.error,
                      borderSide: const BorderSide(
                        color: Colors.green,
                        width: 2,
                      ),
                      width: 280,
                      buttonsBorderRadius: const BorderRadius.all(
                        Radius.circular(2),
                      ),
                      dismissOnTouchOutside: true,
                      dismissOnBackKeyPress: false,
                      onDismissCallback: (type) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Dismissed by $type')),
                        );
                      },
                      headerAnimationLoop: false,
                      animType: AnimType.bottomSlide,
                      title: 'INFO',
                      desc: 'enter valid email and password',
                      showCloseIcon: true,
                      btnCancelOnPress: () {},
                      btnOkOnPress: () {},
                    ).show();
                  }
                },
                builder: (context, state) {
                  if (state is Regesterloading) {
                    return const CircularProgressIndicator();
                  }

                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Appcolor.primarycolor,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      onPressed: () {
                        context.read<RegisterCubit>().registerUser(
                          email: email.text.trim(),
                          password: password.text.trim(),
                        );
                      },
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 15),

              // 🔹 Navigate to Login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account? "),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, 'login');
                    },
                    child: Text(
                      "Log in",
                      style: TextStyle(color: Appcolor.primarycolor),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🧱 Text Field Builder Widget
  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    bool isPassword = false,
    TextInputType? type,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: type,
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          fontSize: 21,
          color: Color.fromARGB(255, 85, 83, 83),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 20,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
      validator: (value) => value!.isEmpty ? "Enter your $label" : null,
    );
  }
}
