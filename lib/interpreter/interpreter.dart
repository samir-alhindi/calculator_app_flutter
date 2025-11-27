
import 'evaluator.dart';
import 'lexer.dart';
import 'parser.dart';
import 'result.dart';

Result<String, double> interpret(String source, Map<String, double> symbolTable){
  var lexer = Lexer(source);
  var tokens = lexer();
  var errorLog = lexer.errorLog;
  if(errorLog != null){
    return Error(errorLog);}

  var parser = Parser(tokens);
  var ast = parser();
  errorLog = parser.errorLog;
  if(errorLog != null){
    return Error(errorLog);}
  
  var evaluator = Evaluator(symbolTable: symbolTable);
  var result = evaluator.evaluate(ast);
  errorLog = evaluator.errorLog;
  if(errorLog != null){
    return Error(errorLog);}
  
  return Ok(result);

}