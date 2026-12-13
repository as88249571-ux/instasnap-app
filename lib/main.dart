import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/app_theme.dart';
import 'core/app_colors.dart';
import 'screens/login_screen.dart';
import 'screens/home_feed_screen.dart';
import 'screens/reels_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/upload_screen.dart';
import 'screens/user_search_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyB9geIW5orEu9n55x2u3K6QYhc17U0CCJ0",
        authDomain: "instasnap-live.firebaseapp.com",
        projectId: "instasnap-live",
        storageBucket: "instasnap-live.firebasestorage.app",
        messagingSenderId: "257676026142",
        appId: "1:257676026142:web:41ed6cf8341f97a119690f",
      ),
    );
  } catch (e) {
    debugPrint("Firebase init error: $e");
  }
  runApp(const InstaSnapApp());
}

class InstaSnapApp extends StatelessWidget {
  const InstaSnapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InstaSnap',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      builder: (context, child) {
        return Container(
          color: Colors.grey[900],
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: ClipRect(
                child: Scaffold(
                  backgroundColor: AppColors.background,
                  body: child!,
                ),
              ),
            ),
          ),
        );
      },
      home: const LoginScreen(),
    );
  }
}

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeFeedScreen(),
    UserSearchScreen(),
    UploadScreen(),
    ReelsScreen(),
    ChatScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.black,
          border: Border(top: BorderSide(color: Color(0xFF262626), width: 0.5)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex > 4 ? 0 : _currentIndex,
          onTap: (index) {
            if (index == 2) {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (c) => const UploadScreen()),
              );
            } else {
              setState(() => _currentIndex = index >= 2 ? index - 1 : index);
            }
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.black,
          elevation: 0,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white54,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, size: 28),
              activeIcon: Icon(Icons.home_filled, size: 28, color: Colors.white),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search, size: 28),
              activeIcon: Icon(Icons.search, size: 28, color: Colors.white),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_box_outlined, size: 28),
              activeIcon: Icon(Icons.add_box_rounded, size: 28, color: Colors.white),
              label: 'Create',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.movie_creation_outlined, size: 28),
              activeIcon: Icon(Icons.movie_creation, size: 28, color: Colors.white),
              label: 'Reels',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline_rounded, size: 28),
              activeIcon: Icon(Icons.chat_bubble_rounded, size: 28, color: Colors.white),
              label: 'Chats',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline, size: 28),
              activeIcon: Icon(Icons.person, size: 28, color: Colors.white),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}


