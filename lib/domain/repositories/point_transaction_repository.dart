import 'package:rallyup/domain/entities/point_transaction_entity.dart';

abstract class PointTransactionRepository {
  Future<PointTransactionEntity> createTransaction(PointTransactionEntity transaction);
  Future<List<PointTransactionEntity>> getUserTransactions(String userId);
  Future<List<PointTransactionEntity>> getAllTransactions();
}
