import 'package:material_ui/material_ui.dart';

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
