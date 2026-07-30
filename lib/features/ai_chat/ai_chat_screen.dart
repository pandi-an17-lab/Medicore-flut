import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/common_widgets.dart';

class AIChatScreen extends StatefulWidget {
  final bool showBackButton;

  const AIChatScreen({super.key, this.showBackButton = false});
  @override
  State<AIChatScreen> createState() => _AIChatScreenState();
}

class _AIChatScreenState extends State<AIChatScreen> {
  final _ctrl = TextEditingController();
  final _scroll = ScrollController();
  bool _typing = false;

  final List<_Message> _messages = [
    _Message(
      text:
          "Hello! I'm MediAI, your personal health assistant 🩺\n\nI can help you with:\n• Symptom checking\n• Medication information\n• Health insights\n• Appointment guidance\n\nHow can I assist you today?",
      isAI: true,
    ),
  ];

  final _quickReplies = [
    'Check my symptoms',
    'Medication reminder',
    'My health summary',
    'Book an appointment',
  ];

  final _aiReplies = {
    'Check my symptoms':
        "Please describe your symptoms and I'll help assess them. Include:\n• Location of discomfort\n• Duration\n• Severity (1-10)\n• Any triggers you noticed",
    'Medication reminder':
        "Here are your medications for today:\n\n💊 Lisinopril 10mg — 8:00 AM ✅\n💊 Metformin 500mg — 1:00 PM ⏰\n💊 Vitamin D3 — 9:00 PM ⏰\n\nWould you like me to set a reminder?",
    'My health summary':
        "Based on your recent data:\n\n❤️ Heart Rate: 72 BPM (Normal)\n🩸 Blood Pressure: 120/80 (Normal)\n💉 Blood Glucose: 94 mg/dL (Normal)\n🫁 SpO₂: 98% (Excellent)\n\nYour health score is 92/100 — Keep it up! 🌟",
    'Book an appointment':
        "I'll help you find an available doctor. What type of specialist do you need?\n\n• Cardiologist\n• General Physician\n• Neurologist\n• Dermatologist\n• Pediatrician",
  };

  Future<void> _send([String? quickText]) async {
    final text = quickText ?? _ctrl.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_Message(text: text, isAI: false));
      _ctrl.clear();
      _typing = true;
    });
    _scrollDown();

    await Future.delayed(const Duration(milliseconds: 1400));

    final reply = _aiReplies[text] ??
        "Thank you for your message. Based on your health profile, I'd recommend consulting with one of our specialists for a more accurate assessment. Would you like me to book an appointment?";

    if (mounted) {
      setState(() {
        _messages.add(_Message(text: reply, isAI: true));
        _typing = false;
      });
      _scrollDown();
    }
  }

  void _scrollDown() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(child: _buildMessages()),
            if (_messages.length <= 1) _buildQuickReplies(),
            _buildInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return FadeInDown(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
        decoration: BoxDecoration(
          color: AppTheme.bgCard,
          border: Border(bottom: BorderSide(color: AppTheme.border)),
        ),
        child: Row(
          children: [
            if (widget.showBackButton) ...[
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back_ios_new,
                      color: AppTheme.textPrimary, size: 18),
                ),
              ),
              const SizedBox(width: 12),
            ],
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                gradient: AppTheme.tealViolet,
                borderRadius: BorderRadius.circular(14),
                boxShadow: const [
                  BoxShadow(color: Color(0x4D0FFCBE), blurRadius: 16)
                ],
              ),
              child:
                  const Icon(Icons.psychology, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('MediAI Assistant',
                      style: TextStyle(
                          fontFamily: 'Outfit',
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary)),
                  Row(
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                            color: AppTheme.teal, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 5),
                      const Text('Online • AI-powered',
                          style: TextStyle(
                              color: AppTheme.teal,
                              fontSize: 11,
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                ],
              ),
            ),
            GlassCard(
              padding: const EdgeInsets.all(8),
              child: const Icon(Icons.more_vert,
                  color: AppTheme.textMuted, size: 18),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessages() {
    return ListView.builder(
      controller: _scroll,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      itemCount: _messages.length + (_typing ? 1 : 0),
      itemBuilder: (_, i) {
        if (i == _messages.length && _typing) {
          return _TypingIndicator();
        }
        final msg = _messages[i];
        return FadeInUp(
          duration: const Duration(milliseconds: 300),
          child: _MessageBubble(message: msg),
        );
      },
    );
  }

  Widget _buildQuickReplies() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
        itemCount: _quickReplies.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) => MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => _send(_quickReplies[i]),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.violetDim,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.violet.withOpacity(0.3)),
              ),
              child: Text(_quickReplies[i],
                  style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInput() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        border: Border(top: BorderSide(color: AppTheme.border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _ctrl,
              style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14),
              maxLines: null,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _send(),
              decoration: const InputDecoration(
                hintText: 'Ask about your health...',
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ),
          const SizedBox(width: 10),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: _send,
              child: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: const [
                    BoxShadow(color: Color(0x4D0FFCBE), blurRadius: 12)
                  ],
                ),
                child: const Icon(Icons.send_rounded,
                    color: AppTheme.bgDeep, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Message {
  final String text;
  final bool isAI;
  final DateTime time;
  _Message({required this.text, required this.isAI}) : time = DateTime.now();
}

class _MessageBubble extends StatelessWidget {
  final _Message message;
  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isAI = message.isAI;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment:
            isAI ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          if (isAI) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                gradient: AppTheme.tealViolet,
                borderRadius: BorderRadius.circular(10),
              ),
              child:
                  const Icon(Icons.psychology, color: Colors.white, size: 16),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                gradient: isAI ? null : AppTheme.primaryGradient,
                color: isAI ? AppTheme.surface2 : null,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isAI ? 4 : 18),
                  bottomRight: Radius.circular(isAI ? 18 : 4),
                ),
                border: isAI ? Border.all(color: AppTheme.border) : null,
                boxShadow: isAI
                    ? null
                    : const [
                        BoxShadow(color: Color(0x330FFCBE), blurRadius: 12)
                      ],
              ),
              child: Text(
                message.text,
                style: TextStyle(
                  color: isAI ? AppTheme.textPrimary : AppTheme.bgDeep,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ),
          ),
          if (!isAI) ...[
            const SizedBox(width: 8),
            const CircleAvatar(
              radius: 16,
              backgroundColor: AppTheme.violetDim,
              child: Icon(Icons.person, color: AppTheme.violet, size: 16),
            ),
          ],
        ],
      ),
    );
  }
}

class _TypingIndicator extends StatefulWidget {
  @override
  State<_TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator>
    with TickerProviderStateMixin {
  late List<AnimationController> _ctrls;

  @override
  void initState() {
    super.initState();
    _ctrls = List.generate(
        3,
        (i) => AnimationController(
            vsync: this, duration: const Duration(milliseconds: 600))
          ..repeat(
              reverse: true, period: Duration(milliseconds: 600 + i * 200)));
  }

  @override
  void dispose() {
    for (final c in _ctrls) c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
                gradient: AppTheme.tealViolet,
                borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.psychology, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 8),
          GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                  3,
                  (i) => AnimatedBuilder(
                        animation: _ctrls[i],
                        builder: (_, __) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: AppTheme.teal
                                .withOpacity(0.4 + 0.6 * _ctrls[i].value),
                            shape: BoxShape.circle,
                          ),
                        ),
                      )),
            ),
          ),
        ],
      ),
    );
  }
}
