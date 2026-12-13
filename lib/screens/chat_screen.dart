import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/app_models.dart';
import '../data/mock_data.dart';
import '../widgets/app_widgets.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late List<SnapChatThread> _threads;

  @override
  void initState() {
    super.initState();
    _threads = List.from(MockData.chatThreads);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chats & Snaps ?')),
      body: ListView.builder(
        itemCount: _threads.length,
        itemBuilder: (context, i) {
          final t = _threads[i];
          return ListTile(
            leading: GradientAvatar(initials: t.initials, radius: 24, gradient: t.avatarGradient),
            title: Text(t.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            subtitle: Text(t.statusText, style: const TextStyle(color: AppColors.textSecondary)),
            trailing: Text(t.timeLabel, style: const TextStyle(color: AppColors.textMuted)),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (c) => ChatDetailScreen(
                    thread: t,
                    onThreadUpdated: (updated) {
                      setState(() => _threads[i] = updated);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ChatDetailScreen extends StatefulWidget {
  final SnapChatThread thread;
  final ValueChanged<SnapChatThread> onThreadUpdated;
  const ChatDetailScreen({super.key, required this.thread, required this.onThreadUpdated});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  late SnapChatThread _thread;
  final TextEditingController _ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _thread = widget.thread;
  }

  void _send({bool isSnap = false}) {
    final text = _ctrl.text.trim();
    if (!isSnap && text.isEmpty) return;

    final m = ChatMessage(
      id: 'm_${DateTime.now().millisecondsSinceEpoch}',
      text: isSnap ? '🔥 View Once Snap' : text,
      isMe: true,
      time: TimeOfDay.now().format(context),
      isSnap: isSnap,
      isOpened: false,
    );

    setState(() {
      final updatedMsgs = List<ChatMessage>.from(_thread.messages)..add(m);
      _thread = SnapChatThread(
        id: _thread.id,
        name: _thread.name,
        handle: _thread.handle,
        initials: _thread.initials,
        avatarGradient: _thread.avatarGradient,
        statusText: isSnap ? 'Sent View Once Snap ?' : text,
        timeLabel: 'Just now',
        streakCount: _thread.streakCount,
        statusType: SnapStatusType.delivered,
        isOnline: _thread.isOnline,
        messages: updatedMsgs,
      );
    });
    widget.onThreadUpdated(_thread);
    _ctrl.clear();
  }

  void _openSnap(ChatMessage msg, int index) {
    if (msg.isOpened) return;
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        pageBuilder: (c, anim1, anim2) => SnapViewerScreen(
          messageText: msg.text,
          senderName: _thread.name,
          senderInitials: _thread.initials,
          avatarGradient: _thread.avatarGradient,
          onClose: () {
            setState(() {
              final updatedMsgs = List<ChatMessage>.from(_thread.messages);
              updatedMsgs[index] = ChatMessage(
                id: msg.id,
                text: '?? Photo � Opened',
                isMe: msg.isMe,
                time: msg.time,
                isSnap: true,
                isOpened: true,
              );
              _thread = SnapChatThread(
                id: _thread.id,
                name: _thread.name,
                handle: _thread.handle,
                initials: _thread.initials,
                avatarGradient: _thread.avatarGradient,
                statusText: 'Opened',
                timeLabel: 'Just now',
                streakCount: _thread.streakCount,
                statusType: SnapStatusType.openedSnap,
                isOnline: _thread.isOnline,
                messages: updatedMsgs,
              );
            });
            widget.onThreadUpdated(_thread);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_thread.name)),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _thread.messages.length,
              itemBuilder: (context, i) {
                final m = _thread.messages[i];
                if (m.isSnap) {
                  return Align(
                    alignment: m.isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => _openSnap(m, i),
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: m.isOpened ? AppColors.surfaceElevated : AppColors.snapYellow,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              m.isOpened ? Icons.mark_email_read_rounded : Icons.bolt_rounded,
                              color: m.isOpened ? AppColors.textMuted : Colors.black,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              m.isOpened ? 'Opened' : (m.isMe ? 'View Once Snap Sent' : 'New Snap � Tap to view'),
                              style: TextStyle(
                                color: m.isOpened ? AppColors.textMuted : Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }

                return Align(
                  alignment: m.isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: m.isMe ? AppColors.instaPink : AppColors.surfaceElevated,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(m.text, style: const TextStyle(color: Colors.white)),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            color: AppColors.surface,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.camera_alt_rounded, color: AppColors.snapYellow),
                  onPressed: () => _send(isSnap: true),
                ),
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: 'Type a message...',
                      hintStyle: TextStyle(color: AppColors.textSecondary),
                      border: InputBorder.none,
                    ),
                    onSubmitted: (_) => _send(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send_rounded, color: AppColors.instaPink),
                  onPressed: () => _send(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SnapViewerScreen extends StatefulWidget {
  final String messageText;
  final String senderName;
  final String senderInitials;
  final List<Color> avatarGradient;
  final VoidCallback onClose;

  const SnapViewerScreen({
    super.key,
    required this.messageText,
    required this.senderName,
    required this.senderInitials,
    required this.avatarGradient,
    required this.onClose,
  });

  @override
  State<SnapViewerScreen> createState() => _SnapViewerScreenState();
}

class _SnapViewerScreenState extends State<SnapViewerScreen> with SingleTickerProviderStateMixin {
  int _secondsLeft = 10;
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 10))..forward();
    _controller.addListener(() {
      final remaining = (10 * (1.0 - _controller.value)).ceil();
      if (remaining != _secondsLeft && remaining >= 0) {
        setState(() => _secondsLeft = remaining);
      }
    });
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) _closeSnap();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _closeSnap() {
    widget.onClose();
    Navigator.of(context).pop();
  }

  void _showScreenshotAlert() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceElevated,
        title: const Text('Screenshot Alert', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Taking screenshots or screen recording of Snaps may notify the sender.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK', style: TextStyle(color: AppColors.snapYellow)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.95),
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GradientAvatar(initials: widget.senderInitials, radius: 36, gradient: widget.avatarGradient),
                  const SizedBox(height: 16),
                  Text(widget.senderName, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 24),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceElevated,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.snapYellow.withOpacity(0.5)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.bolt_rounded, color: AppColors.snapYellow, size: 48),
                        const SizedBox(height: 16),
                        Text(widget.messageText, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.snapYellow)),
                    child: Text('$_secondsLeft s', style: const TextStyle(color: AppColors.snapYellow, fontWeight: FontWeight.bold)),
                  ),
                  Row(
                    children: [
                      IconButton(icon: const Icon(Icons.camera_alt_outlined, color: Colors.white), tooltip: 'Screenshot Alert', onPressed: _showScreenshotAlert),
                      IconButton(icon: const Icon(Icons.close_rounded, color: Colors.white, size: 28), onPressed: _closeSnap),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: LinearProgressIndicator(value: _controller.value, backgroundColor: Colors.white24, color: AppColors.snapYellow, minHeight: 4),
            ),
          ],
        ),
      ),
    );
  }
}


