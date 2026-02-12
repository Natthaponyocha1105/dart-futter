class Phone{
  int serial;

  Phone(this.serial);

  void show(){
    print('Serial : ${serial}');
  }
}

class MobilePhone extends Phone{
  String brand;
  MobilePhone(super.serial, this.brand);

  @override
  void show() {
    // TODO: implement show
    super.show();
    print('Brand : ${brand}');
  }
}

void main(){
  var phone = Phone(100);
  var mb = MobilePhone(200,'Samsung');
  phone.show();
  mb.show();
}