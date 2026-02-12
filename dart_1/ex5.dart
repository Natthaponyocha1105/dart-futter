import 'dart:math';

void main(){
  double xsample;

  var rand = Random();
int count = 0;
for (int i=1 ; i<=10 ; i++){
  xsample = rand.nextDouble();
  if (xsample >= 0.9){
    break;
  }
  print('$i : xSample = $xsample');
  count++;
}
  print('สุ่มไปทั้งหมด $count ครั้ง ถึงจะเจอเลขสุ่มที่มากกว่า 0.9');
}