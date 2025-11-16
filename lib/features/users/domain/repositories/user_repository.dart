import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user.dart';
import '../entities/paginated_users.dart';

abstract class UserRepository {
  Future<Either<Failure, PaginatedUsers>> getUsers({required int page, int perPage});
  Future<Either<Failure, List<User>>> searchLocalUsers(String query);
  Future<Either<Failure, User>> getUserDetail(int id);
  Future<Either<Failure, void>> refreshAll();
}