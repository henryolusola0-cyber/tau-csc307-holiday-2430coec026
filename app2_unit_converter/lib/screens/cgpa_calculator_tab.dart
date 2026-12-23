import 'package:material_ui/material_ui.dart';

import '../models/course.dart';
import '../theme/app_theme.dart';
import '../utils/number_format.dart';
import '../widgets/centered_content.dart';
import '../widgets/page_heading.dart';

class CgpaCalculatorTab extends StatefulWidget {
  const CgpaCalculatorTab({super.key});

  @override
  State<CgpaCalculatorTab> createState() => _CgpaCalculatorTabState();
}

class _CgpaCalculatorTabState extends State<CgpaCalculatorTab> {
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
    return CenteredContent(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        children: [
          const PageHeading(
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
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              FilledButton.icon(
                key: const ValueKey('add-course-button'),
                onPressed: _addCourse,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.ink,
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
                  const Icon(Icons.lightbulb_outline, color: AppColors.gold),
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
          colors: [AppColors.ink, AppColors.blue],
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
              '${formatNumber(creditUnits)} units',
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
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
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
          foregroundColor: AppColors.ink,
          child: Text(course.grade),
        ),
        title: Text(
          course.title,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
        subtitle: Text(
          '${formatNumber(course.creditUnits)} credit units  •  '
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
          style: FilledButton.styleFrom(backgroundColor: AppColors.ink),
          child: const Text('Add course'),
        ),
      ],
    );
  }
}
