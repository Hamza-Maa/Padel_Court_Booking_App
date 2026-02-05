import 'package:rallyup/domain/entities/user_entity.dart';
import 'package:rallyup/domain/repositories/user_repository.dart';
import 'package:rallyup/data/models/user_model.dart';
import 'package:rallyup/supabase/supabase_config.dart';
import 'package:rallyup/auth/supabase_auth_manager.dart';

class UserRepositoryImpl implements UserRepository {
  final SupabaseAuthManager _authManager = SupabaseAuthManager();

  @override
  Future<UserEntity?> login(String email, String password) async {
    try {
      final authUser = await SupabaseConfig.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (authUser.user != null) {
        final userData = await SupabaseService.selectSingle(
          'users',
          filters: {'id': authUser.user!.id},
        );
        return userData != null ? UserModel.fromJson(userData) : null;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<UserEntity> register(
    String name,
    String surname,
    String email,
    String phone,
    String password,
  ) async {
    final authResponse = await SupabaseConfig.auth.signUp(
      email: email,
      password: password,
    );

    if (authResponse.user != null) {
      final userModel = UserModel(
        id: authResponse.user!.id,
        name: name,
        surname: surname,
        email: email,
        phone: phone,
        password: '',
        points: 0.0,
        isAdmin: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await SupabaseService.insert('users', userModel.toJson());
      return userModel;
    }
    throw Exception('Registration failed');
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final authUser = SupabaseConfig.auth.currentUser;
    if (authUser == null) return null;

    try {
      final userData = await SupabaseService.selectSingle(
        'users',
        filters: {'id': authUser.id},
      );
      return userData != null ? UserModel.fromJson(userData) : null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> logout() async {
    await _authManager.signOut();
  }

  @override
  Future<UserEntity> updateUser(UserEntity user) async {
    final updatedData = {
      'name': user.name,
      'surname': user.surname,
      'email': user.email,
      'phone': user.phone,
      'points': user.points,
      'is_admin': user.isAdmin,
      'updated_at': DateTime.now().toIso8601String(),
    };

    final result = await SupabaseService.update(
      'users',
      updatedData,
      filters: {'id': user.id},
    );

    return UserModel.fromJson(result.first);
  }

  @override
  Future<List<UserEntity>> getAllUsers() async {
    final users = await SupabaseService.select('users');
    return users.map((json) => UserModel.fromJson(json)).toList();
  }

  @override
  Future<UserEntity?> getUserById(String userId) async {
    try {
      final userData = await SupabaseService.selectSingle(
        'users',
        filters: {'id': userId},
      );
      return userData != null ? UserModel.fromJson(userData) : null;
    } catch (e) {
      return null;
    }
  }
}
