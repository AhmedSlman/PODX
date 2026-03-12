import '../../../auth/data/model/user_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UserModel> getUserProfile();
  Future<void> logout();
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  // In a real app, this would use an ApiConsumer/Dio client.
  // Using delayed Future for mock implementation to match premium feel.

  @override
  Future<UserModel> getUserProfile() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    // Return mock user data conforming to the existing UserModel
    return UserModel(
      id: 'usr_12345',
      name: 'Ahmed Khaled',
      email: 'ahmed.khaled@example.com',
    );
  }

  @override
  Future<void> logout() async {
    await Future.delayed(
      const Duration(milliseconds: 800),
    ); // Mock network delay
    // Typically clear tokens/session here
  }
}
