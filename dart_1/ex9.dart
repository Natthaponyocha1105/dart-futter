void main(){
  Map<String,String> country ={
    'USA':'Washington D.C',
    'India':'Rotee',
    'China':'Chaimei',
    'Thailand':'Ka re yu nyai(แกงกะหรี่)'
  };
  print('=======================================');
  print(country['Thailand']);
  country['Japan'] = 'Tokyo';

  for(var k in country.keys){
    print('${country[k]} country capital of $k');
  }
}