import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/common_widgets.dart';

class HealthRecordsScreen extends StatefulWidget {
  final bool showBackButton;

  const HealthRecordsScreen({super.key, this.showBackButton = false});
  @override
  State<HealthRecordsScreen> createState() => _HealthRecordsScreenState();
}

class _HealthRecordsScreenState extends State<HealthRecordsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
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
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabCtrl,
                children: [
                  _buildAnalyticsTab(),
                  _buildLabResultsTab(),
                  _buildTimelineTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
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
          FadeInLeft(
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Health Records',
                    style: TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary)),
                Text('Your complete health data',
                    style: TextStyle(color: AppTheme.textMuted, fontSize: 13)),
              ],
            ),
          ),
          const Spacer(),
          FadeInRight(
            child: GlassCard(
              padding: const EdgeInsets.all(10),
              child: const Icon(Icons.download_outlined,
                  color: AppTheme.teal, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: GlassCard(
        padding: const EdgeInsets.all(4),
        borderRadius: 14,
        child: TabBar(
          controller: _tabCtrl,
          indicator: BoxDecoration(
            gradient: AppTheme.primaryGradient,
            borderRadius: BorderRadius.circular(10),
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          labelColor: AppTheme.bgDeep,
          unselectedLabelColor: AppTheme.textMuted,
          labelStyle:
              const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
          tabs: const [
            Tab(text: 'Analytics'),
            Tab(text: 'Lab Results'),
            Tab(text: 'Timeline'),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyticsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          FadeInUp(child: _buildBpChart()),
          const SizedBox(height: 20),
          FadeInUp(
              delay: const Duration(milliseconds: 100),
              child: _buildWeightChart()),
          const SizedBox(height: 20),
          FadeInUp(
              delay: const Duration(milliseconds: 200),
              child: _buildGlucoseBar()),
        ],
      ),
    );
  }

  Widget _buildBpChart() {
    return GlassCard(
      borderColor: AppTheme.rose.withOpacity(0.2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                      color: AppTheme.rose, shape: BoxShape.circle)),
              const SizedBox(width: 8),
              const Text('Blood Pressure',
                  style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary)),
              const Spacer(),
              const StatusBadge(label: 'Normal', color: AppTheme.teal),
            ],
          ),
          const SizedBox(height: 6),
          const Text('Last 7 days • mmHg',
              style: TextStyle(color: AppTheme.textMuted, fontSize: 11)),
          const SizedBox(height: 16),
          SizedBox(
            height: 140,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (_) =>
                        FlLine(color: AppTheme.border, strokeWidth: 1)),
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
                        getTitlesWidget: (v, _) {
                          const d = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                          final i = v.toInt();
                          return i >= 0 && i < d.length
                              ? Text(d[i],
                                  style: const TextStyle(
                                      color: AppTheme.textMuted, fontSize: 10))
                              : const SizedBox();
                        }),
                  ),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  _lineBar([120, 118, 122, 119, 121, 123, 120], AppTheme.rose,
                      AppTheme.violet),
                  _lineBar([80, 78, 82, 79, 81, 82, 80], AppTheme.violet,
                      AppTheme.teal),
                ],
                minY: 70,
                maxY: 135,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _legendDot(AppTheme.rose, 'Systolic (avg 120)'),
              const SizedBox(width: 16),
              _legendDot(AppTheme.violet, 'Diastolic (avg 80)'),
            ],
          ),
        ],
      ),
    );
  }

  LineChartBarData _lineBar(List<double> vals, Color c1, Color c2) {
    return LineChartBarData(
      spots: vals
          .asMap()
          .entries
          .map((e) => FlSpot(e.key.toDouble(), e.value))
          .toList(),
      isCurved: true,
      gradient: LinearGradient(colors: [c1, c2]),
      barWidth: 2.5,
      dotData: FlDotData(
          getDotPainter: (s, _, __, ___) => FlDotCirclePainter(
              radius: 3,
              color: c1,
              strokeWidth: 1.5,
              strokeColor: AppTheme.bgDeep)),
      belowBarData: BarAreaData(
          show: true,
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [c1.withOpacity(0.15), Colors.transparent])),
    );
  }

  Widget _legendDot(Color c, String label) => Row(children: [
        Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: c, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label,
            style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
      ]);

  Widget _buildWeightChart() {
    return GlassCard(
      borderColor: AppTheme.violet.withOpacity(0.2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Weight Trend',
              style: TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary)),
          const SizedBox(height: 6),
          const Text('Last 4 weeks • kg',
              style: TextStyle(color: AppTheme.textMuted, fontSize: 11)),
          const SizedBox(height: 16),
          SizedBox(
            height: 110,
            child: BarChart(
              BarChartData(
                gridData: FlGridData(
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (_) =>
                        FlLine(color: AppTheme.border, strokeWidth: 1)),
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
                        getTitlesWidget: (v, _) {
                          const lbl = ['Wk 1', 'Wk 2', 'Wk 3', 'Wk 4'];
                          final i = v.toInt();
                          return i >= 0 && i < lbl.length
                              ? Text(lbl[i],
                                  style: const TextStyle(
                                      color: AppTheme.textMuted, fontSize: 10))
                              : const SizedBox();
                        }),
                  ),
                ),
                borderData: FlBorderData(show: false),
                barGroups: [78.2, 77.8, 77.1, 76.5]
                    .asMap()
                    .entries
                    .map(
                      (e) => BarChartGroupData(x: e.key, barRods: [
                        BarChartRodData(
                          toY: e.value,
                          width: 28,
                          gradient: AppTheme.tealViolet,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ]),
                    )
                    .toList(),
                minY: 74,
                maxY: 80,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlucoseBar() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Blood Glucose',
              style: TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary)),
          const SizedBox(height: 14),
          ...[
            ['Fasting', 94, 70, 100, AppTheme.teal],
            ['Post-meal', 138, 0, 180, AppTheme.warning],
            ['HbA1c', 5.6, 4, 7, AppTheme.violet],
          ].map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(item[0] as String,
                            style: const TextStyle(
                                color: AppTheme.textMuted, fontSize: 12)),
                        Text('${item[1]}',
                            style: TextStyle(
                                color: item[4] as Color,
                                fontWeight: FontWeight.w700,
                                fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: ((item[1] as num) - (item[2] as num)) /
                            ((item[3] as num) - (item[2] as num)),
                        backgroundColor: AppTheme.border,
                        valueColor: AlwaysStoppedAnimation(item[4] as Color),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildLabResultsTab() {
    final labs = [
      {
        'name': 'CBC - Complete Blood Count',
        'date': 'Jul 15, 2026',
        'status': 'Normal',
        'color': AppTheme.teal
      },
      {
        'name': 'Lipid Panel',
        'date': 'Jul 10, 2026',
        'status': 'Review',
        'color': AppTheme.warning
      },
      {
        'name': 'Thyroid Function (TSH)',
        'date': 'Jun 28, 2026',
        'status': 'Normal',
        'color': AppTheme.teal
      },
      {
        'name': 'Kidney Function (BMP)',
        'date': 'Jun 20, 2026',
        'status': 'Normal',
        'color': AppTheme.teal
      },
      {
        'name': 'Vitamin D, 25-OH',
        'date': 'Jun 15, 2026',
        'status': 'Low',
        'color': AppTheme.error
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: labs.length,
      itemBuilder: (_, i) => FadeInUp(
        delay: Duration(milliseconds: i * 80),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: GlassCard(
            borderColor: (labs[i]['color'] as Color).withOpacity(0.2),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: (labs[i]['color'] as Color).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(Icons.science_outlined,
                      color: labs[i]['color'] as Color, size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(labs[i]['name'] as String,
                          style: const TextStyle(
                              color: AppTheme.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 13)),
                      const SizedBox(height: 3),
                      Text(labs[i]['date'] as String,
                          style: const TextStyle(
                              color: AppTheme.textMuted, fontSize: 11)),
                    ],
                  ),
                ),
                StatusBadge(
                    label: labs[i]['status'] as String,
                    color: labs[i]['color'] as Color),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTimelineTab() {
    final events = [
      {
        'date': 'Jul 20',
        'title': 'Cardiology Checkup',
        'sub': 'Dr. Sarah Chen',
        'icon': Icons.favorite,
        'color': AppTheme.rose
      },
      {
        'date': 'Jul 15',
        'title': 'Blood Tests',
        'sub': 'MediCore Lab',
        'icon': Icons.science,
        'color': AppTheme.violet
      },
      {
        'date': 'Jul 10',
        'title': 'Vitamin D Prescription',
        'sub': 'Dr. James Park',
        'icon': Icons.medication,
        'color': AppTheme.teal
      },
      {
        'date': 'Jun 28',
        'title': 'Annual Physical',
        'sub': 'Dr. Marcus Reid',
        'icon': Icons.health_and_safety,
        'color': AppTheme.warning
      },
      {
        'date': 'Jun 15',
        'title': 'X-Ray (Chest)',
        'sub': 'Radiology Dept.',
        'icon': Icons.broken_image_outlined,
        'color': AppTheme.success
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      itemCount: events.length,
      itemBuilder: (_, i) {
        final e = events[i];
        final color = e['color'] as Color;
        return FadeInUp(
          delay: Duration(milliseconds: i * 80),
          child: IntrinsicHeight(
            child: Row(
              children: [
                SizedBox(
                  width: 52,
                  child: Column(
                    children: [
                      Text(e['date'] as String,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: AppTheme.textMuted,
                              fontSize: 10,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Container(
                          width: 2,
                          color: color.withOpacity(0.3),
                          child: i == events.length - 1
                              ? null
                              : const SizedBox(height: double.infinity)),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: GlassCard(
                      borderColor: color.withOpacity(0.2),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      child: Row(
                        children: [
                          Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                  color: color.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Icon(e['icon'] as IconData,
                                  color: color, size: 18)),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(e['title'] as String,
                                  style: const TextStyle(
                                      color: AppTheme.textPrimary,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13)),
                              Text(e['sub'] as String,
                                  style: const TextStyle(
                                      color: AppTheme.textMuted, fontSize: 11)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
