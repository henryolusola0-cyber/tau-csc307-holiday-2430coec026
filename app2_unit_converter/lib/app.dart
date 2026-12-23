import 'package:material_ui/material_ui.dart';

import 'screens/student_tools_home.dart';
import 'theme/app_theme.dart';

class StudentToolsApp extends StatelessWidget {
  const StudentToolsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Tools',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const StudentToolsHome(),
    );
  }
}
