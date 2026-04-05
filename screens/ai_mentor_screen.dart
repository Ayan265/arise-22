// lib/screens/ai_mentor_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class AiMentorScreen extends StatefulWidget {
  const AiMentorScreen({super.key});

  @override
  State<AiMentorScreen> createState() => _AiMentorScreenState();
}

class _AiMentorScreenState extends State<AiMentorScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _isMentorMode = true; // false = antagonist mode
  bool _isTyping = false;

  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      text:
          'ARISE, warrior. Your objective is clear: BUILD WEALTH & CAREER. Every day you delay is a day someone stronger gets ahead. What do you need from me?',
      isUser: false,
      isMentor: true,
    ),
  ];

  final List<_VideoCard> _motivationVideos = const [
    _VideoCard(
      title: 'David Goggins — Stay Hard',
      channelName: 'Motivational Videos',
      duration: '10:32',
      thumbnail: '💪',
      youtubeId: 'nDLb8_wgX50',
    ),
    _VideoCard(
      title: 'The Pain of Discipline vs Regret',
      channelName: 'Mind Fuel',
      duration: '8:45',
      thumbnail: '🔥',
      youtubeId: 'IFmREpgLAMo',
    ),
    _VideoCard(
      title: 'Why You Must Become Obsessed',
      channelName: 'Rise Up',
      duration: '12:00',
      thumbnail: '⚡',
      youtubeId: 'uCq3Tse6tKY',
    ),
    _VideoCard(
      title: 'Work in Silence — Let Success Speak',
      channelName: 'Grind Daily',
      duration: '6:22',
      thumbnail: '🎯',
      youtubeId: 'dGW7SqLWv8w',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() async {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: true, isMentor: true));
      _isTyping = true;
      _inputController.clear();
    });

    _scrollToBottom();

    // Simulate AI response delay
    await Future.delayed(const Duration(seconds: 2));

    final response = _generateResponse(text, _isMentorMode);
    if (mounted) {
      setState(() {
        _isTyping = false;
        _messages.add(
          _ChatMessage(text: response, isUser: false, isMentor: _isMentorMode),
        );
      });
      _scrollToBottom();
    }
  }

  String _generateResponse(String input, bool isMentor) {
    final lower = input.toLowerCase();
    if (isMentor) {
      if (lower.contains('fail') || lower.contains('lose')) {
        return 'Failure is data. Not a death sentence. What specific thing went wrong? Analyze it, fix it, and do not repeat it. The warrior learns from every fall.';
      }
      if (lower.contains('motivat') || lower.contains('tired')) {
        return 'You\'re tired? Good. That means you\'re doing real work. Motivation is a myth — DISCIPLINE is what you build on. Show up anyway. Every. Single. Day.';
      }
      if (lower.contains('stock') || lower.contains('money')) {
        return 'For stock markets: start with understanding fundamental analysis — P/E ratios, earnings reports. Then learn technical analysis. Paper trade first. Compound knowledge like compound interest.';
      }
      return 'Stay locked in. You don\'t need inspiration, you need action. What is ONE thing you can do RIGHT NOW to move your objective forward?';
    } else {
      return 'Look at you, asking for help again. Can\'t figure it out yourself? While you\'re typing here, someone is actually out there DOING it. Stop talking, start acting — or quit. Either way, make a decision.';
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        toolbarHeight: 0, // Hidden to match other screens' neat tab bars
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.accent,
          unselectedLabelColor: AppColors.textMuted,
          indicatorColor: AppColors.accent,
          indicatorSize: TabBarIndicatorSize.label,
          dividerColor: AppColors.border,
          labelStyle: GoogleFonts.barlowCondensed(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
          tabs: const [
            Tab(text: 'MENTOR CHAT'),
            Tab(text: 'BREAK FUEL'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // ── Mentor Chat ──────────────────────────
          Column(
            children: [
              // Mode toggle (Matches HTML Tab Switcher)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  border: Border(bottom: BorderSide(color: AppColors.border)),
                ),
                child: Row(
                  children: [
                    _ModeChip(
                      label: '🧠 MENTOR',
                      active: _isMentorMode,
                      color: AppColors.accent,
                      onTap: () => setState(() => _isMentorMode = true),
                    ),
                    const SizedBox(width: 8),
                    _ModeChip(
                      label: '😈 ANTAGONIST',
                      active: !_isMentorMode,
                      color: AppColors.danger,
                      onTap: () => setState(() => _isMentorMode = false),
                    ),
                    const Spacer(),
                    Text(
                      _isMentorMode ? 'Guiding mode' : 'Challenging mode',
                      style: GoogleFonts.spaceGrotesk(
                        color: AppColors.textMuted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              // Chat messages
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  itemCount: _messages.length + (_isTyping ? 1 : 0),
                  itemBuilder: (ctx, i) {
                    if (_isTyping && i == _messages.length) {
                      return const _TypingIndicator();
                    }
                    return _ChatBubble(message: _messages[i]);
                  },
                ),
              ),
              // Input Field
              Container(
                padding: const EdgeInsets.fromLTRB(
                    16, 12, 16, 24), // Extra bottom padding
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _inputController,
                        style: GoogleFonts.spaceGrotesk(
                          color: AppColors.textPrimary,
                          fontSize: 13,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Ask your mentor anything...',
                          hintStyle: GoogleFonts.spaceGrotesk(
                            color: AppColors.textMuted,
                            fontSize: 13,
                          ),
                          filled: true,
                          fillColor: AppColors.background,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide:
                                const BorderSide(color: AppColors.border),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide:
                                const BorderSide(color: AppColors.border),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(
                                color: AppColors.accent, width: 1.5),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: _sendMessage,
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                              color: AppColors.accent.withOpacity(0.5)),
                        ),
                        child: const Icon(Icons.send_rounded,
                            color: AppColors.accent, size: 20),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // ── Motivation Videos ──────────────────
          ListView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 90),
            children: [
              Text(
                'BREAK-TIME FUEL',
                style: GoogleFonts.barlowCondensed(
                  color: AppColors.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Watch during breaks. Fuel your fire.',
                style: GoogleFonts.spaceGrotesk(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 16),
              ..._motivationVideos.map((v) => _VideoListCard(video: v)),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Local Widgets ──────────────────────────────────────────────────────────

class _ChatMessage {
  final String text;
  final bool isUser;
  final bool isMentor;

  const _ChatMessage({
    required this.text,
    required this.isUser,
    required this.isMentor,
  });
}

class _ChatBubble extends StatelessWidget {
  final _ChatMessage message;

  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;
    final color = isUser
        ? AppColors.primary
        : message.isMentor
            ? AppColors.accent
            : AppColors.danger;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment:
            CrossAxisAlignment.end, // Align to bottom for modern chat feel
        children: [
          if (!isUser) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withOpacity(0.15),
                border: Border.all(color: color.withOpacity(0.4)),
              ),
              child: Center(
                child: Text(
                  message.isMentor ? '🧠' : '😈',
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ),
            const SizedBox(width: 10),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isUser ? color.withOpacity(0.15) : AppColors.surface,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isUser ? 16 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 16),
                ),
                border: Border.all(
                  color: isUser ? color.withOpacity(0.3) : AppColors.border,
                ),
              ),
              child: Text(
                message.text,
                style: GoogleFonts.spaceGrotesk(
                  color: AppColors.textPrimary,
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: 10),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surfaceElevated,
                border: Border.all(color: AppColors.border),
              ),
              child: const Center(
                child: Text('A',
                    style:
                        TextStyle(fontSize: 14, color: AppColors.textPrimary)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.accent.withOpacity(0.15),
              border: Border.all(color: AppColors.accent.withOpacity(0.4)),
            ),
            child: const Center(
              child: Text('🧠', style: TextStyle(fontSize: 14)),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(16),
              ),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              'Thinking...',
              style: GoogleFonts.spaceGrotesk(
                color: AppColors.textMuted,
                fontSize: 13,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeChip extends StatelessWidget {
  final String label;
  final bool active;
  final Color color;
  final VoidCallback onTap;

  const _ModeChip({
    required this.label,
    required this.active,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: active ? color.withOpacity(0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: active ? color.withOpacity(0.4) : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.barlowCondensed(
            color: active ? color : AppColors.textMuted,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }
}

class _VideoCard {
  final String title;
  final String channelName;
  final String duration;
  final String thumbnail;
  final String youtubeId;

  const _VideoCard({
    required this.title,
    required this.channelName,
    required this.duration,
    required this.thumbnail,
    required this.youtubeId,
  });
}

class _VideoListCard extends StatelessWidget {
  final _VideoCard video;

  const _VideoListCard({required this.video});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.accent.withOpacity(0.3)),
            ),
            child: Center(
              child:
                  Text(video.thumbnail, style: const TextStyle(fontSize: 24)),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  video.title,
                  style: GoogleFonts.barlowCondensed(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '${video.channelName}  •  ${video.duration}',
                  style: GoogleFonts.spaceGrotesk(
                    color: AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.15),
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.accent.withOpacity(0.4)),
            ),
            child: const Icon(Icons.play_arrow_rounded,
                color: AppColors.accent, size: 20),
          ),
        ],
      ),
    );
  }
}
