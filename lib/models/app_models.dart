import 'package:flutter/material.dart';

class StoryHighlight {
  final String id;
  final String label;
  final IconData icon;
  final List<Color> colors;

  const StoryHighlight({
    required this.id,
    required this.label,
    required this.icon,
    required this.colors,
  });
}

class UserProfile {
  final String id;
  final String name;
  final String username;
  final String bio;
  final String location;
  final String? website;
  final int followersCount;
  final int followingCount;
  final int snapScore;
  final int streakCount;
  final List<Color> avatarGradient;
  final String initials;
  final bool isVerified;
  final List<StoryHighlight> highlights;
  final List<UserPostItem> posts;

  const UserProfile({
    required this.id,
    required this.name,
    required this.username,
    required this.bio,
    required this.location,
    this.website,
    required this.followersCount,
    required this.followingCount,
    required this.snapScore,
    required this.streakCount,
    required this.avatarGradient,
    required this.initials,
    this.isVerified = false,
    this.highlights = const [],
    required this.posts,
  });

  UserProfile copyWith({
    String? name,
    String? bio,
    String? website,
    int? followersCount,
    int? followingCount,
    List<UserPostItem>? posts,
    List<StoryHighlight>? highlights,
  }) {
    return UserProfile(
      id: id,
      name: name ?? this.name,
      username: username,
      bio: bio ?? this.bio,
      location: location,
      website: website ?? this.website,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      snapScore: snapScore,
      streakCount: streakCount,
      avatarGradient: avatarGradient,
      initials: initials,
      isVerified: isVerified,
      highlights: highlights ?? this.highlights,
      posts: posts ?? this.posts,
    );
  }
}

class UserPostItem {
  final String id;
  final String title;
  final String? caption;
  final List<Color> gradient;
  final IconData icon;
  final int likes;
  final int comments;
  final bool isReel;
  final String viewsLabel;

  const UserPostItem({
    required this.id,
    required this.title,
    this.caption,
    required this.gradient,
    required this.icon,
    required this.likes,
    this.comments = 0,
    this.isReel = false,
    this.viewsLabel = '12.4K',
  });
}

class StorySnapUser {
  final String id;
  final String username;
  final String initials;
  final List<Color> gradient;
  final bool hasUnseenSnap;
  final bool isLive;
  final int streak;

  const StorySnapUser({
    required this.id,
    required this.username,
    required this.initials,
    required this.gradient,
    this.hasUnseenSnap = true,
    this.isLive = false,
    this.streak = 0,
  });
}

class CommentItem {
  final String id;
  final String username;
  final String text;
  final String timeAgo;
  final bool isLiked;

  const CommentItem({
    required this.id,
    required this.username,
    required this.text,
    this.timeAgo = 'Just now',
    this.isLiked = false,
  });
}



class FeedPost {
  final String id;
  final String authorName;
  final String authorHandle;
  final String authorInitials;
  final List<Color> authorGradient;
  final String location;
  final String timeAgo;
  final String caption;
  final List<Color> mediaGradient;
  final IconData mediaIcon;
  final String mediaTag;
  final int likesCount;
  final int commentsCount;
  final bool isLiked;
  final bool isVerified;
  final String? localMediaPath;
  final bool isVideo;
  final List<CommentItem> comments;

  const FeedPost({
    required this.id,
    required this.authorName,
    required this.authorHandle,
    required this.authorInitials,
    required this.authorGradient,
    required this.location,
    this.timeAgo = 'Just now',
    required this.caption,
    required this.mediaGradient,
    required this.mediaIcon,
    required this.mediaTag,
    required this.likesCount,
    this.commentsCount = 0,
    this.isLiked = false,
    this.isVerified = false,
    this.localMediaPath,
    this.isVideo = false,
    this.comments = const [],
  });

  FeedPost copyWith({
    int? likesCount,
    int? commentsCount,
    bool? isLiked,
    String? caption,
    List<CommentItem>? comments,
  }) {
    return FeedPost(
      id: id,
      authorName: authorName,
      authorHandle: authorHandle,
      authorInitials: authorInitials,
      authorGradient: authorGradient,
      location: location,
      timeAgo: timeAgo,
      caption: caption ?? this.caption,
      mediaGradient: mediaGradient,
      mediaIcon: mediaIcon,
      mediaTag: mediaTag,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      isLiked: isLiked ?? this.isLiked,
      isVerified: isVerified,
      localMediaPath: localMediaPath,
      isVideo: isVideo,
      comments: comments ?? this.comments,
    );
  }
}

class ReelItem {
  final String id;
  final String creatorHandle;
  final String creatorInitials;
  final List<Color> creatorGradient;
  final String caption;
  final String audioTitle;
  final List<Color> backgroundGradient;
  final IconData centerIcon;
  final int likes;
  final int comments;
  final int shares;
  final bool isLiked;
  final bool isFollowing;

  const ReelItem({
    required this.id,
    required this.creatorHandle,
    required this.creatorInitials,
    required this.creatorGradient,
    required this.caption,
    required this.audioTitle,
    required this.backgroundGradient,
    required this.centerIcon,
    required this.likes,
    this.comments = 120,
    this.shares = 0,
    this.isLiked = false,
    this.isFollowing = false,
  });

  ReelItem copyWith({
    int? likes,
    int? comments,
    int? shares,
    bool? isLiked,
    bool? isFollowing,
  }) {
    return ReelItem(
      id: id,
      creatorHandle: creatorHandle,
      creatorInitials: creatorInitials,
      creatorGradient: creatorGradient,
      caption: caption,
      audioTitle: audioTitle,
      backgroundGradient: backgroundGradient,
      centerIcon: centerIcon,
      likes: likes ?? this.likes,
      comments: comments ?? this.comments,
      shares: shares ?? this.shares,
      isLiked: isLiked ?? this.isLiked,
      isFollowing: isFollowing ?? this.isFollowing,
    );
  }
}


enum SnapStatusType { newSnap, openedSnap, newChat, delivered }

class SnapChatThread {
  final String id;
  final String name;
  final String handle;
  final String initials;
  final List<Color> avatarGradient;
  final String statusText;
  final String timeLabel;
  final int streakCount;
  final SnapStatusType statusType;
  final bool isOnline;
  final List<ChatMessage> messages;
  final bool deleteMessagesAfterViewing;

  const SnapChatThread({
    required this.id,
    required this.name,
    this.handle = '@friend',
    required this.initials,
    required this.avatarGradient,
    required this.statusText,
    required this.timeLabel,
    required this.streakCount,
    this.statusType = SnapStatusType.newSnap,
    this.isOnline = true,
    required this.messages,
    this.deleteMessagesAfterViewing = false,
  });

  SnapChatThread copyWith({
    String? name,
    String? statusText,
    String? timeLabel,
    int? streakCount,
    SnapStatusType? statusType,
    bool? isOnline,
    List<ChatMessage>? messages,
    bool? deleteMessagesAfterViewing,
  }) {
    return SnapChatThread(
      id: id,
      name: name ?? this.name,
      handle: handle,
      initials: initials,
      avatarGradient: avatarGradient,
      statusText: statusText ?? this.statusText,
      timeLabel: timeLabel ?? this.timeLabel,
      streakCount: streakCount ?? this.streakCount,
      statusType: statusType ?? this.statusType,
      isOnline: isOnline ?? this.isOnline,
      messages: messages ?? this.messages,
      deleteMessagesAfterViewing: deleteMessagesAfterViewing ?? this.deleteMessagesAfterViewing,
    );
  }
}

class ChatMessage {
  final String id;
  final String text;
  final bool isMe;
  final String time;
  final bool isSnap;
  final bool isOpened;
  final bool deleteAfterViewing;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.isMe,
    required this.time,
    this.isSnap = false,
    this.isOpened = false,
    this.deleteAfterViewing = false,
  });
}

