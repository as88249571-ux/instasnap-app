import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/app_colors.dart';
import '../models/app_models.dart';
import '../widgets/app_widgets.dart';
import 'chat_screen.dart';

class UserSearchScreen extends StatefulWidget {
  const UserSearchScreen({super.key});

  @override
  State<UserSearchScreen> createState() => _UserSearchScreenState();
}

class _UserSearchScreenState extends State<UserSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  final List<Map<String, dynamic>> _mockUsers = [
    {
      'name': 'Zoya Verma',
      'handle': 'zoya.vibes',
      'initials': 'ZV',
      'bio': 'Neon lights & midnight stories ⚡',
      'gradient': [AppColors.instaPink, AppColors.instaPurple],
    },
    {
      'name': 'Kabir Khan',
      'handle': 'kabir.fx',
      'initials': 'KK',
      'bio': 'Reels creator & synthwave fan 🎬',
      'gradient': [AppColors.electricCyan, AppColors.instaPurple],
    },
    {
      'name': 'Aarav Sharma',
      'handle': 'aarav.snaps',
      'initials': 'AS',
      'bio': 'Visual Storyteller & Night Photographer ✨',
      'gradient': [AppColors.snapYellow, AppColors.instaPink],
    },
    {
      'name': 'Riya Sen',
      'handle': 'riya.snap',
      'initials': 'RS',
      'bio': 'Coffee & 140+ day streak 🔥',
      'gradient': [AppColors.instaOrange, AppColors.instaPink],
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openChat(Map<String, dynamic> user) {
    final thread = SnapChatThread(
      id: 'chat_${user['handle']}',
      name: user['name'],
      handle: '@${user['handle']}',
      initials: user['initials'],
      avatarGradient: user['gradient'],
      statusText: 'Active recently',
      timeLabel: 'Now',
      streakCount: 42,
      messages: [
        ChatMessage(id: 'm1', text: 'Hey! Saw your profile on InstaSnap ?', isMe: false, time: 'Just now'),
      ],
    );

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (c) => ChatDetailScreen(
          thread: thread,
          onThreadUpdated: (_) {},
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredUsers = _mockUsers.where((u) {
      final name = u['name'].toLowerCase();
      final handle = u['handle'].toLowerCase();
      return name.contains(_query.toLowerCase()) || handle.contains(_query.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: TextField(
          controller: _searchController,
          style: const TextStyle(color: Colors.white),
          onChanged: (v) => setState(() => _query = v),
          decoration: const InputDecoration(
            hintText: 'Search users or handles...',
            hintStyle: TextStyle(color: AppColors.textSecondary),
            border: InputBorder.none,
          ),
        ),
        actions: [
          if (_query.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear, color: Colors.white),
              onPressed: () {
                _searchController.clear();
                setState(() => _query = '');
              },
            ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(color: const Color(0xFF262626), height: 0.5),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('users').snapshots(),
        builder: (context, snapshot) {
          List<Map<String, dynamic>> displayUsers = List.from(filteredUsers);

          if (snapshot.hasData && snapshot.data!.docs.isNotEmpty) {
            for (var doc in snapshot.data!.docs) {
              final data = doc.data() as Map<String, dynamic>;
              displayUsers.add({
                'name': data['name'] ?? 'Firestore User',
                'handle': data['username'] ?? 'user',
                'initials': data['initials'] ?? 'FU',
                'bio': data['bio'] ?? 'InstaSnap Member',
                'gradient': [AppColors.instaPurple, AppColors.instaPink],
              });
            }
          }

          return ListView.builder(
            itemCount: displayUsers.length,
            itemBuilder: (context, i) {
              final u = displayUsers[i];
              return ListTile(
                leading: GradientAvatar(
                  initials: u['initials'],
                  radius: 24,
                  gradient: u['gradient'],
                ),
                title: Text(u['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                subtitle: Text('@${u['handle']} • ${u['bio']}', style: const TextStyle(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
                trailing: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.instaPink,
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () => _openChat(u),
                  child: const Text('Chat / Snap', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
                onTap: () => _openChat(u),
              );
            },
          );
        },
      ),
    );
  }
}
