import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:crash_pilot_demo/core/network/network_exception.dart';
import 'package:crash_pilot_demo/feature/profile/bloc/profile_bloc/profile_event.dart';
import 'package:crash_pilot_demo/feature/profile/bloc/profile_bloc/profile_state.dart';
import 'package:crash_pilot_demo/feature/profile/repository/profile_repository.dart';

/// Pure logic BLoC for partner profile (zero UI imports).
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository _repository;

  ProfileBloc(this._repository) : super(const ProfileInitial()) {
    on<LoadProfileEvent>(_onLoadProfile);
  }

  Future<void> _onLoadProfile(
    LoadProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileLoading());
    try {
      final profile = await _repository.fetchProfile();
      emit(ProfileLoaded(profile: profile));
    } on NetworkException catch (e) {
      emit(ProfileError(message: e.message));
    }
  }
}
