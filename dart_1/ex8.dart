import 'dart:io';

void main(){
  List<String> lstMovie=[];
  lstMovie.add('Doraemon');
  lstMovie.add('Alice in border land');
  lstMovie.add('Kung Fu Panda');  

  String addmov;
  do{
  //print('Size of lstMove ${lstMovie.length}');
  stdout.write('add movie : ');
  addmov = stdin.readLineSync()!;
  if(addmov == 'Stop pls'){
    break;
  }
  lstMovie.add(addmov);
  }while(addmov != 'Stop pls');
  
  print("หนังทั้งหมดมี $lstMovie เรื่อง");
  lstMovie.forEach((element){
    print('Movie favorite is : [$element]');
  });
  
}