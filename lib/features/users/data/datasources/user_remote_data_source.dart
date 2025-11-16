import 'package:dio/dio.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<(List<UserModel>, bool hasMore)> fetchUsers({required int page, int perPage});
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio dio;
  UserRemoteDataSourceImpl(this.dio);

  @override
  Future<(List<UserModel>, bool hasMore)> fetchUsers({required int page, int perPage = 10}) async {
    final skip = (page - 1) * perPage;

    final res = await dio.get('users', queryParameters: {
      'skip': skip,
      'limit': perPage,
    });

    final data = (res.data['users'] as List).cast<Map<String, dynamic>>();
    final users = data.map((e) => UserModel.fromJson(e, page: page)).toList();

    final total = res.data['total'] as int? ?? users.length;
    final hasMore = skip + users.length < total;

    return (users, hasMore);
  }
}