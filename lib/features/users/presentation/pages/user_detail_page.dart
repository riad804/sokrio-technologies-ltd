import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/detail/user_detail_bloc.dart';
import '../bloc/detail/user_detail_event.dart';
import '../bloc/detail/user_detail_state.dart';

class UserDetailPage extends StatelessWidget {
  final int id;
  const UserDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User detail')),
      body: BlocConsumer<UserDetailBloc, UserDetailState>(
        listener: (_, __) {},
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.error != null) {
            return Center(child: Text(state.error!));
          }
          final user = state.user;
          if (user == null) {
            context.read<UserDetailBloc>().add(LoadUserDetail(id));
            return const Center(child: CircularProgressIndicator());
          }
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: user.avatar != null ? NetworkImage(user.avatar!) : null,
                  child: user.avatar == null ? Text(user.firstName[0]) : null,
                ),
                const SizedBox(height: 16),
                Text(user.fullName, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Row(children: [const Icon(Icons.email), const SizedBox(width: 8), Text(user.email ?? 'No email')]),
                const SizedBox(height: 8),
                Row(children: [const Icon(Icons.phone), const SizedBox(width: 8), Text(user.phone ?? 'N/A')]),
              ],
            ),
          );
        },
      ),
    );
  }
}