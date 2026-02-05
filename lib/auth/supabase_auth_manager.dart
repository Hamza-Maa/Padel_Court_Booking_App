import 'dart:async';
import 'package:flutter/material.dart';
import 'package:rallyup/auth/auth_manager.dart';
import 'package:rallyup/domain/entities/user_entity.dart';
import 'package:rallyup/data/models/user_model.dart';
import 'package:rallyup/supabase/supabase_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

class SupabaseAuthManager extends AuthManager with EmailSignInManager {
  final _authStateController = StreamController<UserEntity?>.broadcast();

  SupabaseAuthManager() {
    SupabaseConfig.auth.onAuthStateChange.listen((event) async {
      final session = event.session;
      if (session?.user != null) {
        try {
          final userData = await SupabaseService.selectSingle(
            'users',
            filters: {'id': session!.user.id},
          );
          if (userData != null) {
            _authStateController.add(UserModel.fromJson(userData));
          }
        } catch (e) {
          debugPrint('Error loading user data: $e');
        }
      } else {
        _authStateController.add(null);
      }
    });
  }

  @override
  Stream<UserEntity?> get authStateChanges => _authStateController.stream;

  @override
  UserEntity? get currentUser {
    final authUser = SupabaseConfig.auth.currentUser;
    return authUser != null ? _cachedUser : null;
  }

  UserEntity? _cachedUser;

  @override
  Future<UserEntity?> signInWithEmail(
    BuildContext context,
    String email,
    String password,
  ) async {
    try {
      final response = await SupabaseConfig.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        final userData = await SupabaseService.selectSingle(
          'users',
          filters: {'id': response.user!.id},
        );
        if (userData != null) {
          _cachedUser = UserModel.fromJson(userData);
          return _cachedUser;
        }
      }
      return null;
    } on supabase.AuthException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login failed: ${e.message}')),
        );
      }
      return null;
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login failed: $e')),
        );
      }
      return null;
    }
  }

  @override
  Future<UserEntity?> createAccountWithEmail(
    BuildContext context,
    String email,
    String password,
  ) async {
    try {
      final response = await SupabaseConfig.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user != null) {
        return UserModel(
          id: response.user!.id,
          name: '',
          surname: '',
          email: email,
          phone: '',
          password: '',
          points: 0.0,
          isAdmin: false,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
      }
      return null;
    } on supabase.AuthException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Registration failed: ${e.message}')),
        );
      }
      return null;
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Registration failed: $e')),
        );
      }
      return null;
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await SupabaseConfig.auth.signOut();
      _cachedUser = null;
    } catch (e) {
      debugPrint('Sign out error: $e');
    }
  }

  @override
  Future<void> deleteUser(BuildContext context) async {
    try {
      final userId = SupabaseConfig.auth.currentUser?.id;
      if (userId != null) {
        await SupabaseService.delete('users', filters: {'id': userId});
        _cachedUser = null;
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Delete user failed: $e')),
        );
      }
    }
  }

  @override
  Future<void> updateEmail({
    required String email,
    required BuildContext context,
  }) async {
    try {
      await SupabaseConfig.auth.updateUser(supabase.UserAttributes(email: email));
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Update email failed: $e')),
        );
      }
    }
  }

  @override
  Future<void> resetPassword({
    required String email,
    required BuildContext context,
  }) async {
    try {
      await SupabaseConfig.auth.resetPasswordForEmail(email);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password reset email sent')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Password reset failed: $e')),
        );
      }
    }
  }

  void dispose() {
    _authStateController.close();
  }
}
