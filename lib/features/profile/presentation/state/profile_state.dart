import 'package:grocio/core/enums/view_state.dart';

import '../../data/models/profile_model.dart';

class ProfileState {
  final ViewState state;

  final ProfileModel? profile;

  final String? errorMessage;

  final bool updating;

  const ProfileState({
    this.state = ViewState.idle,
    this.profile,
    this.errorMessage,
    this.updating = false,
  });

  bool get hasData => profile != null;

  ProfileState copyWith({
    ViewState? state,
    ProfileModel? profile,
    String? errorMessage,
    bool? updating,
  }) {
    return ProfileState(
      state: state ?? this.state,
      profile: profile ?? this.profile,
      errorMessage: errorMessage,
      updating: updating ?? this.updating,
    );
  }
}