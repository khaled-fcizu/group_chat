import 'package:chat_app_v2/blocs/auth%20bloc/auth_bloc.dart';
import 'package:chat_app_v2/cubits/auth%20cubit/auth_cubit.dart';
import 'package:chat_app_v2/cubits/chat%20cubit/chat_cubit.dart';

import 'package:chat_app_v2/firebase_options.dart';
import 'package:chat_app_v2/views/chat_view.dart';
import 'package:chat_app_v2/views/register_view.dart';
import 'package:chat_app_v2/views/sign_in_view.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => ChatCubit()),
        BlocProvider(create: (context) => AuthBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: false),
        routes: {
          SignInView.id: (context) => SignInView(),
          RegisterView.id: (context) => RegisterView(),
          ChatView.id: (context) => ChatView(),
        },
        initialRoute: SignInView.id,
      ),
    );
  }
}
