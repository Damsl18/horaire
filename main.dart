import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/course_viewmodel.dart';
import 'views/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final courseViewModel = CourseViewModel();
  await courseViewModel.loadCourses();

  runApp(
    ChangeNotifierProvider.value(
      value: courseViewModel,
      child: const HoraireCoursApp(),
    ),
  );
}

class HoraireCoursApp extends StatelessWidget {
  const HoraireCoursApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Horaire des cours',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
