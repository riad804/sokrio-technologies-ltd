import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'core/di/injector.dart';
import 'features/users/presentation/bloc/detail/user_detail_event.dart';
import 'features/users/presentation/bloc/list/user_list_bloc.dart';
import 'features/users/domain/usecases/get_users.dart';
import 'features/users/domain/usecases/search_local_users.dart';
import 'features/users/presentation/pages/user_list_page.dart';
import 'features/users/presentation/bloc/detail/user_detail_bloc.dart';
import 'features/users/domain/usecases/get_user_detail.dart';
import 'features/users/presentation/pages/user_detail_page.dart';

class App extends StatelessWidget {
  App({super.key});

  late final _router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => UserListBloc(
                getUsers: sl<GetUsers>(),
                searchLocalUsers: sl<SearchLocalUsers>(),
              ),
            ),
          ],
          child: const UserListPage(),
        ),
      ),
      GoRoute(
        path: '/detail/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return BlocProvider(
            create: (_) => UserDetailBloc(getDetail: sl<GetUserDetail>())..add(LoadUserDetail(id)),
            child: UserDetailPage(id: id),
          );
        },
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Users',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      routerConfig: _router,
    );
  }
}