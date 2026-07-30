import 'dart:math';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../core/theme/app_theme.dart';
import '../ai_chat/ai_chat_screen.dart';
import '../doctors/doctors_screen.dart';
import '../profile/profile_screen.dart';
import '../records/health_records_screen.dart';
import '../../shared/widgets/common_widgets.dart';
import '../emergency/emergency_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  late AnimationController _heartCtrl;
  late AnimationController _statusDotCtrl;
  int _heartRate = 72;
  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _heartCtrl =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat();
    _statusDotCtrl =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat();

    // Animate heart rate
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) setState(() => _heartRate = 68 + _rng.nextInt(12));
      return mounted;
    });
  }

  @override
  void dispose() {
    _heartCtrl.dispose();
    _statusDotCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 8),
                _buildHealthScore(),
                const SizedBox(height: 24),
                _buildVitalsRow(),
                const SizedBox(height: 24),
                _buildWeeklyChart(),
                const SizedBox(height: 24),
                _buildMedicationCard(),
                const SizedBox(height: 24),
                _buildAppointmentCard(),
                const SizedBox(height: 24),
                _buildQuickActions(),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 130,
      floating: false,
      pinned: true,
      backgroundColor: AppTheme.bgDeep,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0D1F3C), AppTheme.bgDeep],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FadeInLeft(
                          child: Text(
                            _getGreeting(),
                            style: const TextStyle(
                                color: AppTheme.textMuted, fontSize: 13),
                          ),
                        ),
                        FadeInLeft(
                          delay: const Duration(milliseconds: 100),
                          child: const Text(
                            'Pandeeswaran P',
                            style: TextStyle(
                              fontFamily: 'Outfit',
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        FadeInLeft(
                          delay: const Duration(milliseconds: 150),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppTheme.tealDim,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppTheme.borderTeal),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.circle,
                                    color: AppTheme.teal, size: 8),
                                SizedBox(width: 6),
                                Text('Health Score: 92/100',
                                    style: TextStyle(
                                        color: AppTheme.teal,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  FadeInRight(
                    child: MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const ProfileScreen()),
                          );
                        },
                        child: Stack(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: AppTheme.violetDim,
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/images/profile.png',
                                  width: 56,
                                  height: 56,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Icon(
                                      Icons.person,
                                      color: AppTheme.violet,
                                      size: 28),
                                ),
                              ),
                            ),
                            Positioned(
                              right: 0,
                              top: 0,
                              child: AnimatedBuilder(
                                animation: _statusDotCtrl,
                                builder: (_, __) {
                                  final t = _statusDotCtrl.value;
                                  final scale = t <= 0.7
                                      ? 0.95 + (0.05 * (t / 0.7))
                                      : 1.0 - (0.05 * ((t - 0.7) / 0.3));
                                  final spread =
                                      t <= 0.7 ? 10 * (t / 0.7) : 0.0;
                                  final glowOpacity =
                                      t <= 0.7 ? 0.4 * (1 - (t / 0.7)) : 0.0;

                                  return Transform.scale(
                                    scale: scale,
                                    child: Container(
                                      width: 8,
                                      height: 8,
                                      decoration: BoxDecoration(
                                        color: AppTheme.teal,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppTheme.teal
                                                .withOpacity(glowOpacity),
                                            blurRadius: 2,
                                            spreadRadius: spread,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHealthScore() {
    return FadeInUp(
      child: GlassCard(
        padding: EdgeInsets.zero,
        borderColor: AppTheme.borderTeal.withOpacity(0.3),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.violet.withOpacity(0.15),
                AppTheme.teal.withOpacity(0.08)
              ],
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              CircularPercentIndicator(
                radius: 52,
                lineWidth: 8,
                percent: 0.92,
                center: AnimatedBuilder(
                  animation: _heartCtrl,
                  builder: (_, __) {
                    final t = _heartCtrl.value;
                    final scale = t <= 0.7
                        ? 0.95 + (0.05 * (t / 0.7))
                        : 1.0 - (0.05 * ((t - 0.7) / 0.3));
                    final spread = t <= 0.7 ? 10 * (t / 0.7) : 0.0;
                    final glowOpacity = t <= 0.7 ? 0.4 * (1 - (t / 0.7)) : 0.0;

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Transform.scale(
                          scale: scale,
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.rose.withOpacity(glowOpacity),
                                  blurRadius: 2,
                                  spreadRadius: spread,
                                ),
                              ],
                            ),
                            child: const Icon(Icons.favorite,
                                color: AppTheme.rose, size: 20),
                          ),
                        ),
                        Text(
                          '$_heartRate',
                          style: const TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const Text('BPM',
                            style: TextStyle(
                                fontSize: 9, color: AppTheme.textMuted)),
                      ],
                    );
                  },
                ),
                linearGradient: const LinearGradient(
                  colors: [AppTheme.teal, AppTheme.violet],
                ),
                backgroundColor: AppTheme.surface2,
                circularStrokeCap: CircularStrokeCap.round,
                animation: true,
                animationDuration: 1200,
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Overall Health',
                        style:
                            TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                    ShaderMask(
                      shaderCallback: (b) =>
                          AppTheme.tealViolet.createShader(b),
                      child: const Text(
                        'Excellent',
                        style: TextStyle(
                          fontFamily: 'Outfit',
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text('↑ +4 pts this week',
                        style: TextStyle(
                            color: AppTheme.teal,
                            fontSize: 12,
                            fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    _statRow(
                        Icons.directions_walk, '8,432 steps', AppTheme.violet),
                    const SizedBox(height: 6),
                    _statRow(Icons.water_drop, '6/8 glasses', AppTheme.teal),
                    const SizedBox(height: 6),
                    _statRow(Icons.bedtime, '7h 20m sleep', AppTheme.rose),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statRow(IconData icon, String label, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 14),
        const SizedBox(width: 6),
        Text(label,
            style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
      ],
    );
  }

  Widget _buildVitalsRow() {
    return FadeInUp(
      delay: const Duration(milliseconds: 100),
      child: Column(
        children: [
          const SectionHeader(title: 'Today\'s Vitals'),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                VitalChip(
                    label: 'SpO₂',
                    value: '98%',
                    icon: Icons.air,
                    color: AppTheme.teal),
                const SizedBox(width: 12),
                VitalChip(
                    label: 'Blood Pressure',
                    value: '120/80',
                    icon: Icons.monitor_heart,
                    color: AppTheme.rose),
                const SizedBox(width: 12),
                VitalChip(
                    label: 'Glucose',
                    value: '94 mg/dL',
                    icon: Icons.opacity,
                    color: AppTheme.violet),
                const SizedBox(width: 12),
                VitalChip(
                    label: 'Temperature',
                    value: '98.6°F',
                    icon: Icons.thermostat,
                    color: AppTheme.warning),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyChart() {
    return FadeInUp(
      delay: const Duration(milliseconds: 150),
      child: GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
                title: 'Heart Rate Trend', actionLabel: 'See All'),
            const SizedBox(height: 4),
            const Text('This week',
                style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
            const SizedBox(height: 20),
            SizedBox(
              height: 130,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (_) => FlLine(
                      color: AppTheme.border,
                      strokeWidth: 1,
                    ),
                  ),
                  titlesData: FlTitlesData(
                    leftTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        getTitlesWidget: (val, _) {
                          const days = [
                            'Mon',
                            'Tue',
                            'Wed',
                            'Thu',
                            'Fri',
                            'Sat',
                            'Sun'
                          ];
                          final i = val.toInt();
                          if (i < 0 || i >= days.length)
                            return const SizedBox();
                          return Text(days[i],
                              style: const TextStyle(
                                  color: AppTheme.textMuted, fontSize: 10));
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 70),
                        FlSpot(1, 74),
                        FlSpot(2, 68),
                        FlSpot(3, 80),
                        FlSpot(4, 72),
                        FlSpot(5, 76),
                        FlSpot(6, 73),
                      ],
                      isCurved: true,
                      gradient: const LinearGradient(
                          colors: [AppTheme.teal, AppTheme.violet]),
                      barWidth: 3,
                      dotData: FlDotData(
                        getDotPainter: (spot, _, __, ___) => FlDotCirclePainter(
                          radius: 4,
                          color: AppTheme.teal,
                          strokeWidth: 2,
                          strokeColor: AppTheme.bgDeep,
                        ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppTheme.teal.withOpacity(0.2),
                            Colors.transparent
                          ],
                        ),
                      ),
                    ),
                  ],
                  minY: 60,
                  maxY: 90,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMedicationCard() {
    return FadeInUp(
      delay: const Duration(milliseconds: 200),
      child: GlassCard(
        borderColor: AppTheme.violet.withOpacity(0.25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
                title: '💊 Medications Today', actionLabel: 'View All'),
            const SizedBox(height: 16),
            _medItem('Lisinopril 10mg', '8:00 AM', true, AppTheme.teal),
            _medItem('Metformin 500mg', '1:00 PM', false, AppTheme.violet),
            _medItem('Vitamin D3', '9:00 PM', false, AppTheme.warning),
          ],
        ),
      ),
    );
  }

  Widget _medItem(String name, String time, bool taken, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.medication, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600)),
                Text(time,
                    style: const TextStyle(
                        color: AppTheme.textMuted, fontSize: 12)),
              ],
            ),
          ),
          StatusBadge(
            label: taken ? 'Taken' : 'Pending',
            color: taken ? AppTheme.teal : AppTheme.warning,
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentCard() {
    return FadeInUp(
      delay: const Duration(milliseconds: 250),
      child: GlassCard(
        borderColor: AppTheme.teal.withOpacity(0.2),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                gradient: AppTheme.tealViolet,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.calendar_today,
                  color: Colors.white, size: 26),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Next Appointment',
                      style: TextStyle(
                          color: AppTheme.textMuted,
                          fontSize: 11,
                          letterSpacing: 0.5)),
                  const Text('Dr. Sarah Chen — Cardiologist',
                      style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 14)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          color: AppTheme.teal, size: 12),
                      const SizedBox(width: 4),
                      const Text('Tomorrow, 10:00 AM',
                          style: TextStyle(
                              color: AppTheme.teal,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => _showJoinCallPopup(context),
                child:
                    const Icon(Icons.chevron_right, color: AppTheme.textMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showJoinCallPopup(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.bgCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Join Call',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontFamily: 'Outfit',
            fontWeight: FontWeight.w700,
          ),
        ),
        content: const Text(
          'Your appointment call with Dr. Sarah Chen is ready. Do you want to join now?',
          style: TextStyle(color: AppTheme.textMuted, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Later',
                style: TextStyle(color: AppTheme.textMuted)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.teal,
              foregroundColor: AppTheme.bgDeep,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Joining call...')),
              );
            },
            child: const Text(
              'Join Now',
              style: TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {
        'icon': Icons.search,
        'label': 'Find\nDoctor',
        'color': AppTheme.teal,
        'route': '/doctors'
      },
      {
        'icon': Icons.emergency,
        'label': 'Emergency\nSOS',
        'color': AppTheme.error,
        'route': '/emergency'
      },
      {
        'icon': Icons.chat_bubble_outline,
        'label': 'AI\nAssistant',
        'color': AppTheme.violet,
        'route': '/ai'
      },
      {
        'icon': Icons.analytics_outlined,
        'label': 'Health\nReport',
        'color': AppTheme.rose,
        'route': '/records'
      },
    ];

    return FadeInUp(
      delay: const Duration(milliseconds: 300),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Quick Actions'),
          const SizedBox(height: 14),
          Row(
            children: actions.map((a) {
              final color = a['color'] as Color;
              return Expanded(
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () {
                      final route = a['route'] as String;
                      if (route == '/doctors') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DoctorsScreen(
                              showBackButton: true,
                            ),
                          ),
                        );
                      } else if (route == '/ai') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AIChatScreen(
                              showBackButton: true,
                            ),
                          ),
                        );
                      } else if (route == '/records') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const HealthRecordsScreen(
                              showBackButton: true,
                            ),
                          ),
                        );
                      } else if (route == '/emergency') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const EmergencyScreen(),
                          ),
                        );
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: GlassCard(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 8),
                        borderColor: color.withOpacity(0.25),
                        child: Column(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(a['icon'] as IconData,
                                  color: color, size: 22),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              a['label'] as String,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 10,
                                color: AppTheme.textMuted,
                                fontWeight: FontWeight.w500,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  String _getGreeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning ☀️';
    if (h < 17) return 'Good afternoon 👋';
    return 'Good evening 🌙';
  }
}
