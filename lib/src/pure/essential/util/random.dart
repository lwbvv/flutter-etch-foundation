import 'dart:math';

String generateRandomAlphaNumericCode() {
  const String chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final Random random = Random();
  return List.generate(6, (index) => chars[random.nextInt(chars.length)]).join();
}