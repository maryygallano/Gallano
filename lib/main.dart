import 'package:flutter/material.dart';

void main() {
  runApp(const MakeupBookingApp());
}

class MakeupBookingApp extends StatelessWidget {
  const MakeupBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Makeup Artist Booking',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      home: const MakeupBookingHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MakeupBookingHome extends StatelessWidget {
  const MakeupBookingHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Book Makeup Artist'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 1. Navigation bar using Row with icons spaced evenly
            _BookingNavigationBar(),
            
            SizedBox(height: 30),
            
            // 2. Stack layout with background image and floating button overlay
            _FeaturedArtistCard(),
            
            SizedBox(height: 30),
            
            // 3. Flexible inside Column to resize widgets dynamically
            _BookingOptionsLayout(),
            
            SizedBox(height: 30),
            
            // 4. Chat bubble UI using Container with padding, margin, and rounded borders
            _CustomerSupportChat(),
            
            SizedBox(height: 30),
            
            // 5. Row and Column in same widget tree to form grid-like layout
            _ServiceCategoriesGrid(),
          ],
        ),
      ),
    );
  }
}

// 1. Navigation bar using Row with icons spaced evenly
class _BookingNavigationBar extends StatelessWidget {
  const _BookingNavigationBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.pink.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.pink.shade200),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _NavItem(icon: Icons.home, label: 'Home'),
          _NavItem(icon: Icons.search, label: 'Find Artist'),
          _NavItem(icon: Icons.favorite, label: 'Saved'),
          _NavItem(icon: Icons.person, label: 'Profile'),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: Colors.pink.shade600,
          size: 24,
        ),
        const SizedBox(height: 4),
            Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.pink.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// 2. Stack layout with background image and floating button overlay
class _FeaturedArtistCard extends StatelessWidget {
  const _FeaturedArtistCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background image (using gradient as placeholder)
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.pink.shade300,
                  Colors.purple.shade300,
                ],
              ),
            ),
            child: const Center(
              child: Text(
                'Featured Makeup Artist\nSarah Johnson - 5⭐ Rating',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          // Floating button overlay
          Positioned(
            bottom: 16,
            right: 16,
            child: FloatingActionButton(
              onPressed: () {},
              backgroundColor: Colors.white,
              child: Icon(
                Icons.book_online,
                color: Colors.pink.shade600,
              ),
            ),
          ),
          // Text overlay
          const Positioned(
            top: 16,
            left: 16,
            child: Text(
              'Book Now',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    offset: Offset(1, 1),
                    blurRadius: 3,
                    color: Colors.black54,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 3. Flexible inside Column to resize widgets dynamically
class _BookingOptionsLayout extends StatelessWidget {
  const _BookingOptionsLayout();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Column(
        children: [
          // Fixed height widget
          Container(
            height: 60,
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue.shade200,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                'Quick Booking Options',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade800,
                ),
              ),
            ),
          ),
          // Flexible widget that takes remaining space
          Flexible(
            flex: 2,
            child: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text(
                  'Book Appointment\n(2/3 of space)\nTap to schedule',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
            ),
          ),
          // Flexible widget that takes remaining space
          Flexible(
            flex: 1,
            child: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.orange.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text(
                  'View Portfolio\n(1/3 of space)',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 4. Chat bubble UI using Container with padding, margin, and rounded borders
class _CustomerSupportChat extends StatelessWidget {
  const _CustomerSupportChat();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Customer Support Chat',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        // Sent message (right aligned)
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              margin: const EdgeInsets.only(left: 50, bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.pink.shade200,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
              ),
              child: const Text(
                'Hi! I\'d like to book a makeup session for my wedding.',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
        // Received message (left aligned)
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(right: 50, bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: const Text(
                'Hello! I\'d be happy to help you with your wedding makeup. What date are you looking for?',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
        // Another sent message
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              margin: const EdgeInsets.only(left: 50, bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.pink.shade200,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
              ),
              child: const Text(
                'Perfect! It\'s on June 15th. What are your rates?',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// 5. Row and Column in same widget tree to form grid-like layout
class _ServiceCategoriesGrid extends StatelessWidget {
  const _ServiceCategoriesGrid();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          'Makeup Services',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 16),
        // First row
        Row(
          children: [
            Expanded(
              child: _GridItem(
                title: 'Bridal',
                icon: Icons.favorite,
                color: Colors.pink,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _GridItem(
                title: 'Party',
                icon: Icons.celebration,
                color: Colors.purple,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _GridItem(
                title: 'Photo',
                icon: Icons.camera_alt,
                color: Colors.blue,
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        // Second row
        Row(
          children: [
            Expanded(
              child: _GridItem(
                title: 'Events',
                icon: Icons.event,
                color: Colors.green,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _GridItem(
                title: 'Special',
                icon: Icons.star,
                color: Colors.orange,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _GridItem(
                title: 'Consult',
                icon: Icons.chat,
                color: Colors.teal,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _GridItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final MaterialColor color;

  const _GridItem({
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: color.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.shade300),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: color.shade700,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: color.shade700,
            ),
          ),
        ],
      ),
    );
  }
}