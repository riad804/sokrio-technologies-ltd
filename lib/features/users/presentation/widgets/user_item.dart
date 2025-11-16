import 'package:flutter/material.dart';
import '../../domain/entities/user.dart';

class UserItem extends StatelessWidget {
  final User user;
  final VoidCallback onTap;
  const UserItem({super.key, required this.user, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: user.avatar != null ? NetworkImage(user.avatar!) : null,
        child: user.avatar == null ? Text(user.firstName[0]) : null,
      ),
      title: Text(user.fullName),
      subtitle: Text(user.email ?? 'No email'),
      onTap: onTap,
    );
  }
}