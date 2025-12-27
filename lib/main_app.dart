import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_book_explorer/core/injection/env.dart';
import 'package:simple_book_explorer/core/theme/app_theme.dart';
import 'package:simple_book_explorer/features/home/bloc/book/book_bloc.dart';

import 'features/splash/splash_page.dart';

const Environment appEnvironment = Environment.development;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookBloc()..fetchBooks(),
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        home: SplashPage(),
      ),
    );
  }
}
