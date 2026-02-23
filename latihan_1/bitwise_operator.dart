void main() {
  var a = 2; // Binary: 10
  var b = 3; // Binary: 11

  var result = a & b; // Bitwise AND
  print ("(a & b) => ${result}"); // Output: 2 (Binary: 10)
  result = a | b; // Bitwise OR
  print ("(a | b) => ${result}"); // Output: 3 (Binary: 11)
  result = a ^ b; // Bitwise XOR
  print ("(a ^ b) => ${result}"); // Output: 1 (Binary: 01)
  result = ~b; // Bitwise NOT
  print ("(~b) => ${result}"); // Output: -4 (Binary: ...11111100)
}