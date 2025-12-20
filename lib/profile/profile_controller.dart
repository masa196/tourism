
import 'package:flutter_application_1/profile/profile_service.dart';
import 'package:riverpod/riverpod.dart';

final userProfileProvider = StateNotifierProvider<UserProfileNotifier, UserProfile>((ref) {
  return UserProfileNotifier(UserProfile(
    name: '',
    email: '',
    phone_number: '',
    gender: '',
    nationality: '',
    age: 0,
    balance: 0,
  ));
});

class UserProfileNotifier extends StateNotifier<UserProfile> {
  UserProfileNotifier(UserProfile state) : super(state);

  void updateUserProfile(UserProfile updatedProfile) {
    state = updatedProfile;
  }
}

