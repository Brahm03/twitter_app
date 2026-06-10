import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/router/app_router.dart';
import 'core/utils/app_theme.dart';
import 'feature/home/cubit/home_cubit.dart';

class TwitterApp extends StatelessWidget {
  const TwitterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Twitter UI',
        theme: AppTheme.lightTheme,
        initialRoute: FirebaseAuth.instance.currentUser != null
          ? AppRouter.home
            : AppRouter.auth,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
