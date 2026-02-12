import 'dart:math';

void main(){
  double number;
  var rand = Random();


  var total = 0;
  var i = 1;

  while(i <=10){

    number = rand.nextDouble();
    total++;
    print('$i : Number = $number');
    if(number > 0.9){
      print("สุ่มไปทั้งหมด $total ครั้ง ถึงจะเจอเลขสุ่มที่มากกว่า 0.9");
      break;
    }
    i++;
    if(total == 10){
      print('คุณเกลือนะ สุ่มครบ 10 รอบแล้ว แต่ก็ยังไม่ได้มากกว่า 0.9');
      print('ลองใหม่นะ');
    }
      
    
  }
}


void whilE(Random rd){
  double? sample;
  int count=0;
  while(count<10){
    sample = rd.nextDouble();
    count++;
    print("$count sample = $sample");
    if(sample >=0.9){
      print("สุ่ม $count ครั้ง ได้เลข $sample");
    } break;
  }
  print("สุ่ม $count ครั้ง ได้เลข $sample");
}