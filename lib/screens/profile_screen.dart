import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/app_models.dart';
import '../data/mock_data.dart';
import '../widgets/app_widgets.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late UserProfile _user;

  @override
  void initState() {
    super.initState();
    _user = MockData.defaultUser;
  }

  void _logout() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Text(_user.username, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
        actions: [
          IconButton(icon: const Icon(Icons.add_box_outlined, color: Colors.white, size: 26), onPressed: () {}),
          IconButton(icon: const Icon(Icons.menu, color: Colors.white, size: 26), onPressed: _logout, tooltip: 'Logout / Menu'),
        ],
        bottom: PreferredSize(preferredSize: const Size.fromHeight(0.5), child: Container(color: const Color(0xFF262626), height: 0.5)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              GradientAvatar(initials: _user.initials, radius: 40, gradient: _user.avatarGradient, borderWidth: 2.5),
              const SizedBox(width: 24),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _col('posts', '${_user.posts.length}'),
                    _col('followers', '${(_user.followersCount / 1000).toStringAsFixed(1)}K'),
                    _col('following', '${_user.followingCount}'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(_user.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 2),
          Text(_user.bio, style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.3)),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: const Color(0xFF262626),
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  onPressed: () {},
                  child: const Text('Edit profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: const Color(0xFF262626),
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  onPressed: () {},
                  child: const Text('Share profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 2, mainAxisSpacing: 2),
            itemCount: _user.posts.length,
            itemBuilder: (context, i) {
              final p = _user.posts[i];
              return Container(
                decoration: BoxDecoration(gradient: LinearGradient(colors: p.gradient)),
                child: Center(child: Icon(p.icon, color: Colors.white, size: 28)),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _col(String l, String c) {
    return Column(
      children: [
        Text(c, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(l, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}

