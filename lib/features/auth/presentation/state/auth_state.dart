import 'package:grocio/core/enums/view_state.dart';

class AuthState {
  final ViewState state;

  final bool isLoggedIn;

  final int? userId;

  final String? userName;

  final String? token;

  final String? errorMessage;

  const AuthState({
    this.state = ViewState.idle,
    this.isLoggedIn = false,
    this.userId,
    this.userName,
    this.token,
    this.errorMessage,
  });

  AuthState copyWith({
    ViewState? state,
    bool? isLoggedIn,
    int? userId,
    String? userName,
    String? token,
    String? errorMessage,
  }) {
    return AuthState(
      state: state ?? this.state,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      token: token ?? this.token,
      errorMessage: errorMessage,
    );
  }
}