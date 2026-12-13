import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/app_models.dart';
import '../data/mock_data.dart';
import '../widgets/app_widgets.dart';

class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  late List<ReelItem> _reels;

  @override
  void initState() {
    super.initState();
    _reels = List.from(MockData.reels);
  }

  void _toggleLike(int index) {
    setState(() {
      final r = _reels[index];
      final liked = !r.isLiked;
      _reels[index] = r.copyWith(isLiked: liked, likes: liked ? r.likes + 1 : r.likes - 1);
    });
  }

  void _toggleFollow(int index) {
    setState(() {
      final r = _reels[index];
      _reels[index] = r.copyWith(isFollowing: !r.isFollowing);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: _reels.length,
        itemBuilder: (context, index) {
          final reel = _reels[index];
          return Stack(
            fit: StackFit.expand,
            children: [
              Container(
                decoration: BoxDecoration(gradient: LinearGradient(colors: reel.backgroundGradient)),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(reel.centerIcon, size: 64, color: Colors.white),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.snapYellow)),
                        child: const Text('SNAP REEL 60FPS', style: TextStyle(color: AppColors.snapYellow, fontWeight: FontWeight.bold, fontSize: 11)),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                right: 16,
                bottom: 80,
                child: Column(
                  children: [
                    IconButton(
                      icon: Icon(reel.isLiked ? Icons.favorite : Icons.favorite_border, color: reel.isLiked ? AppColors.neonRed : Colors.white, size: 30),
                      onPressed: () => _toggleLike(index),
                    ),
                    Text('${reel.likes}', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 28),
                    Text('${reel.comments}', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    const Icon(Icons.send_rounded, color: Colors.white, size: 26),
                  ],
                ),
              ),
              Positioned(
                left: 16,
                right: 70,
                bottom: 30,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GradientAvatar(initials: reel.creatorInitials, radius: 18, gradient: reel.creatorGradient),
                        const SizedBox(width: 10),
                        Text(reel.creatorHandle, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(reel.caption, style: const TextStyle(color: Colors.white, fontSize: 13.5)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.music_note, color: AppColors.snapYellow, size: 14),
                        const SizedBox(width: 4),
                        Text(reel.audioTitle, style: const TextStyle(color: AppColors.snapYellow, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
