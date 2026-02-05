import 'package:rallyup/domain/entities/user_entity.dart';

abstract class UserRepository {
  Future<UserEntity?> login(String email, String password);
  Future<UserEntity> register(String name, String surname, String email, String phone, String password);
  Future<UserEntity?> getCurrentUser();
  Future<void> logout();
  Future<UserEntity> updateUser(UserEntity user);
  Future<List<UserEntity>> getAllUsers();
  Future<UserEntity?> getUserById(String userId);
}
