

class StringalCulator {

  int addString(String input){
    if(input.isEmpty) return 0;


    /* delimiterPattern :- Comma or newLine */
    String delimiterPattern = ',|\n';
    String numberString = input;


    /* Handle custom delimiter syntex:- //;\n1;2 */
     if(input.startsWith('//')){
      final splitPart = input.split('\n');
      delimiterPattern = RegExp.escape(splitPart[0].substring(2));
      numberString = splitPart.sublist(1).join('\n');
     }

     /* Split number by delimiters  */

     final tokens = numberString.split(RegExp(delimiterPattern));

     /*  Parse numbers and check for nrgatives  */

     final parsedNumber = tokens.map((e)=> int.tryParse(e) ?? 0).toList();

     final negatives = parsedNumber.where((e)=> e<0).toList();


     if(negatives.isNotEmpty){
      throw Exception('Negative numbers not allowed: ${negatives.join(',')}');
     }
     
    return parsedNumber.fold(0, (sum,n)=> sum + n);
  }
}