import 'package:material_ui/material_ui.dart';

import '../models/unit_category.dart';
import '../theme/app_theme.dart';
import '../utils/number_format.dart';
import '../widgets/centered_content.dart';
import '../widgets/page_heading.dart';

class UnitConverterTab extends StatefulWidget {
  const UnitConverterTab({super.key});

  @override
  State<UnitConverterTab> createState() => _UnitConverterTabState();
}

class _UnitConverterTabState extends State<UnitConverterTab> {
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

    return formatNumber(_convert(input, _category, _fromUnit, _toUnit));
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
    return CenteredContent(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        children: [
          const PageHeading(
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
                  const Icon(Icons.info_outline, color: AppColors.blue),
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
          colors: [AppColors.ink, AppColors.blue],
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
