import 'package:flutter/material.dart';
import 'partner_store_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 1; // Default to 'Partner Store' tab (index 1)

  final List<String> _navigationLabels = [
    'Home',
    'Partner Store',
    'Scan',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF8),
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            // Home Tab Placeholder
            _buildTabPlaceholder('Home Screen', Icons.home_outlined),
            // Partner Store Screen (Main UI)
            const PartnerStoreScreen(),
            // Scan Tab Placeholder
            _buildTabPlaceholder(
              'Scan QR Code',
              Icons.qr_code_scanner_outlined,
            ),
            // Profile Tab Placeholder
            _buildTabPlaceholder('User Profile', Icons.person_outline),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF107C41),
          unselectedItemColor: const Color(0xFF9E9E9E),
          selectedFontSize: 11,
          unselectedFontSize: 11,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
          items: [
            BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Icon(
                  _currentIndex == 0 ? Icons.home : Icons.home_outlined,
                ),
              ),
              label: _navigationLabels[0],
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Icon(
                  _currentIndex == 1 ? Icons.store : Icons.store_outlined,
                ),
              ),
              label: _navigationLabels[1],
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Icon(
                  _currentIndex == 2
                      ? Icons.qr_code_scanner
                      : Icons.qr_code_scanner_outlined,
                ),
              ),
              label: _navigationLabels[2],
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Icon(
                  _currentIndex == 3 ? Icons.person : Icons.person_outline,
                ),
              ),
              label: _navigationLabels[3],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabPlaceholder(String text, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: const Color(0xFF107C41).withValues(alpha: 0.3)),
          const SizedBox(height: 16),
          Text(
            text,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'GreenPoint Customer App',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade400),
          ),
        ],
      ),
    );
  }
}
