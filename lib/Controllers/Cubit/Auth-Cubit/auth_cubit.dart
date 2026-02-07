import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:manam/Repository/Services/Auth-Service/auth_service.dart';
import 'package:manam/Repository/Services/Auth-Service/auth_validate_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;
  final ImagePicker _imagePicker = ImagePicker();

  AuthCubit(this.authRepository) : super(const AuthState());

  Future<void> signIn(String email, String password) async {
    final validation = AuthValidationService.validateSignIn(
      email: email,
      password: password,
    );

    if (!validation.isValid) {
      emit(
        state.copyWith(error: validation.combinedErrorMessage, loading: false),
      );
      return;
    }

    emit(state.copyWith(loading: true, error: null));

    try {
      await authRepository.signIn(email, password);
      emit(state.copyWith(success: true, loading: false));
    } on SocketException {
      emit(state.copyWith(error: 'Auth_Error_Connection'.tr(), loading: false));
    } on AuthException catch (e) {
      emit(state.copyWith(error: e.message, loading: false));
    } catch (e) {
      emit(state.copyWith(error: 'Auth_Error_Generic'.tr(), loading: false));
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String confirmPassword,
    required String username,
    File? image,
    bool imageRequired = false,
  }) async {
    final validation = AuthValidationService.validateSignUp(
      email: email,
      password: password,
      confirmPassword: confirmPassword,
      username: username,
      image: image,
      imageRequired: imageRequired,
    );

    if (!validation.isValid) {
      emit(
        state.copyWith(error: validation.combinedErrorMessage, loading: false),
      );
      return;
    }
    emit(state.copyWith(loading: true, error: null));

    try {
      await authRepository.signUp(
        email: email,
        password: password,
        username: username,
        image: image,
      );
      emit(state.copyWith(success: true, loading: false));
    } on SocketException {
      emit(state.copyWith(error: 'Auth_Error_Connection'.tr(), loading: false));
    } on AuthException catch (e) {
      emit(state.copyWith(error: e.message, loading: false));
    } catch (e) {
      emit(state.copyWith(error: 'Auth_Error_Generic'.tr(), loading: false));
    }
  }

  Future<void> pickImageFromGallery() async {
    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        final File imageFile = File(pickedFile.path);
        emit(state.copyWith(selectedImage: imageFile, error: null));
      }
    } catch (e) {
      emit(state.copyWith(error: 'Auth_Image_Picker_Error'.tr()));
    }
  }

  Future<void> logout() async {
    emit(state.copyWith(loading: true, error: null));

    try {
      await authRepository.logout();

      emit(AuthState());
    } on SocketException {
      emit(state.copyWith(loading: false, error: 'Auth_Error_Connection'.tr()));
    } catch (e) {
      if (!isClosed) return;
      emit(state.copyWith(loading: false, error: 'Auth_Error_Generic'.tr()));
    }
  }

  Future<void> updateProfile({
    required String userId,
    required String username,
    File? image,
  }) async {
    emit(state.copyWith(loading: true, error: null));

    try {
      await authRepository.updateProfile(
        userId: userId,
        username: username,
        image: image,
      );
      emit(state.copyWith(loading: false, success: true));
    } on SocketException {
      emit(state.copyWith(loading: false, error: 'Auth_Error_Connection'.tr()));
    } catch (e) {
      emit(state.copyWith(loading: false, error: e.toString()));
    }
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    final validation = AuthValidationService.validateChangePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
      confirmPassword: confirmPassword,
    );

    if (!validation.isValid) {
      emit(
        state.copyWith(error: validation.combinedErrorMessage, loading: false),
      );
      return;
    }

    emit(state.copyWith(loading: true, error: null));

    try {
      await authRepository.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
      );
      emit(state.copyWith(success: true, loading: false));
    } on SocketException {
      emit(state.copyWith(error: 'Auth_Error_Connection'.tr(), loading: false));
    } on Exception catch (e) {
      emit(state.copyWith(error: e.toString(), loading: false));
    } catch (e) {
      emit(state.copyWith(error: 'Auth_Error_Generic'.tr(), loading: false));
    }
  }
}
