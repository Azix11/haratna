import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// شريط التنقل السفلي.
class TabShell extends StatelessWidget {
  const TabShell({super.key, required this.shell, required this.destinations});

  final StatefulNavigationShell shell;
  final List<NavigationDestination> destinations;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        destinations: destinations,
        // الضغط على التبويب المفتوح يرجع لأول شاشة فيه.
        onDestinationSelected: (index) =>
            shell.goBranch(index, initialLocation: index == shell.currentIndex),
      ),
    );
  }
}
