bool isValidPassword(String? value,
    {int minLength = 6, bool isRequired = true}) {
  if (value == null) {
    return !isRequired;
  }
  final trimmed = value.trim();
  if (trimmed.isEmpty) {
    return !isRequired;
  }
  return trimmed.length >= minLength;
}

bool isText(String? value, {bool isRequired = true}) {
  if (value == null) {
    return !isRequired;
  }
  final trimmed = value.trim();
  if (trimmed.isEmpty) {
    return !isRequired;
  }
  return trimmed.isNotEmpty;
}

