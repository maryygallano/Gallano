import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class MaterialCupertinoDemo extends StatefulWidget {
  const MaterialCupertinoDemo({super.key});

  @override
  State<MaterialCupertinoDemo> createState() => _MaterialCupertinoDemoState();
}

class _MaterialCupertinoDemoState extends State<MaterialCupertinoDemo> {
  bool _isMaterial = true;
  bool _switchValue = false;
  double _sliderValue = 0.5;
  String _selectedItem = 'Option 1';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isMaterial ? 'Material Design' : 'Cupertino Design'),
        actions: [
          IconButton(
            icon: Icon(_isMaterial ? Icons.phone_iphone : Icons.android),
            onPressed: () {
              setState(() {
                _isMaterial = !_isMaterial;
              });
            },
          ),
        ],
      ),
      body: _isMaterial ? _buildMaterialUI() : _buildCupertinoUI(),
    );
  }

  Widget _buildMaterialUI() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Material Design Components',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          
          // Material Button
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Material Button Pressed!')),
              );
            },
            child: const Text('Material Button'),
          ),
          const SizedBox(height: 16),
          
          // Material Switch
          Row(
            children: [
              const Text('Material Switch:'),
              Switch(
                value: _switchValue,
                onChanged: (value) {
                  setState(() {
                    _switchValue = value;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Material Slider
          const Text('Material Slider:'),
          Slider(
            value: _sliderValue,
            onChanged: (value) {
              setState(() {
                _sliderValue = value;
              });
            },
          ),
          const SizedBox(height: 16),
          
          // Material Dropdown
          const Text('Material Dropdown:'),
          DropdownButton<String>(
            value: _selectedItem,
            items: const [
              DropdownMenuItem(value: 'Option 1', child: Text('Option 1')),
              DropdownMenuItem(value: 'Option 2', child: Text('Option 2')),
              DropdownMenuItem(value: 'Option 3', child: Text('Option 3')),
            ],
            onChanged: (value) {
              setState(() {
                _selectedItem = value!;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCupertinoUI() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Cupertino Components',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          
          // Cupertino Button
          CupertinoButton.filled(
            onPressed: () {
              showCupertinoDialog(
                context: context,
                builder: (context) => CupertinoAlertDialog(
                  title: const Text('Cupertino Button'),
                  content: const Text('Cupertino Button Pressed!'),
                  actions: [
                    CupertinoDialogAction(
                      child: const Text('OK'),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              );
            },
            child: const Text('Cupertino Button'),
          ),
          const SizedBox(height: 16),
          
          // Cupertino Switch
          Row(
            children: [
              const Text('Cupertino Switch:'),
              CupertinoSwitch(
                value: _switchValue,
                onChanged: (value) {
                  setState(() {
                    _switchValue = value;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Cupertino Slider
          const Text('Cupertino Slider:'),
          CupertinoSlider(
            value: _sliderValue,
            onChanged: (value) {
              setState(() {
                _sliderValue = value;
              });
            },
          ),
          const SizedBox(height: 16),
          
          // Cupertino Picker
          const Text('Cupertino Picker:'),
          SizedBox(
            height: 100,
            child: CupertinoPicker(
              itemExtent: 32,
              onSelectedItemChanged: (index) {
                setState(() {
                  _selectedItem = 'Option ${index + 1}';
                });
              },
              children: const [
                Text('Option 1'),
                Text('Option 2'),
                Text('Option 3'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
