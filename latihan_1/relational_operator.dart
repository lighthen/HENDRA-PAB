void main() {
  var num1 = 5;
  var num2 = 9;
  var res = num1 > num2;
  print('num 1 greater than num2:: ' + res.toString());

  res = num1 < num2;
  print('num 1 less than num2:: ' + res.toString());

  res = num1 >= num2;
  print('num 1 greater than or equal to num2:: ' + res.toString());

  res = num1 <= num2;
  print('num 1 less than or equal to num2:: ' + res.toString());

  res = num1 != num2;
  print('num 1 not equal to num2:: ' + res.toString());

  res = num1 == num2;
  print('num 1 equal to num2:: ' + res.toString());
}