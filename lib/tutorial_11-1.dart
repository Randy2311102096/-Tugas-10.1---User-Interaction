import 'package:flutter/material.dart';
import 'tutorial_11-2.dart'; // 👈 Langkah 2: Mengimpor file tutorial_11-2

class Tutorial11_1 extends StatefulWidget {
  const Tutorial11_1({super.key});

  @override
  State<Tutorial11_1> createState() => _Tutorial11_1State();
}

class _Tutorial11_1State extends State<Tutorial11_1> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        children: const [
          // Isi Page Pertama (Misal: Home/Dashboard)
          Center(child: Text('Page Home / Utama', style: TextStyle(fontSize: 24))),
          
          // 👈 Langkah 2: Mengubah isi page "Email" dengan class Tutorial11_2
          Tutorial11_2(), 

          // Isi Page Ketiga (Misal: Profile)
          Center(child: Text('Page Profile', style: TextStyle(fontSize: 24))),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.email), label: 'Email'), // Tombol Email
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}