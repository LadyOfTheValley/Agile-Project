class AuthService {
  Future<bool> login(String email, String password) async {
    await Future.delayed(Duration(seconds: 1));

    if (email == "test@test.com" && password == "123456") {
      return true;
    }
    return false;
  }

  Future<bool> signup(String email, String password) async {
    await Future.delayed(Duration(seconds: 1));

    if (email.isNotEmpty && password.length >= 6) {
      return true;
    }
    return false;
  }
}