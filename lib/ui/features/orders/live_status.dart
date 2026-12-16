import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/widgets.dart';

import '../../../domain/models/order.dart';

/// يعيد البناء لحظة تغير حالة أي طلب من القائمة.
class LiveStatus extends StatefulWidget {
  const LiveStatus({super.key, required this.orders, required this.builder});

  final List<Order> orders;
  final Widget Function(BuildContext context, DateTime now) builder;

  @override
  State<LiveStatus> createState() => _LiveStatusState();
}

class _LiveStatusState extends State<LiveStatus> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _schedule();
  }

  @override
  void didUpdateWidget(LiveStatus old) {
    super.didUpdateWidget(old);
    _schedule();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _schedule() {
    _timer?.cancel();
    final now = clock.now();
    final waits = [
      for (final order in widget.orders) ?order.untilNextStatus(now),
    ]..sort();
    if (waits.isEmpty) return;
    _timer = Timer(waits.first, () {
      setState(() {});
      _schedule();
    });
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, clock.now());
}
