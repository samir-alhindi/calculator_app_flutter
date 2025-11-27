

class Token {
  final TokenType type;
  final String value;

  const Token({required this.type, required this.value});
  
  @override
  String toString() => value;
  }


enum TokenType {
  number, plus, minus, multiply, divide, lParen, rParen, end, variable, percent
}