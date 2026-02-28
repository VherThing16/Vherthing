
class AuthService {
  static String? currentUser;

  static bool login(String username, String password) {
    if (username.isNotEmpty && password.isNotEmpty) {
      currentUser = username;
      return true;
    }
    return false;
  }

  static void logout() {
    currentUser = null;
  }
}
