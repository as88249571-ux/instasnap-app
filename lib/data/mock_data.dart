import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/app_models.dart';

class MockData {
  MockData._();

  static UserProfile defaultUser = const UserProfile(
    id: 'u_main',
    name: 'Aarav Sharma',
    username: 'aarav.snaps',
    bio: 'Visual Storyteller & Night Photographer ✨\nCapturing neon streets, quick snaps & reels 🎬⚡',
    location: 'Mumbai, IN',
    website: 'instasnap.me/aarav',
    followersCount: 14820,
    followingCount: 386,
    snapScore: 84290,
    streakCount: 142,
    avatarGradient: [AppColors.snapYellow, AppColors.instaPink, AppColors.instaPurple],
    initials: 'AS',
    isVerified: true,
    highlights: [
      StoryHighlight(id: 'h1', label: 'Tokyo', icon: Icons.nightlife_rounded, colors: [Color(0xFF00E5FF), Color(0xFF8A2BE2)]),
      StoryHighlight(id: 'h2', label: 'Snaps', icon: Icons.bolt_rounded, colors: [Color(0xFFFFFC00), Color(0xFFFF7A00)]),
      StoryHighlight(id: 'h3', label: 'Setup', icon: Icons.camera_alt_rounded, colors: [Color(0xFFFF2E93), Color(0xFFFF7A00)]),
    ],
    posts: [
      UserPostItem(id: 'up1', title: 'Midnight Neon', caption: 'Cyberpunk alley glow after midnight rain.', gradient: [Color(0xFF1D0C3A), Color(0xFFFF2E93)], icon: Icons.auto_awesome_rounded, likes: 2140, comments: 94, viewsLabel: '48.2K'),
      UserPostItem(id: 'up2', title: 'Golden Streak', caption: '142 days snap streak with the crew 🔥', gradient: [Color(0xFF2B2100), Color(0xFFFFFC00)], icon: Icons.local_fire_department_rounded, likes: 1840, comments: 61, isReel: true, viewsLabel: '92.1K'),
      UserPostItem(id: 'up3', title: 'Ocean Drive', caption: 'Late night coastal drive & synthwave.', gradient: [Color(0xFF06283D), Color(0xFF00E5FF)], icon: Icons.directions_car_filled_rounded, likes: 3420, comments: 140, viewsLabel: '64.7K'),
      UserPostItem(id: 'up4', title: 'Studio Lights', caption: 'Behind the scenes of our latest reel shoot.', gradient: [Color(0xFF2E0249), Color(0xFFA91079)], icon: Icons.videocam_rounded, likes: 1290, comments: 42, isReel: true, viewsLabel: '31.5K'),
    ],
  );

  static const List<StorySnapUser> stories = [
    StorySnapUser(id: 's1', username: 'Your Snap', initials: 'AS', gradient: [AppColors.snapYellow, AppColors.instaOrange], hasUnseenSnap: false, streak: 142),
    StorySnapUser(id: 's2', username: 'zoya.vibes', initials: 'ZV', gradient: [AppColors.instaPink, AppColors.instaPurple], hasUnseenSnap: true, isLive: true, streak: 89),
    StorySnapUser(id: 's3', username: 'kabir.fx', initials: 'KF', gradient: [AppColors.electricCyan, AppColors.instaPurple], hasUnseenSnap: true, streak: 54),
  ];

  static List<FeedPost> feedPosts = [
    FeedPost(
      id: 'fp1',
      authorName: 'Zoya Verma',
      authorHandle: 'zoya.vibes',
      authorInitials: 'ZV',
      authorGradient: [AppColors.instaPink, AppColors.instaPurple],
      location: 'Bandra Fort, Mumbai',
      timeAgo: '18m ago',
      caption: 'Caught the city lights reflecting on wet streets tonight. Drop a ⚡ if you love dark-mode aesthetics!',
      mediaGradient: [Color(0xFF14072B), Color(0xFF7B1FA2), Color(0xFFFF2E93)],
      mediaIcon: Icons.nights_stay_rounded,
      mediaTag: 'SNAP + POST',
      likesCount: 1428,
      commentsCount: 2,
      isVerified: true,
      comments: [
        CommentItem(id: 'cm1', username: 'kabir.fx', text: 'Insane colors 🔥⚡', timeAgo: '10m ago'),
        CommentItem(id: 'cm2', username: 'aarav.snaps', text: 'Pure AMOLED perfection!', timeAgo: '5m ago'),
      ],
    ),
  ];

  static const List<ReelItem> reels = [
    ReelItem(
      id: 'r1',
      creatorHandle: '@kabir.fx',
      creatorInitials: 'KF',
      creatorGradient: [AppColors.electricCyan, AppColors.instaPurple],
      caption: 'Neon rain hyperlapse through downtown streets ⚡🌧️ #InstaSnap #NightVibes',
      audioTitle: 'Midnight Synthwave • Original Audio',
      backgroundGradient: [Color(0xFF080A1F), Color(0xFF311068), Color(0xFFFF2E93)],
      centerIcon: Icons.bolt_rounded,
      likes: 42800,
      comments: 1240,
      shares: 890,
      isFollowing: true,
    ),
  ];

  static const List<SnapChatThread> chatThreads = [
    SnapChatThread(
      id: 'c1',
      name: 'Zoya Verma',
      handle: '@zoya.vibes',
      initials: 'ZV',
      avatarGradient: [AppColors.instaPink, AppColors.instaPurple],
      statusText: 'New Snap • Tap to view',
      timeLabel: '2m',
      streakCount: 89,
      statusType: SnapStatusType.newSnap,
      isOnline: true,
      messages: [
        ChatMessage(id: 'm1', text: 'Sent you a neon street snap! ⚡', isMe: false, time: '10:42 PM', isSnap: true),
        ChatMessage(id: 'm2', text: 'Whoa that framing looks insane 🔥', isMe: true, time: '10:43 PM'),
      ],
    ),
  ];
}
