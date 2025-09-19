import 'part2.dart';
// this is running part for the second exercise
void main() {
  var data = [
    1,
    [2, 3, 4],
    {'a': 5, 'b': ["ab", 7]},
    (first: 8, second: "c"),
    {'c': (first: 10, second: ["xy", 12])},
    "z",
    13.5,
    [14, {'d': 15, 'e': (first: "p", second: 17)}]
  ];
  print("Total sum: ${sumNested(data)}");
}

// this is running part for the first exercise
/*
void main() {

  print(numberToWords(0));
  print(numberToWords(6));
  print(numberToWords(42));
  print(numberToWords(123));
  print(numberToWords(900));
  print(numberToWords(8379));
  print(numberToWords(1000001));
  print(numberToWords(999999999));
}
*/
String numberToWords(int number) {
  if (number < 0 || number > 999999999) {
    throw ArgumentError("The number must be between 0 and 999,999,999");
  }

  if (number == 0) {
    return "zero";
  }
    String result = "";

    int millions = number ~/ 1000000;
    int thousands = (number % 1000000) ~/ 1000;
    int remainder = number % 1000;

    if (millions > 0) {
      result += "${convertHundreds(millions)} million";
    }

    if (thousands > 0) {
      if (result.isNotEmpty) {
        result += " ";
      }
      result += "${convertHundreds(thousands)} thousand";
    }

    if (remainder > 0) {
      if (result.isNotEmpty) {
        result += " ";
      }
      result += convertHundreds(remainder);
    }

    return result.trim();

}

String convertHundreds(int number) {
  String result = "";

  int hundreds = number ~/ 100;
  int remainder = number % 100;

  if (hundreds > 0) {
    result += "${units[hundreds]} hundred";
    if (remainder > 0) result += " ";
  }

  if (remainder > 0) {
    result += convertTens(remainder);
  }

  return result;
}

String convertTens(int number) {
  if (number < 20) {
    return units[number];
  } else {
    int tensPart = number ~/ 10;
    int unitPart = number % 10;

    if (unitPart == 0) {
      return tens[tensPart];
    } else {
      return "${tens[tensPart]} ${units[unitPart]}";
    }
  }
}

List<String> units = [
  "", "one", "two", "three", "four", "five", "six",
  "seven", "eight", "nine", "ten", "eleven", "twelve",
  "thirteen", "fourteen", "fifteen", "sixteen", "seventeen",
  "eighteen", "nineteen"
];

List<String> tens = [
  "", "", "twenty", "thirty", "forty", "fifty",
  "sixty", "seventy", "eighty", "ninety"
];
