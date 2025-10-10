# Widget Tree Diagram

## Main App Widget Hierarchy

```
MyApp (StatelessWidget)
└── MaterialApp
    └── HomeScreen (StatelessWidget)
        └── Scaffold
            ├── AppBar
            │   └── Text('Hello World App')
            └── Center
                └── Column
                    ├── ElevatedButton (Stateless Hello World)
                    ├── SizedBox
                    ├── ElevatedButton (Stateful Hello World)
                    ├── SizedBox
                    ├── ElevatedButton (Screen One)
                    ├── SizedBox
                    ├── ElevatedButton (Screen Two)
                    ├── SizedBox
                    ├── ElevatedButton (Material & Cupertino Demo)
                    ├── SizedBox
                    ├── ElevatedButton (Drawer Navigation App)
                    ├── SizedBox
                    └── ElevatedButton (Bottom Navigation App)
```

## StatelessWidget Hello World Hierarchy

```
StatelessHelloWorld (StatelessWidget)
└── Scaffold
    ├── AppBar
    │   └── Text('Stateless Hello World')
    └── Center
        └── Column
            ├── Text('Hello World!')
            ├── SizedBox
            └── Text('This is a StatelessWidget')
```

## StatefulWidget Hello World Hierarchy

```
StatefulHelloWorld (StatefulWidget)
└── Scaffold
    ├── AppBar
    │   └── Text('Stateful Hello World')
    ├── Center
    │   └── Column
    │       ├── Text('Hello World!')
    │       ├── SizedBox
    │       ├── Text('This is a StatefulWidget')
    │       ├── SizedBox
    │       ├── Text('You have pushed the button this many times:')
    │       ├── SizedBox
    │       └── Text('$_counter')
    └── FloatingActionButton
        └── Icon(Icons.add)
```

## Custom Button Widget Hierarchy

```
CustomButton (StatelessWidget)
└── Container
    └── ElevatedButton
        └── Row
            ├── Icon (optional)
            ├── SizedBox (if icon present)
            └── Text
```

## Material & Cupertino Demo Hierarchy

```
MaterialCupertinoDemo (StatefulWidget)
└── Scaffold
    ├── AppBar
    │   ├── Text (dynamic title)
    │   └── IconButton (toggle button)
    └── Padding
        └── Column
            ├── Text('Material/Cupertino Components')
            ├── SizedBox
            ├── [Material Components OR Cupertino Components]
            │   ├── Button
            │   ├── Switch
            │   ├── Slider
            │   └── Dropdown/Picker
```

## Drawer Navigation App Hierarchy

```
DrawerNavigationApp (StatefulWidget)
└── Scaffold
    ├── AppBar
    │   └── Text (dynamic title)
    ├── Drawer
    │   └── ListView
    │       ├── DrawerHeader
    │       │   └── Text('Navigation Menu')
    │       ├── ListTile (Home)
    │       └── ListTile (Profile)
    └── [Current Page Widget]
        └── HomePage OR ProfilePage
```

## Bottom Navigation App Hierarchy

```
BottomNavigationApp (StatefulWidget)
└── Scaffold
    ├── AppBar
    │   └── Text (dynamic title)
    ├── [Current Page Widget]
    │   └── DashboardPage OR SettingsPage
    └── BottomNavigationBar
        ├── BottomNavigationBarItem (Dashboard)
        └── BottomNavigationBarItem (Settings)
```

## Widget Hierarchy Explanation

### Parent-Child Relationships:

1. **MyApp** is the root widget that contains the entire application
2. **MaterialApp** provides the app's theme and navigation context
3. **HomeScreen** is the main entry point with navigation buttons
4. **Scaffold** provides the basic app structure (AppBar, Body, etc.)
5. **Center** centers its child widgets
6. **Column** arranges children vertically
7. **ElevatedButton** widgets are leaf nodes that handle user interaction

### Key Design Patterns:

- **Composition over Inheritance**: Widgets are built by combining smaller widgets
- **State Management**: StatefulWidgets manage mutable state, StatelessWidgets are immutable
- **Reusability**: CustomButton is a reusable component used across multiple screens
- **Navigation**: Different navigation patterns (Drawer, BottomNavigationBar) demonstrate flexibility
- **Platform Adaptation**: Material/Cupertino demo shows platform-specific UI components
