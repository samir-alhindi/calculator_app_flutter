
import 'token.dart';
import 'tree_nodes.dart';

class Evaluator {

  final Map<String, double> symbolTable;
  String? errorLog;

  Evaluator({required this.symbolTable});

  double evaluate(Node node){
    return switch(node){
      Number(token: var t)                                      => _evalNumber(t),
      Binary(left: var l, opperation: var opp, right: var r)    => _evalBinary(l, opp, r),
      Unary(opperation: var opperation, opperand: var opperand) => _evalUnary(opperation, opperand),
      Grouping(expression: var e)                               => _evalGrouping(e),
      Variable(name: var name)                                  => _evalName(name)
    };
  }

  double _evalBinary(Node leftNode, Token opperation, Node rightNode) {
    var left = evaluate(leftNode);
    var right = evaluate(rightNode);

    double error(){
      errorLog = "Can't divide by 0";
      return 0.0;
      }

    return switch(opperation.type){
      TokenType.plus     => left + right,
      TokenType.minus    => left - right,
      TokenType.multiply => left * right,
      _   => (right != 0) ? (left / right) : error()
    };
  }

  double _evalUnary(Token opperation, Node opperandNode){
    var opperand = evaluate(opperandNode);
    return switch(opperation.type){
      TokenType.percent => opperand / 100,
      _                 => opperand * (-1)
    };
  }
  
  double _evalGrouping(Node e) => evaluate(e);
  
  double _evalNumber(Token t) => double.parse(t.value);
  
  double _evalName(Token name) {
    var value = symbolTable[name.value];
    if(value == null){
      errorLog = "unbound name $name";
      return 0.0;
    }
    return value;
  }
}

