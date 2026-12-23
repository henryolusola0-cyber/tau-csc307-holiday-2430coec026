import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'cgpa_calculator_tab.dart';
import 'unit_converter_tab.dart';

class StudentToolsHome extends StatelessWidget {
  const StudentToolsHome({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          titleSpacing: 22,
          title: const Row(
            children: [
              Icon(Icons.school_outlined, color: AppColors.blue),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Student tools',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          bottom: const TabBar(
            labelColor: AppColors.ink,
            unselectedLabelColor: Color(0xFF747A80),
            indicatorColor: AppColors.gold,
            indicatorWeight: 3,
            tabs: [
              Tab(icon: Icon(Icons.swap_horiz), text: 'Unit converter'),
              Tab(
                icon: Icon(Icons.calculate_outlined),
                text: 'CGPA calculator',
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [UnitConverterTab(), CgpaCalculatorTab()],
        ),
      ),
    );
  }
}
