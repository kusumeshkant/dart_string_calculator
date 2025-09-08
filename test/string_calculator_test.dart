import 'package:string_calculator/string_calculator.dart';
import 'package:test/test.dart';

void main() {
  final calc = StringalCulator();

  test('Empty string returns 0', () {
    expect(calc.addString(""), equals(0));
  });

  test('Single number returns itself', () {
    expect(calc.addString("1"), equals(1));
  });

  test('Two numbers comma separated', () {
    expect(calc.addString("1,5"), equals(6));
  });

  test('Handles multiple numbers', () {
    expect(calc.addString("1,2,3,4"), equals(10));
  });

  test('Handles newlines as delimiters', () {
    expect(calc.addString("1\n2,3"), equals(6));
  });

  test('Handles custom delimiter ;', () {
    expect(calc.addString("//;\n1;2"), equals(3));
  });

  test('Handles custom delimiter |', () {
    expect(calc.addString("//|\n2|3|4"), equals(9));
  });

  test('Throws exception for negative number', () {
  expect(
    () => calc.addString("1,-2,3"),
    throwsA(
      predicate((e) => e is Exception && e.toString().contains('-2'))
    ),
  );
});

 test('Throws exception with all negative numbers listed', () {
  expect(
    () => calc.addString("1,-2,3,-4"),
    throwsA(
      predicate((e) => e is Exception && e.toString().contains('-2,-4'))
    ),
  );
});
}
