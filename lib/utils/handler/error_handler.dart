

class ErrorHandler{

  /// -------------------------Error Handler----------------------------------------
  void onErrorHandler(Object? error, StackTrace stackTrace) {
    print("ErrorHandler: $error $stackTrace");
  }
}