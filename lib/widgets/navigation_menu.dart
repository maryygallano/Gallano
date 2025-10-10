import 'package:flutter/material.dart';
import 'navigation_button.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        NavigationButton(
          text: 'Stateless Hello World',
          icon: Icons.widgets,
          onPressed: () => _navigateToScreen(context, 'stateless'),
        ),
        NavigationButton(
          text: 'Stateful Hello World with Counter',
          icon: Icons.add_circle,
          onPressed: () => _navigateToScreen(context, 'stateful'),
        ),
        NavigationButton(
          text: 'Screen One (Custom Button)',
          icon: Icons.touch_app,
          backgroundColor: Colors.blue,
          onPressed: () => _navigateToScreen(context, 'screen_one'),
        ),
        NavigationButton(
          text: 'Screen Two (Custom Button)',
          icon: Icons.color_lens,
          backgroundColor: Colors.orange,
          onPressed: () => _navigateToScreen(context, 'screen_two'),
        ),
        NavigationButton(
          text: 'Material & Cupertino Demo',
          icon: Icons.phone_android,
          backgroundColor: Colors.green,
          onPressed: () => _navigateToScreen(context, 'material_cupertino'),
        ),
        NavigationButton(
          text: 'Drawer Navigation App',
          icon: Icons.menu,
          backgroundColor: Colors.purple,
          onPressed: () => _navigateToScreen(context, 'drawer'),
        ),
        NavigationButton(
          text: 'Bottom Navigation App',
          icon: Icons.navigation,
          backgroundColor: Colors.teal,
          onPressed: () => _navigateToScreen(context, 'bottom_nav'),
        ),
      ],
    );
  }

  void _navigateToScreen(BuildContext context, String screenType) {
    // Import statements will be handled in the main file
    // This is a placeholder for the navigation logic
  }
}
