
import 'token.dart';

sealed class Node {
  const Node();
}

class Binary extends Node{
  final Token opperation;
  final Node left;
  final Node right;

  const Binary({required this.opperation, required this.left, required this.right});

  @override
  String toString() => "[$left $opperation $right]";

}

class Unary extends Node {
  final Token opperation;
  final Node opperand;

  const Unary({required this.opperation, required this.opperand});

  @override
  String toString() => "[$opperation$opperand]";

}

class Number extends Node {
  final Token token;

  Number({required this.token});


  @override
  String toString() => token.value.toString();
}

class Grouping extends Node {
  final Node expression;

  const Grouping({required this.expression});

  @override
  String toString() => "($expression)";
}

class Variable extends Node {
  final Token name;

  const Variable({required this.name});

  @override
  String toString() => name.toString();
}