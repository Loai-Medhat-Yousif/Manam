import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final _currentclient = Supabase.instance.client;

  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await _currentclient.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) async {
    return await _currentclient.auth.signUp(email: email, password: password);
  }

  Future<String> uploadProfileImage(File image, String userId) async {
    final path = 'avatars/$userId.png';

    await _currentclient.storage
        .from('avatars')
        .upload(path, image, fileOptions: const FileOptions(upsert: true));

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final url = _currentclient.storage.from('avatars').getPublicUrl(path);
    return '$url?v=$timestamp';
  }

  Future<void> updateUserProfile({
    required String userId,
    String? username,
    String? imageUrl,
  }) async {
    final updateData = <String, dynamic>{'id': userId};
    if (username != null) updateData['username'] = username;
    if (imageUrl != null) updateData['image_url'] = imageUrl;

    await _currentclient.from('profiles').upsert(updateData);
  }

  Future<void> updateUserPassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await _currentclient.auth.updateUser(UserAttributes(password: newPassword));
  }

  Future<void> saveUserProfile({
    required String userId,
    required String username,
    required String imageUrl,
  }) async {
    await _currentclient.from('profiles').upsert({
      'id': userId,
      'username': username,
      'image_url': imageUrl,
    });
  }

  Future<void> logout() async {
    await _currentclient.auth.signOut();
  }

  Future<void> checkInternetConnection() async {
    try {
      var connectivityResult = await Connectivity().checkConnectivity();
      bool isOnline = !connectivityResult.contains(ConnectivityResult.none);

      if (!isOnline) {
        throw SocketException('Auth_Error_Connection'.tr());
      }
    } catch (e) {
      throw SocketException('Auth_Error_Connection'.tr());
    }
  }
}

class AuthRepository {
  final AuthService service;

  AuthRepository(this.service);

  Future<void> signIn(String email, String password) async {
    await service.signIn(email: email, password: password);
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String username,
    File? image,
  }) async {
    try {
      final response = await service.signUp(email: email, password: password);

      if (response.user == null) {
        throw Exception('Auth_Error_Generic'.tr());
      }

      final userId = response.user!.id;

      final imageUrl = image != null
          ? await service.uploadProfileImage(image, userId)
          : 'https://hhlymgfdedjurspcgxtp.supabase.co/storage/v1/object/public/avatars/avatars/DefaultImage.png';

      await service.saveUserProfile(
        userId: userId,
        username: username,
        imageUrl: imageUrl,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateProfile({
    required String userId,
    String? username,
    File? image,
  }) async {
    await service.checkInternetConnection();

    String? imageUrl;
    if (image != null) {
      imageUrl = await service.uploadProfileImage(image, userId);
    }

    await service.updateUserProfile(
      userId: userId,
      username: username,
      imageUrl: imageUrl,
    );
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    await service.checkInternetConnection();
    final user = service._currentclient.auth.currentUser;
    if (user != null && user.email != null) {
      try {
        await service.signIn(email: user.email!, password: currentPassword);
      } catch (_) {
        throw Exception('Auth_Password_Wrong'.tr());
      }
    }
    await service.updateUserPassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
  }

  Future<void> logout() async {
    await service.checkInternetConnection();
    await service.logout();
  }
}
