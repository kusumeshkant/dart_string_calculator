import 'package:string_calculator/string_calculator.dart';

void main(List<String> arguments) {
  final calc = StringalCulator();

  print('Sum of ""       : ${calc.addString("")}');
  print('Sum of "1"      : ${calc.addString("1")}');
  print('Sum of "1,2,3"  : ${calc.addString("1,2,3")}');
  print('Sum of "1\n2,3" : ${calc.addString("1\n2,3")}');
  print('Sum of "//;\n1;2": ${calc.addString("//;\n1;2")}');
}