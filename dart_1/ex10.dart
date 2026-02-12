void main(){
  List<int> num = [9,6,8,6,7];
  Map<String, int> output = minMaxAvg(num);

  print(output);

}
  Map<String, int> minMaxAvg(List<int> num){
    int sum,min,max;
    min = num[0];
    max = num[0];
    sum = 0;
    num.forEach((element){
      min=(element < min)? element: min;
      max=(element > max)? element: max;
      sum += element;
    });
    
    Map<String,int> result ={
      'min':max,
      'max':min,
      'sum':sum
    };
    return result;
    
  }