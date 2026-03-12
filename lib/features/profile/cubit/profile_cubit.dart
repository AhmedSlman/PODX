import 'package:flutter_bloc/flutter_bloc.dart';
import '../../auth/data/model/user_model.dart';
import '../data/repo/profile_repo.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository _profileRepository;

  ProfileCubit(this._profileRepository) : super(ProfileInitial());

  Future<void> getUserProfile() async {
    emit(ProfileLoading());
    final result = await _profileRepository.getUserProfile();

    result.fold(
      onSuccess: (user) => emit(ProfileLoaded(user)),
      onFailure: (failure) => emit(ProfileError(failure.message)),
    );
  }

  Future<void> logout() async {
    // Optional: show a loading state for logout, or keep current state and overlay a loader
    final result = await _profileRepository.logout();

    result.fold(
      onSuccess: (_) => emit(LogoutSuccess()),
      onFailure: (failure) => emit(LogoutError(failure.message)),
    );
  }
}
