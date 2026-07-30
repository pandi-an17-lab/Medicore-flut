import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/common_widgets.dart';

class EmergencyScreen extends StatefulWidget {
  final bool showBackButton;

  const EmergencyScreen({super.key, this.showBackButton = true});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseCtrl;
  bool _isSosActive = false;

  @override
  void initState() {
    super.initState();
    _pulseCtrl =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat();
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    super.dispose();
  }

  void _triggerSos() async {
    setState(() => _isSosActive = true);
    // Simulate sending SOS
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          backgroundColor: AppTheme.bgCard,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: AppTheme.success),
              SizedBox(width: 8),
              Text('SOS Sent',
                  style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w700)),
            ],
          ),
          content: const Text(
            'Emergency services and your contacts have been notified of your location.',
            style: TextStyle(color: AppTheme.textMuted, height: 1.4),
          ),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.teal,
                foregroundColor: AppTheme.bgDeep,
              ),
              onPressed: () {
                Navigator.pop(ctx);
                setState(() => _isSosActive = false);
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: widget.showBackButton
            ? MouseRegion(
                cursor: SystemMouseCursors.click,
                child: IconButton(
                  hoverColor: Colors.transparent,
                  icon: const Icon(Icons.arrow_back_ios_new,
                      color: AppTheme.textPrimary, size: 18),
                  onPressed: () => Navigator.pop(context),
                ),
              )
            : null,
        title: const Text('Emergency SOS',
            style: TextStyle(
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w700,
                color: AppTheme.error)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppTheme.textPrimary),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              FadeInDown(
                child: const Text(
                  'Are you in an emergency?',
                  style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary),
                ),
              ),
              const SizedBox(height: 8),
              FadeInDown(
                delay: const Duration(milliseconds: 100),
                child: const Text(
                  'Hold the button below to alert emergency services and your contacts.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppTheme.textMuted, fontSize: 14, height: 1.4),
                ),
              ),
              const SizedBox(height: 48),
              FadeInUp(
                delay: const Duration(milliseconds: 200),
                child: _buildSosButton(),
              ),
              const SizedBox(height: 48),
              FadeInUp(
                delay: const Duration(milliseconds: 300),
                child: _buildQuickCalls(),
              ),
              const SizedBox(height: 32),
              FadeInUp(
                delay: const Duration(milliseconds: 400),
                child: _buildMedicalId(),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSosButton() {
    return GestureDetector(
      onLongPress: _isSosActive ? null : _triggerSos,
      child: AnimatedBuilder(
        animation: _pulseCtrl,
        builder: (_, __) {
          final t = _pulseCtrl.value;
          final spread = 20 + (40 * t);
          final opacity = 1.0 - t;

          return Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.bgCard,
              boxShadow: [
                if (!_isSosActive)
                  BoxShadow(
                    color: AppTheme.error.withOpacity(opacity * 0.5),
                    blurRadius: spread,
                    spreadRadius: spread / 2,
                  ),
              ],
            ),
            child: Container(
              margin: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [AppTheme.error, AppTheme.error.withOpacity(0.8)],
                ),
                boxShadow: const [
                  BoxShadow(
                      color: Color(0x66EF4444),
                      blurRadius: 20,
                      offset: Offset(0, 10)),
                ],
              ),
              child: Center(
                child: _isSosActive
                    ? const CircularProgressIndicator(color: AppTheme.bgDeep)
                    : const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.warning_rounded,
                              color: AppTheme.bgDeep, size: 48),
                          SizedBox(height: 4),
                          Text('SOS',
                              style: TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.bgDeep)),
                          Text('HOLD 3 SEC',
                              style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.bgDeep)),
                        ],
                      ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuickCalls() {
    final calls = [
      {
        'title': 'Ambulance',
        'number': '108',
        'icon': Icons.local_hospital,
        'color': AppTheme.error
      },
      {
        'title': 'Police',
        'number': '100',
        'icon': Icons.local_police,
        'color': AppTheme.teal
      },
      {
        'title': 'Fire',
        'number': '112',
        'icon': Icons.local_fire_department,
        'color': AppTheme.warning
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Quick Call'),
        const SizedBox(height: 16),
        Row(
          children: calls.map((c) {
            final color = c['color'] as Color;
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: GlassCard(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  borderColor: color.withOpacity(0.3),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content:
                            Text('Calling ${c['title']} (${c['number']})...')));
                  },
                  child: Column(
                    children: [
                      Icon(c['icon'] as IconData, color: color, size: 28),
                      const SizedBox(height: 8),
                      Text(c['title'] as String,
                          style: const TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                      Text(c['number'] as String,
                          style: TextStyle(
                              color: color,
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              fontFamily: 'Outfit')),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildMedicalId() {
    return GlassCard(
      borderColor: AppTheme.borderTeal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.medical_information, color: AppTheme.teal, size: 20),
              SizedBox(width: 8),
              Text('Medical ID',
                  style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary)),
              Spacer(),
              Text('View Full',
                  style: TextStyle(
                      color: AppTheme.teal,
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildMedicalInfo('Blood Type', 'B+', AppTheme.rose),
              const SizedBox(width: 24),
              _buildMedicalInfo('Age', '25', AppTheme.violet),
              const SizedBox(width: 24),
              _buildMedicalInfo('Weight', '76kg', AppTheme.warning),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: AppTheme.border),
          ),
          const Text('Allergies',
              style: TextStyle(
                  color: AppTheme.textMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          const Text('Penicillin, Peanuts',
              style: TextStyle(
                  color: AppTheme.error,
                  fontSize: 14,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          const Text('Emergency Contacts',
              style: TextStyle(
                  color: AppTheme.textMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          const Text('Lavanya Pandi (Spouse) - +91 8670004300',
              style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildMedicalInfo(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
        const SizedBox(height: 2),
        Text(value,
            style: TextStyle(
                color: color,
                fontSize: 16,
                fontWeight: FontWeight.w800,
                fontFamily: 'Outfit')),
      ],
    );
  }
}
