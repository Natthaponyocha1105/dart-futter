import 'dart:io';
import 'dart:math';

void main(){

  var random =Random();
  List<String> operator = ["+","-","*","/"];
  int no = random.nextInt(operator.length);
  var num1 = random.nextInt(21);
  var num2 = random.nextInt(21);
  
  num output = 0;

  switch (operator[no]) {
    case '+':
      output = num1 + num2;
      break;
    case '-':
      output = num1 - num2;
      break;
    case '*':
      output = num1 * num2;
      break;
    case '/':
      output = (num1 / num2);
      break;
  }

  print('$num1 ... $num2 = $output');
  var input = stdin.readLineSync();
  if(input == operator[no]){
    print("Good job KEYES");
  }else{
    print("Very YESKEEEEEEE It > ${operator[no]}");
  }
  //output = num1 + num2; 
  //print("operator[$no] : ${operator[no]}");

}