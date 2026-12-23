import 'package:material_ui/material_ui.dart';

class CenteredContent extends StatelessWidget {
  final Widget child;

  const CenteredContent({super.key, required this.child});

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
