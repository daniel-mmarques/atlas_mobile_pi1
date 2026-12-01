import 'package:flutter/widgets.dart';

/// Expõe o índice da aba ativa do [StatefulNavigationShell] para as páginas
/// do IndexedStack pausarem subscriptions quando estão off-screen.
class ShellTabScope extends InheritedWidget {
  const ShellTabScope({
    super.key,
    required this.currentIndex,
    required super.child,
  });

  final int currentIndex;

  static int of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ShellTabScope>();
    assert(scope != null, 'ShellTabScope not found');
    return scope!.currentIndex;
  }

  static int? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<ShellTabScope>()
        ?.currentIndex;
  }

  static bool isActive(BuildContext context, int tabIndex) {
    final current = maybeOf(context);
    return current == null || current == tabIndex;
  }

  @override
  bool updateShouldNotify(ShellTabScope oldWidget) =>
      currentIndex != oldWidget.currentIndex;
}
