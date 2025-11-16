import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/bloc/list/user_list_bloc.dart';
import '../../presentation/bloc/list/user_list_event.dart';
import '../../presentation/bloc/list/user_list_state.dart';
import '../widgets/user_item.dart';
import '../widgets/error_view.dart';
import '../widgets/empty_view.dart';
import '../widgets/search_bar.dart';

class UserListPage extends StatefulWidget {
  const UserListPage({super.key});

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<UserListBloc>().add(LoadInitial());
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 100) {
      context.read<UserListBloc>().add(LoadMore());
    }
  }

  @override
  void dispose() {
    _scrollController.dispose(); // Prevent leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: BlocBuilder<UserListBloc, UserListState>(
        builder: (context, state) {
          if (state.error != null && state.users.isEmpty) {
            return ErrorView(
              message: state.error!,
              onRetry: () => context.read<UserListBloc>().add(RetryRequested()),
            );
          }

          return RefreshIndicator(
            onRefresh: () async => context.read<UserListBloc>().add(PullToRefresh()),
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: SearchBarWidget(
                      onChanged: (q) => context.read<UserListBloc>().add(SearchQueryChanged(q)),
                    ),
                  ),
                ),
                if (state.isLoading && state.users.isEmpty)
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  )
                else if (state.users.isEmpty)
                  const SliverToBoxAdapter(child: EmptyView(message: 'No users found'))
                else
                  SliverList.builder(
                    itemCount: state.users.length + (state.hasMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == state.users.length && state.hasMore) {
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      final user = state.users[index];
                      return UserItem(
                        user: user,
                        onTap: () => context.push('/detail/${user.id}'),
                      );
                    },
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}