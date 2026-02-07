part of 'auth_cubit.dart';

class AuthState extends Equatable {
  final bool loading;
  final String? error;
  final bool success;
  final File? selectedImage;

  const AuthState({
    this.loading = false,
    this.error,
    this.success = false,
    this.selectedImage,
  });

  AuthState copyWith({
    bool? loading,
    String? error,
    bool? success,
    File? selectedImage,
  }) {
    return AuthState(
      loading: loading ?? this.loading,
      error: error,
      success: success ?? this.success,
      selectedImage: selectedImage ?? this.selectedImage,
    );
  }

  @override
  List<Object?> get props => [loading, error, success, selectedImage];
}
