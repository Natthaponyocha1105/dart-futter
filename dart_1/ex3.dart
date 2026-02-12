void main(){
  double price;

  price = getPrice();

  print('print = $price');
  
}
double getPrice(){
  double? x;
  // double y = 5;
  // x = y ?? null;
  x ??= 3.5;
  return x;
}