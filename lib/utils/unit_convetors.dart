// double convertWeightUnit(String unit, double value) {
//   if (unit.toLowerCase() == 'kg') {
//     // Convert kilograms to pounds
//     return value * 2.20462;
//   } else if (unit.toLowerCase() == 'lbs' || unit.toLowerCase() == 'lb') {
//     // Convert pounds to kilograms
//     return value / 2.20462;
//   } else {
//     throw ArgumentError('Unsupported unit: $unit');
//   }
// }

double convertWeightUnit(String unit, double value) {
  double result;

  if (unit.toLowerCase() == 'kg') {
    // Convert kilograms to pounds
    result = value * 2.20462;
  } else if (unit.toLowerCase() == 'lbs' || unit.toLowerCase() == 'lb') {
    // Convert pounds to kilograms
    result = value / 2.20462;
  } else {
    throw ArgumentError('Unsupported unit: $unit');
  }

  // Return the result rounded to 1 decimal
  return double.parse(result.toStringAsFixed(1));
}

// double convertHeightUnit(String unit, double value) {
//   double result;
//
//   if (unit.toLowerCase() == 'cm') {
//     // Convert centimeters to feet
//     print(value / 30.48);
//     print("((((object))))");
//
//     result = value / 30.48;
//   } else if (unit.toLowerCase() == 'ft' || unit.toLowerCase() == 'feet') {
//     // Convert feet to centimeters
//     result = value * 30.48;
//   } else {
//     throw ArgumentError('Unsupported unit: $unit');
//   }
//
//   // Extract the first decimal place value
//   return (result * 10).floorToDouble() / 10;
// }

// double convertHeightUnit(String unit, double value) {
//   if (unit.toLowerCase() == 'cm') {
//     // Convert centimeters to feet and return with one decimal
//     var x = double.parse((value / 30.48).toStringAsFixed(1));
//     print(x);
//     print(value / 30.48);
//     print("((((object))))");
//     return double.parse((value / 30.48).toStringAsFixed(1));
//   } else if (unit.toLowerCase() == 'ft' || unit.toLowerCase() == 'feet') {
//     // Convert feet to centimeters and return with one decimal
//     return double.parse((value * 30.48).toStringAsFixed(1));
//   } else {
//     throw ArgumentError('Unsupported unit: $unit');
//   }
// }





double convertHeightUnit(String unit, double value) {
  print("***");
  print(unit);
  print(value);

  double result;

  if (unit.toLowerCase() == 'cm') {
    // Convert centimeters to feet
    result = value / 30.48;  // 1 ft = 30.48 cm
  } else if (unit.toLowerCase() == 'ft' || unit.toLowerCase() == 'feet') {
    // Convert feet to centimeters
    result = value * 30.48;
  } else {
    throw ArgumentError('Unsupported unit: $unit');
  }

  // Return the result with 2 decimal places
  return double.parse(result.toStringAsFixed(2));
}

// double convertHeightUnit(String unit, double value) {
//   print("***");
//   print(unit);
//   print(value);
//   if (unit.toLowerCase() == 'cm') {
//     // Convert centimeters to feet
//     return value / 30.48;  // 1 ft = 30.48 cm
//   } else if (unit.toLowerCase() == 'ft' || unit.toLowerCase() == 'feet') {
//     // Convert feet to centimeters
//     return value * 30.48;
//   } else {
//     throw ArgumentError('Unsupported unit: $unit');
//   }
// }

