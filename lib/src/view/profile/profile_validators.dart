/// Regras de validação do formulário de perfil.
///
/// Cada função retorna `null` quando o valor é válido, ou a mensagem de erro
/// que será exibida abaixo do campo.
class ProfileValidators {
  static const int minUsernameLength = 3;
  static const int minPasswordLength = 6;

  static final RegExp _emailRegExp = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}$',
  );

  static String? username(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Informe o nome de usuário';
    if (text.length < minUsernameLength) {
      return 'O nome deve ter pelo menos $minUsernameLength caracteres';
    }
    return null;
  }

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Informe o e-mail de recuperação';
    if (!_emailRegExp.hasMatch(text)) return 'Informe um e-mail válido';
    return null;
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return 'Informe a senha';
    if (text.length < minPasswordLength) {
      return 'A senha deve ter pelo menos $minPasswordLength caracteres';
    }
    return null;
  }
}
