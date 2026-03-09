class ErrorHandler {
  static String handle(Object error) {
    if (error is Exception) {
      return error.toString().replaceFirst("Exception: ", "");
    }
    return error.toString();
  }
}
