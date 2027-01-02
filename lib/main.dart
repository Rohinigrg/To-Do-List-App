import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart' as fl;

import 'viewmodel/todo_viewmodel.dart';
import 'page/todo_page.dart';

void main() {
  runApp(
    BlocProvider(create: (context) => TodoViewModel(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo List App',

      localizationsDelegates: fl.GlobalMaterialLocalizations.delegates,

      supportedLocales: const [Locale('en', 'US')],

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),

      home: const TodoPage(),
    );
  }
}
