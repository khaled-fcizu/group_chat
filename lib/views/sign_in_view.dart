import 'package:chat_app_v2/blocs/auth%20bloc/auth_bloc.dart';
import 'package:chat_app_v2/constants.dart';

import 'package:chat_app_v2/cubits/chat%20cubit/chat_cubit.dart';

import 'package:chat_app_v2/helpers/show_snack_bar.dart';
import 'package:chat_app_v2/views/chat_view.dart';
import 'package:chat_app_v2/views/register_view.dart';
import 'package:chat_app_v2/widgets/custom_button.dart';
import 'package:chat_app_v2/widgets/custom_text_form_field.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SignInView extends StatelessWidget {
  static String id = 'sign in';
  String? email;

  String? password;

  bool isLoading = false;

  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is SignInLoading) {
          isLoading = true;
        } else if (state is SignInSuccess) {
          Navigator.of(context).pushNamed(ChatView.id);
          isLoading = false;
        } else if (state is SignInFailure) {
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
                              'assets/images/Chat-amico.png',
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
                      'Sign In',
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
                          BlocProvider.of<AuthBloc>(context).add(
                            SignInEvent(
                              email: email!,
                              password: password!,
                            ),
                          );
                        }
                      },
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'don\'t have an acount?',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 4),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              RegisterView.id,
                            );
                          },
                          child: Text(
                            'Sign Up!',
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
}
