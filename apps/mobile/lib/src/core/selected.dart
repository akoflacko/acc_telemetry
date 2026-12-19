import 'package:control/control.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Rebuilds [builder] only when the selected slice of [controller]'s state
/// changes (by `==`; freezed models compare by value).
class Selected<S extends Object, T> extends StatefulWidget {
  const Selected({required this.controller, required this.selector, required this.builder, super.key});

  final StateController<S> controller;
  final T Function(S state) selector;
  final Widget Function(BuildContext context, T value) builder;

  @override
  State<Selected<S, T>> createState() => _SelectedState<S, T>();
}

class _SelectedState<S extends Object, T> extends State<Selected<S, T>> {
  late ValueListenable<T> _value = _select();

  ValueListenable<T> _select() => widget.controller.select(widget.selector, (a, b) => a != b);

  @override
  void didUpdateWidget(Selected<S, T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) _value = _select();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<T>(
    valueListenable: _value,
    builder: (context, value, _) => widget.builder(context, value),
  );
}
