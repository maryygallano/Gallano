import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';

class ScreenTwo extends StatefulWidget {
  const ScreenTwo({super.key});

  @override
  State<ScreenTwo> createState() => _ScreenTwoState();
}

class _ScreenTwoState extends State<ScreenTwo> {
  String _selectedColor = 'Purple';
  Color _currentColor = Colors.deepPurple;

  void _changeColor(String colorName, Color color) {
    setState(() {
      _selectedColor = colorName;
      _currentColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Screen Two'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to Screen Two!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'This screen also uses our custom button widget',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 40),
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: _currentColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: _currentColor.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  _selectedColor,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            CustomButton(
              text: 'Red',
              icon: Icons.color_lens,
              backgroundColor: Colors.red,
              onPressed: () => _changeColor('Red', Colors.red),
            ),
            const SizedBox(height: 15),
            CustomButton(
              text: 'Green',
              icon: Icons.color_lens,
              backgroundColor: Colors.green,
              onPressed: () => _changeColor('Green', Colors.green),
            ),
            const SizedBox(height: 15),
            CustomButton(
              text: 'Blue',
              icon: Icons.color_lens,
              backgroundColor: Colors.blue,
              onPressed: () => _changeColor('Blue', Colors.blue),
            ),
            const SizedBox(height: 15),
            CustomButton(
              text: 'Reset',
              icon: Icons.refresh,
              backgroundColor: Colors.grey,
              onPressed: () => _changeColor('Purple', Colors.deepPurple),
            ),
          ],
        ),
      ),
    );
  }
}
