class Circle {
  double? radius;
  double? area;

Circle(this.radius , this.area);

  //constructor
  /*Circle(double radius){
    this.radius = radius;
  }*/

}

void main(){
  var c1 = Circle(5.5,45);
  print('Radius : ${c1.radius}');
  print('Area : ${c1.area}');
  
}