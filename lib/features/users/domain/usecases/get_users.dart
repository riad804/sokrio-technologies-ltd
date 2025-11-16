import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/paginated_users.dart';
import '../../domain/repositories/user_repository.dart';

class GetUsers {
  final UserRepository repo;
  GetUsers(this.repo);
  Future<Either<Failure, PaginatedUsers>> call({required int page, int perPage = 10}) {
    return repo.getUsers(page: page, perPage: perPage);
  }
}