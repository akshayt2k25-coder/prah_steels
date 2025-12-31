class ErrorUtils {
  static String extractErrorMessage(String error) {
    final regex = RegExp(r'"message"\s*:\s*"([^"]*)"');
    final match = regex.firstMatch(error);

    if (match != null) {
      return match.group(1)!;
    }

    return error; 
  }
}
