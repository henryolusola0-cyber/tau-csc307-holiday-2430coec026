import 'package:material_ui/material_ui.dart';

const _navy = Color(0xFF183653);
const _deepNavy = Color(0xFF10283F);
const _gold = Color(0xFFC5A568);
const _paper = Color(0xFFF6F3EB);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;

  ThemeData _theme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _navy,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: isDark ? const Color(0xFF121A22) : _paper,
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? const Color(0xFF121A22) : _paper,
        foregroundColor: isDark ? Colors.white : _deepNavy,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: isDark ? const Color(0xFF1D2935) : Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: isDark ? Colors.white12 : const Color(0xFFE9E2D4),
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: isDark ? Colors.white12 : const Color(0xFFEAE4D9),
        space: 1,
        thickness: 1,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Digital ID',
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: StudentProfileScreen(
        isDarkMode: isDarkMode,
        onThemeChanged: (value) => setState(() => isDarkMode = value),
      ),
    );
  }
}

class StudentProfileScreen extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const StudentProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 24,
        title: const Text(
          'Student Digital ID',
          style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.2),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                Icon(
                  isDarkMode ? Icons.dark_mode_outlined : Icons.light_mode,
                  size: 19,
                ),
                const SizedBox(width: 4),
                Semantics(
                  label: 'Toggle dark mode',
                  child: Switch.adaptive(
                    value: isDarkMode,
                    onChanged: onThemeChanged,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding = constraints.maxWidth > 700 ? 36.0 : 20.0;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  20,
                  horizontalPadding,
                  36,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _IdentityCard(isDark: isDark),
                    const SizedBox(height: 30),
                    Text(
                      'Academic record',
                      style: textTheme.headlineSmall?.copyWith(
                        color: isDark ? Colors.white : _deepNavy,
                        fontFamily: 'serif',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const _AcademicDetails(),
                    const SizedBox(height: 28),
                    Text(
                      'A little about me',
                      style: textTheme.headlineSmall?.copyWith(
                        color: isDark ? Colors.white : _deepNavy,
                        fontFamily: 'serif',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const _AboutCard(),
                    const SizedBox(height: 28),
                    Text(
                      'Contact details',
                      style: textTheme.headlineSmall?.copyWith(
                        color: isDark ? Colors.white : _deepNavy,
                        fontFamily: 'serif',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const _ContactDetails(),
                    const SizedBox(height: 24),
                    Text(
                      'STUDENT IDENTIFICATION  •  2026',
                      textAlign: TextAlign.center,
                      style: textTheme.labelSmall?.copyWith(
                        color: isDark ? Colors.white54 : _navy.withAlpha(150),
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _IdentityCard extends StatelessWidget {
  final bool isDark;

  const _IdentityCard({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_navy, _deepNavy],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _gold.withAlpha(150), width: 1),
        boxShadow: [
          BoxShadow(
            color: _deepNavy.withAlpha(isDark ? 90 : 30),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 500;
          final portrait = Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: _gold, width: 2),
            ),
            child: const CircleAvatar(
              radius: 48,
              backgroundColor: Color(0xFFF6F3EB),
              child: Icon(Icons.person, size: 56, color: _navy),
            ),
          );

          final identity = Column(
            crossAxisAlignment: isWide
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              const Text(
                'STUDENT IDENTIFICATION',
                style: TextStyle(
                  color: Color(0xFFE2C992),
                  letterSpacing: 2,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'JOHN EMMANUEL HENRY',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'serif',
                  fontSize: 25,
                  height: 1.15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'SOFTWARE ENGINEERING  •  300 LEVEL',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  letterSpacing: 1.1,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(20),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white24),
                ),
                child: const Text(
                  '24/30COEC026',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ],
          );

          if (isWide) {
            return Row(
              children: [
                portrait,
                const SizedBox(width: 26),
                Expanded(child: identity),
              ],
            );
          }

          return Column(
            children: [portrait, const SizedBox(height: 20), identity],
          );
        },
      ),
    );
  }
}

class _AcademicDetails extends StatelessWidget {
  const _AcademicDetails();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: const [
          _DetailRow(
            icon: Icons.badge_outlined,
            label: 'Matriculation number',
            value: '24/30COEC026',
          ),
          Divider(height: 1, indent: 64),
          _DetailRow(
            icon: Icons.account_balance_outlined,
            label: 'Department',
            value: 'Software Engineering',
          ),
          Divider(height: 1, indent: 64),
          _DetailRow(
            icon: Icons.school_outlined,
            label: 'Academic level',
            value: '300 Level',
          ),
        ],
      ),
    );
  }
}

class _AboutCard extends StatelessWidget {
  const _AboutCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.format_quote, color: _gold, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'I am John Emmanuel Henry, a 300-level Software Engineering '
                'student passionate about technology, programming and mobile '
                'application development. I enjoy learning new skills and '
                'building creative solutions through software.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.65,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactDetails extends StatelessWidget {
  const _ContactDetails();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: const [
          _DetailRow(
            icon: Icons.email_outlined,
            label: 'Email',
            value: 'henryolusola0@gmail.com',
          ),
          Divider(height: 1, indent: 64),
          _DetailRow(
            icon: Icons.phone_outlined,
            label: 'Phone',
            value: '08034560849',
          ),
          Divider(height: 1, indent: 64),
          _DetailRow(
            icon: Icons.code,
            label: 'GitHub',
            value: 'henryolusola0-cyber',
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: colorScheme.primary.withAlpha(18),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: colorScheme.primary, size: 21),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelMedium
                      ?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
