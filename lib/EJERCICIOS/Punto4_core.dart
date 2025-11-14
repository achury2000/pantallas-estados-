// ignore_for_file: avoid_print
/// Define los tipos de unidades de temperatura.
enum TemperatureUnit { celsius, fahrenheit, kelvin }

class TemperatureConverter {
  final double value;
  final TemperatureUnit fromUnit;

  TemperatureConverter(this.value, this.fromUnit);

  double convertTo(TemperatureUnit toUnit) {
    double celsius = _convertToCelsius(value, fromUnit);
    return _convertFromCelsius(celsius, toUnit);
  }

  double _convertToCelsius(double temp, TemperatureUnit unit) {
    switch (unit) {
      case TemperatureUnit.celsius:
        return temp;
      case TemperatureUnit.fahrenheit:
        return (temp - 32) * 5 / 9;
      case TemperatureUnit.kelvin:
        return temp - 273.15;
    }
  }

  double _convertFromCelsius(double celsius, TemperatureUnit unit) {
    switch (unit) {
      case TemperatureUnit.celsius:
        return celsius;
      case TemperatureUnit.fahrenheit:
        return (celsius * 9 / 5) + 32;
      case TemperatureUnit.kelvin:
        return celsius + 273.15;
    }
  }

  String toStringAs(TemperatureUnit toUnit) {
    final result = convertTo(toUnit);
    final unitSymbol = _getUnitSymbol(toUnit);
    final fromSymbol = _getUnitSymbol(fromUnit);
    return '${value.toStringAsFixed(2)}$fromSymbol = ${result.toStringAsFixed(2)}$unitSymbol';
  }

  String _getUnitSymbol(TemperatureUnit unit) {
    switch (unit) {
      case TemperatureUnit.celsius:
        return '°C';
      case TemperatureUnit.fahrenheit:
        return '°F';
      case TemperatureUnit.kelvin:
        return 'K';
    }
  }
}

void demoPunto4() {
  final c1 = TemperatureConverter(25.0, TemperatureUnit.celsius);
  print(c1.toStringAs(TemperatureUnit.fahrenheit));
  print(c1.toStringAs(TemperatureUnit.kelvin));

  final f1 = TemperatureConverter(32.0, TemperatureUnit.fahrenheit);
  print(f1.toStringAs(TemperatureUnit.celsius));
  print(f1.toStringAs(TemperatureUnit.kelvin));

  final k1 = TemperatureConverter(273.15, TemperatureUnit.kelvin);
  print(k1.toStringAs(TemperatureUnit.celsius));
  print(k1.toStringAs(TemperatureUnit.fahrenheit));

  final f2 = TemperatureConverter(-40.0, TemperatureUnit.fahrenheit);
  print(f2.toStringAs(TemperatureUnit.celsius));
}

void main(List<String> args) {
  demoPunto4();
}
