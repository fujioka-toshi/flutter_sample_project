import 'package:flutter/material.dart';

class EmptyView extends StatelessWidget {
  final String message;

  const EmptyView({
    super.key,
    this.message = 'データがありません',
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        const SizedBox(height: 200),
        const Icon(
          Icons.inbox_outlined,
          size: 48,
        ),
        const SizedBox(height: 16),
        Center(
          child: Text(message),
        ),
      ],
    );
  }
}