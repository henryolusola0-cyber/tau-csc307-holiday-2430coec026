import 'package:material_ui/material_ui.dart';

const _ink = Color(0xFF19344F);
const _blue = Color(0xFF426B91);
const _gold = Color(0xFFC5A568);
const _canvas = Color(0xFFF5F3EE);

void main() {
  runApp(const StudentToolsApp());
}

class StudentToolsApp extends StatelessWidget {
  const StudentToolsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Tools',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: _ink),
        scaffoldBackgroundColor: _canvas,
        appBarTheme: const AppBarTheme(
          backgroundColor: _canvas,
          foregroundColor: _ink,
          surfaceTintColor: Colors.transparent,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFE7E2D8)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFFAF9F6),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE3DED4)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE3DED4)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _blue, width: 1.5),
          ),
        ),
      ),
      home: const StudentToolsHome(),
    );
  }
}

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
              Icon(Icons.school_outlined, color: _blue),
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
            labelColor: _ink,
            unselectedLabelColor: Color(0xFF747A80),
            indicatorColor: _gold,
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
          children: [_UnitConverterTab(), _CgpaCalculatorTab()],
        ),
      ),
    );
  }
}

enum UnitCategory { temperature, length, weight }

extension UnitCategoryDetails on UnitCategory {
  String get label => switch (this) {
    UnitCategory.temperature => 'Temperature',
    UnitCategory.length => 'Length',
    UnitCategory.weight => 'Weight',
  };

  IconData get icon => switch (this) {
    UnitCategory.temperature => Icons.thermostat_outlined,
    UnitCategory.length => Icons.straighten,
    UnitCategory.weight => Icons.monitor_weight_outlined,
  };

  List<String> get units => switch (this) {
    UnitCategory.temperature => [
      'Celsius (°C)',
      'Fahrenheit (°F)',
      'Kelvin (K)',
    ],
    UnitCategory.length => ['Meters (m)', 'Feet (ft)', 'Centimeters (cm)'],
    UnitCategory.weight => ['Kilograms (kg)', 'Pounds (lb)', 'Grams (g)'],
  };
}

class _UnitConverterTab extends StatefulWidget {
  const _UnitConverterTab();

  @override
  State<_UnitConverterTab> createState() => _UnitConverterTabState();
}

class _UnitConverterTabState extends State<_UnitConverterTab> {
  final _valueController = TextEditingController();
  UnitCategory _category = UnitCategory.length;
  String _fromUnit = 'Meters (m)';
  String _toUnit = 'Feet (ft)';

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  String? get _result {
    final input = double.tryParse(_valueController.text.trim());
    if (input == null ||
        !_category.units.contains(_fromUnit) ||
        !_category.units.contains(_toUnit)) {
      return null;
    }

    final converted = _convert(input, _category, _fromUnit, _toUnit);
    return _formatNumber(converted);
  }

  void _changeCategory(UnitCategory? category) {
    if (category == null) return;
    setState(() {
      _category = category;
      _fromUnit = category.units.first;
      _toUnit = category.units[1];
    });
  }

  void _swapUnits() {
    setState(() {
      final oldFrom = _fromUnit;
      _fromUnit = _toUnit;
      _toUnit = oldFrom;
    });
  }

  double _convert(double value, UnitCategory category, String from, String to) {
    if (from == to) return value;

    switch (category) {
      case UnitCategory.temperature:
        final celsius = switch (from) {
          'Fahrenheit (°F)' => (value - 32) * 5 / 9,
          'Kelvin (K)' => value - 273.15,
          _ => value,
        };
        return switch (to) {
          'Fahrenheit (°F)' => celsius * 9 / 5 + 32,
          'Kelvin (K)' => celsius + 273.15,
          _ => celsius,
        };
      case UnitCategory.length:
        final meters = switch (from) {
          'Feet (ft)' => value / 3.28084,
          'Centimeters (cm)' => value / 100,
          _ => value,
        };
        return switch (to) {
          'Feet (ft)' => meters * 3.28084,
          'Centimeters (cm)' => meters * 100,
          _ => meters,
        };
      case UnitCategory.weight:
        final kilograms = switch (from) {
          'Pounds (lb)' => value / 2.2046226218,
          'Grams (g)' => value / 1000,
          _ => value,
        };
        return switch (to) {
          'Pounds (lb)' => kilograms * 2.2046226218,
          'Grams (g)' => kilograms * 1000,
          _ => kilograms,
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    return _CenteredContent(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        children: [
          const _PageHeading(
            eyebrow: 'EVERYDAY CONVERSIONS',
            title: 'Convert with confidence.',
            subtitle: 'Quick answers for class, study and life.',
          ),
          const SizedBox(height: 22),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<UnitCategory>(
                    key: const ValueKey('category-dropdown'),
                    initialValue: _category,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Category',
                      prefixIcon: Icon(Icons.tune),
                    ),
                    items: UnitCategory.values
                        .map(
                          (category) => DropdownMenuItem(
                            value: category,
                            child: Text(category.label),
                          ),
                        )
                        .toList(),
                    onChanged: _changeCategory,
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    key: const ValueKey('unit-value-input'),
                    controller: _valueController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Value to convert',
                      hintText: 'Enter a number',
                      prefixIcon: Icon(Icons.edit_outlined),
                    ),
                  ),
                  const SizedBox(height: 18),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final fromDropdown = _unitDropdown(
                        label: 'From',
                        value: _fromUnit,
                        keyName: 'from-unit-dropdown',
                        onChanged: (unit) {
                          if (unit != null) setState(() => _fromUnit = unit);
                        },
                      );
                      final toDropdown = _unitDropdown(
                        label: 'To',
                        value: _toUnit,
                        keyName: 'to-unit-dropdown',
                        onChanged: (unit) {
                          if (unit != null) setState(() => _toUnit = unit);
                        },
                      );
                      final swapButton = IconButton.filledTonal(
                        key: const ValueKey('swap-units-button'),
                        tooltip: 'Swap units',
                        onPressed: _swapUnits,
                        icon: Icon(
                          constraints.maxWidth < 440
                              ? Icons.swap_vert
                              : Icons.swap_horiz,
                        ),
                      );

                      if (constraints.maxWidth < 440) {
                        return Column(
                          children: [
                            fromDropdown,
                            const SizedBox(height: 8),
                            swapButton,
                            const SizedBox(height: 8),
                            toDropdown,
                          ],
                        );
                      }

                      return Row(
                        children: [
                          Expanded(child: fromDropdown),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: swapButton,
                          ),
                          Expanded(child: toDropdown),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _ConversionResult(
            category: _category,
            value: _result,
            fromUnit: _fromUnit,
            toUnit: _toUnit,
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.info_outline, color: _blue),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Temperature, length and weight conversions are '
                      'calculated instantly as you type.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        height: 1.45,
                        color: const Color(0xFF59636D),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _unitDropdown({
    required String label,
    required String value,
    required String keyName,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      key: ValueKey(keyName),
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: label),
      items: _category.units
          .map((unit) => DropdownMenuItem(value: unit, child: Text(unit)))
          .toList(),
      onChanged: onChanged,
    );
  }
}

class _ConversionResult extends StatelessWidget {
  final UnitCategory category;
  final String? value;
  final String fromUnit;
  final String toUnit;

  const _ConversionResult({
    required this.category,
    required this.value,
    required this.fromUnit,
    required this.toUnit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_ink, _blue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(22),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(category.icon, color: const Color(0xFFE4CD9B)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'RESULT',
                  style: TextStyle(
                    color: Color(0xFFE4CD9B),
                    letterSpacing: 1.8,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value == null ? 'Enter a value to begin' : '$value $toUnit',
                  key: const ValueKey('conversion-result'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (value != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'From $fromUnit',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CgpaCalculatorTab extends StatefulWidget {
  const _CgpaCalculatorTab();

  @override
  State<_CgpaCalculatorTab> createState() => _CgpaCalculatorTabState();
}

class _CgpaCalculatorTabState extends State<_CgpaCalculatorTab> {
  final List<Course> _courses = [];

  double get _totalCredits =>
      _courses.fold(0, (total, course) => total + course.creditUnits);

  double get _gpa {
    if (_totalCredits == 0) return 0;
    final totalPoints = _courses.fold(
      0.0,
      (total, course) => total + course.creditUnits * course.gradePoint,
    );
    return totalPoints / _totalCredits;
  }

  Future<void> _addCourse() async {
    final course = await showDialog<Course>(
      context: context,
      builder: (context) => const _AddCourseDialog(),
    );
    if (course == null || !mounted) return;
    setState(() => _courses.add(course));
  }

  void _removeCourse(Course course) {
    setState(() => _courses.remove(course));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${course.title} removed'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _CenteredContent(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        children: [
          const _PageHeading(
            eyebrow: 'ACADEMIC PLANNER',
            title: 'Know where you stand.',
            subtitle:
                'Add your courses to calculate your GPA on a 5-point scale.',
          ),
          const SizedBox(height: 22),
          _GpaSummary(gpa: _gpa, creditUnits: _totalCredits),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Your courses',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
                ),
              ),
              FilledButton.icon(
                key: const ValueKey('add-course-button'),
                onPressed: _addCourse,
                style: FilledButton.styleFrom(
                  backgroundColor: _ink,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.add),
                label: const Text('Add course'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_courses.isEmpty)
            const _EmptyCourses()
          else
            ..._courses.map(
              (course) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _CourseTile(
                  course: course,
                  onRemove: () => _removeCourse(course),
                ),
              ),
            ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_outline, color: _gold),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Grade points: A = 5, B = 4, C = 3, D = 2, E = 1, F = 0. '
                      'Your GPA is weighted by each course credit unit.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        height: 1.45,
                        color: const Color(0xFF59636D),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GpaSummary extends StatelessWidget {
  final double gpa;
  final double creditUnits;

  const _GpaSummary({required this.gpa, required this.creditUnits});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_ink, _blue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.auto_graph, color: Color(0xFFE4CD9B), size: 30),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'CURRENT GPA',
                  style: TextStyle(
                    color: Color(0xFFE4CD9B),
                    letterSpacing: 1.8,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${gpa.toStringAsFixed(2)} / 5.00',
                  key: const ValueKey('gpa-value'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(20),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${_formatNumber(creditUnits)} units',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyCourses extends StatelessWidget {
  const _EmptyCourses();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
        child: Column(
          children: [
            Icon(
              Icons.menu_book_outlined,
              size: 34,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 10),
            const Text(
              'No courses added yet',
              style: TextStyle(fontWeight: FontWeight.w700, color: _ink),
            ),
            const SizedBox(height: 4),
            const Text(
              'Add a course to see your GPA update.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF747A80)),
            ),
          ],
        ),
      ),
    );
  }
}

class _CourseTile extends StatelessWidget {
  final Course course;
  final VoidCallback onRemove;

  const _CourseTile({required this.course, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.only(left: 16, right: 8),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFEAF0F5),
          foregroundColor: _ink,
          child: Text(course.grade),
        ),
        title: Text(
          course.title,
          style: const TextStyle(fontWeight: FontWeight.w700, color: _ink),
        ),
        subtitle: Text(
          '${_formatNumber(course.creditUnits)} credit units  •  '
          '${course.gradePoint.toStringAsFixed(0)} grade points',
        ),
        trailing: IconButton(
          key: ValueKey('remove-${course.title}'),
          tooltip: 'Remove ${course.title}',
          onPressed: onRemove,
          icon: const Icon(Icons.delete_outline, color: Color(0xFF9A4E4E)),
        ),
      ),
    );
  }
}

class _AddCourseDialog extends StatefulWidget {
  const _AddCourseDialog();

  @override
  State<_AddCourseDialog> createState() => _AddCourseDialogState();
}

class _AddCourseDialogState extends State<_AddCourseDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _creditController = TextEditingController();
  String _grade = 'A';

  @override
  void dispose() {
    _titleController.dispose();
    _creditController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final creditUnits = double.parse(_creditController.text.trim());
    Navigator.of(context).pop(
      Course(
        title: _titleController.text.trim(),
        creditUnits: creditUnits,
        grade: _grade,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add a course'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                key: const ValueKey('course-title-input'),
                controller: _titleController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'Course title'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a course title'
                    : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                key: const ValueKey('course-credit-input'),
                controller: _creditController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Credit units',
                  hintText: 'e.g. 3',
                ),
                validator: (value) {
                  final credits = double.tryParse(value?.trim() ?? '');
                  if (credits == null) return 'Enter a valid number';
                  if (!credits.isFinite || credits <= 0) {
                    return 'Credit units must be greater than zero';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                key: const ValueKey('course-grade-dropdown'),
                initialValue: _grade,
                decoration: const InputDecoration(labelText: 'Grade'),
                items: const ['A', 'B', 'C', 'D', 'E', 'F']
                    .map(
                      (grade) =>
                          DropdownMenuItem(value: grade, child: Text(grade)),
                    )
                    .toList(),
                onChanged: (grade) {
                  if (grade != null) setState(() => _grade = grade);
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const ValueKey('confirm-course-button'),
          onPressed: _submit,
          style: FilledButton.styleFrom(backgroundColor: _ink),
          child: const Text('Add course'),
        ),
      ],
    );
  }
}

class Course {
  final String title;
  final double creditUnits;
  final String grade;

  const Course({
    required this.title,
    required this.creditUnits,
    required this.grade,
  });

  double get gradePoint => switch (grade) {
    'A' => 5,
    'B' => 4,
    'C' => 3,
    'D' => 2,
    'E' => 1,
    _ => 0,
  };
}

class _PageHeading extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;

  const _PageHeading({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: _blue,
            letterSpacing: 1.8,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: const Color(0xFF747A80), height: 1.4),
        ),
      ],
    );
  }
}

class _CenteredContent extends StatelessWidget {
  final Widget child;

  const _CenteredContent({required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: child,
      ),
    );
  }
}

String _formatNumber(double value) {
  if (!value.isFinite) return '—';
  return value.toStringAsFixed(4).replaceFirst(RegExp(r'\.?0+$'), '');
}
