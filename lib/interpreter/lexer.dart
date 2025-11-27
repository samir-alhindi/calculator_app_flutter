
import 'token.dart';


class Lexer {

  final String _input;
  int _pos = 0;
  final List<Token> _tokens = [];
  String? errorLog;

  Lexer(this._input);

  List<Token> call(){
    while(!_reachedEnd()){
      switch(_current()){
        case ' ' :  _proceed();                                                              
        case '+' : _addTokenThenIncrement(type: TokenType.plus     ,value: _current()); break;     
        case '-' : _addTokenThenIncrement(type: TokenType.minus    ,value: _current()); break;    
        case '*' : _addTokenThenIncrement(type: TokenType.multiply ,value: _current()); break; 
        case '/' : _addTokenThenIncrement(type: TokenType.divide   ,value: _current()); break;   
        case '(' : _addTokenThenIncrement(type: TokenType.lParen   ,value: _current()); break;   
        case ')' : _addTokenThenIncrement(type: TokenType.rParen   ,value: _current()); break;
        case '%' : _addTokenThenIncrement(type: TokenType.percent  ,value: _current()); break;
        default  : {
          if(_currentIsDigit() || _current() == '.'){
            _lexDigit();
          }
          else if(_currentIsAlpha()){
            _lexVariable();
          }
          else{
            errorLog = "unknown character ${_current()}";
            return [];
          }
        }

      }
    }

    _addTokenThenIncrement(type: TokenType.end, value: "EOF");
    return _tokens;
  }

  String _current()=> (_pos < _input.length) ? (_input[_pos]) : "";
  
  bool _reachedEnd() => _pos >= _input.length;

  bool _currentIsDigit() => num.tryParse(_current()) != null;
  
  bool _currentIsAlpha() => RegExp(r'[a-zA-Z]').hasMatch(_current());

  void _proceed() => _pos++;

  void _lexDigit(){
    bool foundDot = false;
    String digit = "";
    while(_pos <_input.length){
      if(_currentIsDigit()){
        digit += _current();
        _pos++;
      }
      else if(_current() == '.' && foundDot){
        errorLog = "can't have 2 dots in one number";
        return;
      }
      else if(_current() == '.'){
        foundDot = true;
        digit += '.';
        _pos ++;
        if(!_currentIsDigit()){
          errorLog = "expected a digit after the .";
          return;
        }
      }
      else{
        break;
      }
    }

    var token = Token(type: TokenType.number, value: digit);
    _tokens.add(token);
  }

  void _lexVariable(){
    var name = "";
    while(_currentIsAlpha()){
      name = name + _current();
      _proceed();
    }
    _tokens.add(Token(type: TokenType.variable, value: name));
  }

  void _addTokenThenIncrement({required TokenType type, required String value}){
    var token = Token(type: type, value: value);
    _tokens.add(token);
    _pos++;
  }
}