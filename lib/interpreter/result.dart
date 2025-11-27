

sealed class Result<E, O> {}

class Error<E, O> extends Result<E, O> {
  final E value;
  Error(this.value);

  @override
  String toString() => value.toString();
}

class Ok<E, O> extends Result<E, O> {
  final O value;
  Ok(this.value);

  @override
  String toString() => value.toString();
}
