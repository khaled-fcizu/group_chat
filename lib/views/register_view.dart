import 'package:chat_app_v2/constants.dart';
import 'package:chat_app_v2/cubits/auth%20cubit/auth_cubit.dart';
import 'package:chat_app_v2/cubits/chat%20cubit/chat_cubit.dart';

import 'package:chat_app_v2/helpers/show_snack_bar.dart';
import 'package:chat_app_v2/views/chat_view.dart';
import 'package:chat_app_v2/widgets/custom_button.dart';
import 'package:chat_app_v2/widgets/custom_text_form_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegisterView extends StatelessWidget {
  static String id = 'register';
  String? email;

  String? password;

  GlobalKey<FormState> formKey = GlobalKey();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is RegisterLoading) {
          isLoading = true;
        } else if (state is RegisterSuccess) {
          Navigator.of(context).pushNamed(ChatView.id);
          isLoading = false;
        } else if (state is RegisterFailure) {
          showSnackBarMethod(context, state.errMessage);
          isLoading = false;
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: isLoading,
          child: Scaffold(
            backgroundColor: kPrimaryColor,
            body: Padding(
              padding: const EdgeInsets.all(10),
              child: Form(
                key: formKey,
                child: ListView(
                  children: [
                    SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            Image.asset(
                              'assets/images/message_8604203.png',
                              color: Colors.white,
                              height: 200,
                              width: 200,
                            ),
                            Text(
                              'Group Chat',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Pacifico',
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 35),
                    Text(
                      'Register',
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 15),
                    CustomTextFormField(
                      hintText: 'Email',
                      onChanged: (value) {
                        email = value;
                      },
                    ),
                    SizedBox(height: 10),
                    CustomTextFormField(
                      obscureText: true,
                      hintText: 'Password',
                      onChanged: (value) {
                        password = value;
                      },
                    ),
                    SizedBox(height: 10),
                    CustomButton(
                      buttonName: 'Login',
                      onTap: () async {
                        if (formKey.currentState!.validate()) {
                          BlocProvider.of<ChatCubit>(
                            context,
                          ).getMessages();

                          BlocProvider.of<AuthCubit>(
                            context,
                          ).userRegister(
                            email: email!,
                            password: password!,
                          );
                        }
                      },
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'already have an acount?',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 4),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Text(
                            'Sign In!',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                              color: Colors.tealAccent,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> userRegister() async {
    UserCredential user = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
          email: email!,
          password: password!,
        );
  }
}
