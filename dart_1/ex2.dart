void main(){
  int? a = null;
  int b;
  double? price ;

  b = a ?? 100;

  price ??= 5.55;
  price += 20;
  print('a = $a and b = $b , price = $price');

  /*a = 55;
  b = a ?? 100;
  print('a = $a and b = $b');*/

  
  String? fontName;
  String fontFamily;
  fontFamily = fontName ?? 'tahoma';
  print('fontName = $fontName, fontFamily = $fontFamily');
  String? name;
  name ??= 'RMUTR';
  print('Name $name');
}