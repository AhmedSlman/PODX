abstract class AuthRemoteDataSource {
  Future<Map<String, dynamic>> login(String email, String password);
  Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
  );
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<Map<String, dynamic>> login(String email, String password) async {
    // Simulate API call for MVP
    await Future.delayed(const Duration(seconds: 1));
    return {
      'id': '1',
      'email': email,
      'name': 'Test User',
      'token': 'demo_token_123',
    };
  }

  @override
  Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
  ) async {
    // Simulate API call for MVP
    await Future.delayed(const Duration(seconds: 1));
    return {'id': '1', 'email': email, 'name': name, 'token': 'demo_token_123'};
  }
}
