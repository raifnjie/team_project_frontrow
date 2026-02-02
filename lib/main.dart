// main.dart - SOLUTION FILE
// GitHub Collaborative Activity: Flutter Team Challenge
// This file contains all features from Rounds 1, 2, and 3

import 'package:flutter/material.dart';
import 'dart:math';

// The main entry point of the app
void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Theme management for color switcher
  int _themeIndex = 0;
  final List<MaterialColor> _themes = [
    Colors.blue,
    Colors.purple,
    Colors.green,
    Colors.orange,
  ];

  void _changeTheme() {
    setState(() {
      _themeIndex = (_themeIndex + 1) % _themes.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // TASK 1: Changed title
      title: 'Flutter Team Challenge - Complete Solution',
      theme: ThemeData(
        // TASK 2: Dynamic theme color based on user selection
        primarySwatch: _themes[_themeIndex],
        brightness: Brightness.light,
      ),
      home: HomePage(onThemeChange: _changeTheme),
    );
  }
}

class HomePage extends StatefulWidget {
  final VoidCallback onThemeChange;

  HomePage({required this.onThemeChange});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // State management for various features
  int _currentIndex = 0;
  bool _showExtraContent = false;
  String _userInput = '';
  final TextEditingController _textController = TextEditingController();

  // Motivational quotes
  final List<String> _quotes = [
    "Code is like humor. When you have to explain it, it's bad.",
    "First, solve the problem. Then, write the code.",
    "Experience is the name everyone gives to their mistakes.",
    "The best error message is the one that never shows up.",
    "Simplicity is the soul of efficiency.",
    "Make it work, make it right, make it fast.",
  ];

  String _currentQuote = '';

  @override
  void initState() {
    super.initState();
    _generateRandomQuote();
  }

  void _generateRandomQuote() {
    setState(() {
      _currentQuote = _quotes[Random().nextInt(_quotes.length)];
    });
  }

  // Build different pages for bottom navigation
  Widget _buildCurrentPage() {
    switch (_currentIndex) {
      case 0:
        return _buildHomePage();
      case 1:
        return _buildAboutPage();
      case 2:
        return _buildSettingsPage();
      default:
        return _buildHomePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TASK 3: Changed AppBar title
        title: Text('Flutter Team Challenge Complete'),
        actions: [
          IconButton(
            icon: Icon(Icons.palette),
            onPressed: widget.onThemeChange,
            tooltip: 'Change Theme',
          ),
        ],
      ),
      body: _buildCurrentPage(),
      // ROUND 3: Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: 'About',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  // HOME PAGE - Contains most features
  Widget _buildHomePage() {
    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // TASK 4: Changed main text
              Text(
                'Welcome to Flutter Collaboration!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              
              // TASK 5: Changed subtitle
              Text(
                'Learning Flutter together through teamwork',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),

              // ROUND 1: Profile Card
              ProfileCard(
                name: 'Team Developer',
                major: 'Computer Science',
                iconData: Icons.person,
              ),
              SizedBox(height: 20),

              // ROUND 1: Icon Gallery (Hobbies/Interests)
              Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'My Interests',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildInterestIcon(Icons.code, 'Coding'),
                          _buildInterestIcon(Icons.games, 'Gaming'),
                          _buildInterestIcon(Icons.music_note, 'Music'),
                          _buildInterestIcon(Icons.sports_soccer, 'Sports'),
                          _buildInterestIcon(Icons.book, 'Reading'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              // ROUND 1: Motivational Quotes
              Card(
                elevation: 2,
                color: Colors.amber.shade50,
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Icon(Icons.format_quote, size: 32, color: Colors.amber),
                      SizedBox(height: 8),
                      Text(
                        _currentQuote,
                        style: TextStyle(
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 12),
                      ElevatedButton.icon(
                        onPressed: _generateRandomQuote,
                        icon: Icon(Icons.refresh),
                        label: Text('New Quote'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              // ROUND 2: Counter Widget
              CounterWidget(),
              SizedBox(height: 20),

              // ROUND 2: Image Display
              Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'Flutter Logo',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          'https://docs.flutter.dev/assets/images/shared/brand/flutter/logo/flutter-lockup.png',
                          height: 80,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(Icons.error, size: 80);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              // ROUND 2: Text Input Field
              Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _textController,
                        decoration: InputDecoration(
                          labelText: 'Enter your message',
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.edit),
                        ),
                        onChanged: (value) {
                          setState(() {
                            _userInput = value;
                          });
                        },
                      ),
                      SizedBox(height: 12),
                      if (_userInput.isNotEmpty)
                        Text(
                          'You typed: $_userInput',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              // ROUND 2: Toggle Switch
              Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Show Extra Content',
                            style: TextStyle(fontSize: 16),
                          ),
                          Switch(
                            value: _showExtraContent,
                            onChanged: (value) {
                              setState(() {
                                _showExtraContent = value;
                              });
                            },
                          ),
                        ],
                      ),
                      if (_showExtraContent)
                        Padding(
                          padding: EdgeInsets.only(top: 12),
                          child: Text(
                            '🎉 You unlocked extra content! This demonstrates conditional rendering in Flutter.',
                            style: TextStyle(color: Colors.green),
                            textAlign: TextAlign.center,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              // TASK 6 & 8: Modified button with custom color and Snackbar
              CustomStyledButton(
                text: 'Show Notification',
                color: Colors.green,
                onPressed: () {
                  // ROUND 3: Snackbar Notification
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Button clicked! Great job! 🎉'),
                      duration: Duration(seconds: 2),
                      behavior: SnackBarBehavior.floating,
                      action: SnackBarAction(
                        label: 'Undo',
                        onPressed: () {},
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 30),

              // TASK 7: Added new text widget with creator name
              Text(
                'Created by: Flutter Team Challenge Participants',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ABOUT PAGE - Contains scrollable list
  Widget _buildAboutPage() {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'About This App',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'This app demonstrates all features from the GitHub Collaborative Activity:',
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 20),

            // ROUND 3: Scrollable List
            Text(
              'Features Implemented:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            _buildFeatureList(),
          ],
        ),
      ),
    );
  }

  // ROUND 3: Scrollable ListView
  Widget _buildFeatureList() {
    final List<Map<String, dynamic>> features = [
      {
        'title': 'Profile Card',
        'description': 'User profile with avatar and info',
        'icon': Icons.person,
        'round': 1
      },
      {
        'title': 'Color Theme Switcher',
        'description': 'Multiple color themes to choose from',
        'icon': Icons.palette,
        'round': 1
      },
      {
        'title': 'Motivational Quotes',
        'description': 'Rotating inspirational quotes',
        'icon': Icons.format_quote,
        'round': 1
      },
      {
        'title': 'Icon Gallery',
        'description': 'Visual representation of interests',
        'icon': Icons.grid_view,
        'round': 1
      },
      {
        'title': 'Counter Widget',
        'description': 'Interactive increment/decrement counter',
        'icon': Icons.add_circle,
        'round': 2
      },
      {
        'title': 'Image Display',
        'description': 'Network image loading',
        'icon': Icons.image,
        'round': 2
      },
      {
        'title': 'Text Input Field',
        'description': 'User text input with live display',
        'icon': Icons.text_fields,
        'round': 2
      },
      {
        'title': 'Toggle Switch',
        'description': 'Show/hide content dynamically',
        'icon': Icons.toggle_on,
        'round': 2
      },
      {
        'title': 'Scrollable List',
        'description': 'ListView with multiple items',
        'icon': Icons.list,
        'round': 3
      },
      {
        'title': 'Bottom Navigation',
        'description': 'Multi-page navigation system',
        'icon': Icons.navigation,
        'round': 3
      },
      {
        'title': 'Snackbar Notifications',
        'description': 'Toast-style user feedback',
        'icon': Icons.notifications,
        'round': 3
      },
      {
        'title': 'Custom Widget',
        'description': 'Reusable styled button component',
        'icon': Icons.widgets,
        'round': 3
      },
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: features.length,
      itemBuilder: (context, index) {
        final feature = features[index];
        return Card(
          margin: EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: _getRoundColor(feature['round']),
              child: Icon(feature['icon'], color: Colors.white, size: 20),
            ),
            title: Text(
              feature['title'],
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(feature['description']),
            trailing: Chip(
              label: Text(
                'Round ${feature['round']}',
                style: TextStyle(fontSize: 10, color: Colors.white),
              ),
              backgroundColor: _getRoundColor(feature['round']),
            ),
          ),
        );
      },
    );
  }

  // SETTINGS PAGE
  Widget _buildSettingsPage() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.settings, size: 80, color: Colors.grey),
            SizedBox(height: 20),
            Text(
              'Settings',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              'This page could contain app settings, preferences, and configuration options.',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            CustomStyledButton(
              text: 'Reset to Defaults',
              color: Colors.orange,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Settings reset to defaults'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Helper method for interest icons
  Widget _buildInterestIcon(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 32, color: Theme.of(context).primaryColor),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(fontSize: 10),
        ),
      ],
    );
  }

  // Helper method for round colors
  Color _getRoundColor(int round) {
    switch (round) {
      case 1:
        return Colors.green;
      case 2:
        return Colors.orange;
      case 3:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
}

// ROUND 1: Profile Card Widget
class ProfileCard extends StatelessWidget {
  final String name;
  final String major;
  final IconData iconData;

  ProfileCard({
    required this.name,
    required this.major,
    required this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Theme.of(context).primaryColor,
              child: Icon(iconData, size: 35, color: Colors.white),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Major: $major',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            Icon(Icons.edit, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

// ROUND 2: Counter Widget
class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Counter Demo',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              '$_count',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () => setState(() => _count--),
                  icon: Icon(Icons.remove),
                  label: Text('Decrease'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                ),
                SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () => setState(() => _count = 0),
                  icon: Icon(Icons.refresh),
                  label: Text('Reset'),
                ),
                SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () => setState(() => _count++),
                  icon: Icon(Icons.add),
                  label: Text('Increase'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ROUND 3: Custom Widget - Reusable Styled Button
class CustomStyledButton extends StatelessWidget {
  final String text;
  final Color color;
  final VoidCallback onPressed;

  CustomStyledButton({
    required this.text,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Text(
          text,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}