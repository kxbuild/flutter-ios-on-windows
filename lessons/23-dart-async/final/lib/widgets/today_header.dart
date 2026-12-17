import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TodayHeader extends StatelessWidget {
  const TodayHeader({super.key, required this.done, required this.total});

  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DateFormat('MMM d, EEEE').format(DateTime.now()),
            style: Theme.of(context).textTheme.labelLarge,
          ),
          Text('Today', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text('$done of $total done'),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: total == 0 ? 0 : done / total),
        ],
      ),
    );
  }
}
