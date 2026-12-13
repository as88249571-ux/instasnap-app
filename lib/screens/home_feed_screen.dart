import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/app_models.dart';
import '../data/mock_data.dart';
import '../widgets/app_widgets.dart';

class HomeFeedScreen extends StatefulWidget {
  const HomeFeedScreen({super.key});

  @override
  State<HomeFeedScreen> createState() => _HomeFeedScreenState();
}

class _HomeFeedScreenState extends State<HomeFeedScreen> {
  late List<FeedPost> _posts;
  late List<StorySnapUser> _stories;

  @override
  void initState() {
    super.initState();
    _posts = List.from(MockData.feedPosts);
    _stories = List.from(MockData.stories);
  }

  void _toggleLike(int index) {
    setState(() {
      final p = _posts[index];
      final liked = !p.isLiked;
      _posts[index] = p.copyWith(
        isLiked: liked,
        likesCount: liked ? p.likesCount + 1 : p.likesCount - 1,
      );
    });
  }

  void _addComment(int index, String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      final p = _posts[index];
      final newComment = CommentItem(
        id: 'cm_${DateTime.now().millisecondsSinceEpoch}',
        username: 'aarav.snaps',
        text: text.trim(),
        timeAgo: 'Just now',
      );
      final updatedComments = List<CommentItem>.from(p.comments)..add(newComment);
      _posts[index] = p.copyWith(
        comments: updatedComments,
        commentsCount: p.commentsCount + 1,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text(
          'Home Feed Screen',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
