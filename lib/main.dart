import 'package:flutter/material.dart';
import 'package:my_calculator/interpreter/interpreter.dart';
import 'package:my_calculator/interpreter/result.dart';

void main() => runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Calculator",
      home: CalculatorApp(),
    )
  );

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  
  String input = "";
  String output = "";
  bool justCalculated = false;
  bool lastCalculationFailed = false;
  double lastResult = 0.0;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Text("Calculator", style: TextStyle(color: Colors.white),),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Input box:
          Container(padding: EdgeInsets.all(20),
              child: Text(input, style: TextStyle(fontSize: 35))),

          // Output box:
          Container(padding: EdgeInsets.all(20),
              child: Text(output, textAlign: TextAlign.left, style: TextStyle(fontSize: 35),)),

          // Buttons:
          Expanded(
            child: GridView.count(
              padding: EdgeInsets.all(10),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              crossAxisCount: 4,
              children: [
                button("Back", Colors.grey, 20, () {
                  input = (input.isEmpty) ? "" : (input.substring(0,input.length-1));
                  justCalculated = false;
                }),
                button("AC", Colors.grey, 20, (){
                  input = "";
                  output = "";
                }),
                operatorButton("%", color: Colors.grey),
                operatorButton("/", color: Colors.yellow),
                numberButton("7"),
                numberButton("8"),
                numberButton("9"),
                operatorButton("*", color: Colors.yellow),
                numberButton("4"),
                numberButton("5"),
                numberButton("6"),
                operatorButton("-", color: Colors.yellow),
                numberButton("1"),
                numberButton("2"),
                numberButton("3"),
                operatorButton("+", color: Colors.yellow),
                numberButton(" "),
                numberButton("0"),
                numberButton("."),
                button("=", Colors.yellow, 35,(){
                  justCalculated = true;
                  switch(interpret(input, {"result":lastResult})){
                    case Ok(value: var value):
                      lastResult = value;
                      output = "= $value";
                      lastCalculationFailed = false;
                      break;
                    case Error(value: var value):
                      output = value;
                      lastCalculationFailed = true;
                  }
                })
              ]
              ),
          )
        ],
      ),
    );
  }

  MaterialButton button(String text, Color color, double size, VoidCallback f) =>
      MaterialButton(
          color: color,
          shape: CircleBorder(),
          onPressed: () => setState(f),
          child: Text(text, style: TextStyle(color: Colors.white, fontSize: size))
      );
  
  MaterialButton numberButton(String char, {Color color=Colors.blueGrey}) =>
  button(char, color, 35, () {
            if(justCalculated) {
              input = "";
              justCalculated = false;
            }
            input += char;
          });

  MaterialButton operatorButton(String char, {Color color=Colors.yellow}) =>
      button(char, color, 35, (){
        if(justCalculated){
          justCalculated = false;
          if(!lastCalculationFailed){
            input = "result";
          }
          else{
            input = "";
          }
        }
        input += char;
      });
}