double convertWeightUnit(String unit, double value) {
  if (unit.toLowerCase() == 'kg') {
    // Convert kilograms to pounds
    return value * 2.20462;
  } else if (unit.toLowerCase() == 'lbs' || unit.toLowerCase() == 'lb') {
    // Convert pounds to kilograms
    return value / 2.20462;
  } else {
    throw ArgumentError('Unsupported unit: $unit');
  }
}



double convertHeightUnit(String unit, double value) {
  print(unit);
  print(value);
  if (unit.toLowerCase() == 'cm') {
    // Convert centimeters to feet
    return value / 30.48;  // 1 ft = 30.48 cm
  } else if (unit.toLowerCase() == 'ft' || unit.toLowerCase() == 'feet') {
    // Convert feet to centimeters
    return value * 30.48;
  } else {
    throw ArgumentError('Unsupported unit: $unit');
  }
}
