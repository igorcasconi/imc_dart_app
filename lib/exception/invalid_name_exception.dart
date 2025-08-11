class InvalidNameException implements Exception {
  String error() => "Nome inválido ou vazio!";

  @override
  String toString() {
    return 'InvalidNameException: ${error()}';
  }
}
