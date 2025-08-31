class ApiService {
  Future<bool> login(String email, String password) async {
    // Simulated API request (replace with real HTTP call)
    await Future.delayed(const Duration(seconds: 2));

    // Example response
    if (email == "test@example.com" && password == "123456") {
      return true;
    }
    return false;
  }
}
