import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/homepage.dart';
import 'cubit/user_cubit.dart';
import 'repositories/user_repository.dart';
import 'services/user_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final userService = UserService();
    final userRepository = UserRepository(userService: userService);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Team UI',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
        ),
      ),
      home: BlocProvider(
        create: (context) => UserCubit(userRepository: userRepository)..loadUsers(),
        child: HomePage(),
      ),
    );
  }
}


