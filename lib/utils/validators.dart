class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return "Email requis";
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) return "Email invalide";
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return "Mot de passe requis";
    if (value.length < 6) return "Au moins 6 caractères";
    return null;
  }

  static String? validateNotEmpty(String? value, String field) {
    if (value == null || value.isEmpty) return "$field requis";
    return null;
  }
}
