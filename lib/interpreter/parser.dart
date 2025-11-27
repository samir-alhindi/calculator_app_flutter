
import 'token.dart';
import 'tree_nodes.dart';

class Parser {

  final List<Token> _tokens;
  int _pos = 0;

  String? errorLog; 

  Parser(this._tokens);

  
  Node call(){
    return _expression();
  }

  Node _expression(){
    var left = _term();

    while(_currentIs([TokenType.plus, TokenType.minus])){
      var opp = _current();
      _proceed();
      var right = _term();
      left = Binary(opperation: opp, left: left, right: right);
    }

    return left;
  }

  Node _term(){
    var left = _factor();

    while(_currentIs([TokenType.multiply, TokenType.divide])){
      var opp = _current();
      _proceed();
      var right = _factor();
      left = Binary(opperation: opp, left: left, right: right);
    }

    return left;
  }

  Node _factor(){

    if(_currentIs([TokenType.minus])){
      var token = _current();
      _proceed();
      var opperand = _factor();
      return Unary(opperation: token, opperand: opperand);
    }

    return _percent();

  }

  Node _percent(){
    var opperand = _atom();
    if(_currentIs([TokenType.percent])){
      var token = _current();
      _proceed();
      return Unary(opperation: token, opperand: opperand);
    }

    return opperand;
  }

  Node _atom(){
    switch(_current().type){
      case TokenType.number:
        var current = _current();
        _proceed();
        return Number(token: current);
      case TokenType.lParen:
        _proceed();
        var expression = _expression();
        _consume(type: TokenType.rParen, errorLog: "Expected closing ')'");
        return Grouping(expression: expression);
      case TokenType.variable:
        var name = _current();
        _proceed();
        return Variable(name: name);
      default:
        errorLog = "Expected number";
        return Number(token: _current());

    }
    
  }

  void _proceed() => _pos++;

  Token _current() => (_pos < _tokens.length) ? _tokens[_pos] : Token(type: TokenType.end, value: "EOF");

  bool _currentIs(List<TokenType> types) => types.any((type) => _current().type == type);

  void _consume({required TokenType type, required String errorLog}){
    if(!_currentIs([type])){
      this.errorLog = errorLog;
    }
    _proceed();
  }
}