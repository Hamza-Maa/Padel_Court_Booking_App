import 'package:rallyup/domain/entities/point_transaction_entity.dart';
import 'package:rallyup/domain/repositories/point_transaction_repository.dart';
import 'package:rallyup/data/models/point_transaction_model.dart';
import 'package:rallyup/supabase/supabase_config.dart';

class PointTransactionRepositoryImpl implements PointTransactionRepository {

  @override
  Future<PointTransactionEntity> createTransaction(PointTransactionEntity transaction) async {
    final newTransaction = PointTransactionModel(
      id: '',
      userId: transaction.userId,
      amount: transaction.amount,
      transactionType: transaction.transactionType,
      relatedBookingId: transaction.relatedBookingId,
      adminId: transaction.adminId,
      createdAt: DateTime.now(),
    );

    final result = await SupabaseService.insert(
      'point_transactions',
      newTransaction.toJson()..remove('id'),
    );
    return PointTransactionModel.fromJson(result.first);
  }

  @override
  Future<List<PointTransactionEntity>> getUserTransactions(String userId) async {
    final transactions = await SupabaseService.select(
      'point_transactions',
      filters: {'user_id': userId},
      orderBy: 'created_at',
      ascending: false,
    );
    return transactions.map((json) => PointTransactionModel.fromJson(json)).toList();
  }

  @override
  Future<List<PointTransactionEntity>> getAllTransactions() async {
    final transactions = await SupabaseService.select(
      'point_transactions',
      orderBy: 'created_at',
      ascending: false,
    );
    return transactions.map((json) => PointTransactionModel.fromJson(json)).toList();
  }
}
