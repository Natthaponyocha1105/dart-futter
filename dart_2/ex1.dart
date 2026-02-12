import 'dart:math';

void main(){
  myf1();
  int number = myf2(20);
  print("number = ${number}");//0-20
  print("number = ${myf2(15,'RMUTR',10)}");//10-15

  number = myf3(max:100 , min:90);
  print('number = ${number}');
  print('number = ${myf3(min:2)}');
  print('number = ${myf3()}');

}

void myf1() => print("Hello Monday..");
int myf2(int max,[String name='MyF2',int min=0]) => min + Random().nextInt(max-min+1);
int myf3({int min = 5, max = 10}) => min + Random().nextInt(max-min+1);

/*int myf3({int? min, int? max}){
  min = min ?? 5;
  max = max ?? 10;
  return min + Random().nextInt(max-min+1);
}*/



/*void myf1(){
  print("Hello Monday..");
}*/

/*int myf2(int max,[String name='MyF2',int min=0]){

  int num = min + Random().nextInt(max-min+1);
  return num;
}*/


