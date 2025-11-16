import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/connectivity_service.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_data_source.dart';
import '../datasources/user_local_data_source.dart';
import '../../domain/entities/paginated_users.dart';
import '../../domain/entities/user.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remote;
  final UserLocalDataSource local;
  final ConnectivityService connectivity;

  UserRepositoryImpl({required this.remote, required this.local, required this.connectivity});

  @override
  Future<Either<Failure, PaginatedUsers>> getUsers({required int page, int perPage = 10}) async {
    final isOnline = await connectivity.isOnline();
    if (isOnline) {
      try {
        final (users, hasMore) = await remote.fetchUsers(page: page, perPage: perPage);
        await local.cacheUsers(users);
        return Right(PaginatedUsers(users: users, hasMore: hasMore, page: page));
      } catch (_) {
        final cached = await local.getAllCachedUsers();
        if (cached.isNotEmpty) {
          final hasMoreCached = false; // offline fallback
          return Right(PaginatedUsers(users: cached, hasMore: hasMoreCached, page: 1));
        }
        return Left(ServerFailure('Failed to fetch users.'));
      }
    } else {
      final cached = await local.getAllCachedUsers();
      if (cached.isNotEmpty) {
        return Right(PaginatedUsers(users: cached, hasMore: false, page: 1));
      }
      return Left(NetworkFailure('No internet connection.'));
    }
  }

  @override
  Future<Either<Failure, List<User>>> searchLocalUsers(String query) async {
    final q = query.trim().toLowerCase();
    final cached = await local.getAllCachedUsers();
    final filtered = cached.where((u) {
      final name = '${u.firstName} ${u.lastName}'.toLowerCase();
      return name.contains(q);
    }).toList();
    return Right(filtered);
  }

  @override
  Future<Either<Failure, User>> getUserDetail(int id) async {
    final cached = await local.getCachedUser(id);
    if (cached != null) return Right(cached);

    final isOnline = await connectivity.isOnline();
    if (!isOnline) return Left(NetworkFailure('Offline. Detail unavailable.'));

    try {
      final (users, _) = await remote.fetchUsers(page: 1, perPage: 10);
      final User? match = users.cast<User?>().firstWhere((e) => e?.id == id, orElse: () => null);

      if (match == null) return Left(EmptyFailure('User not found.'));
      return Right(match);
    } catch (_) {
      return Left(ServerFailure('Failed to fetch user detail.'));
    }
  }

  @override
  Future<Either<Failure, void>> refreshAll() async {
    try {
      await local.clear();
      // Optionally re-fetch first page online:
      final isOnline = await connectivity.isOnline();
      if (isOnline) {
        final (users, _) = await remote.fetchUsers(page: 1, perPage: 10);
        await local.cacheUsers(users);
      }
      return const Right(null);
    } catch (_) {
      return Left(CacheFailure('Failed to refresh cache.'));
    }
  }
}