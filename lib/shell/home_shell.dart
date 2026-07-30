import 'package:flutter/material.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/doctors/doctors_screen.dart';
import '../features/records/health_records_screen.dart';
import '../features/ai_chat/ai_chat_screen.dart';
import '../features/profile/profile_screen.dart';
import '../core/theme/app_theme.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell>
    with SingleTickerProviderStateMixin {
  int _index = 0;
  late AnimationController _fabCtrl;

  final _screens = [
    const DashboardScreen(),
    const DoctorsScreen(),
    const HealthRecordsScreen(),
    const AIChatScreen(),
    const ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _fabCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    _fabCtrl.forward();
  }

  @override
  void dispose() {
    _fabCtrl.dispose();
    super.dispose();
  }

  void _onNavTap(int i) {
    setState(() => _index = i);
    _fabCtrl.reset();
    _fabCtrl.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      extendBody: true,
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildBottomBar() {
    final items = [
      {
        'icon': Icons.home_outlined,
        'iconSel': Icons.home_rounded,
        'label': 'Home'
      },
      {
        'icon': Icons.people_outline,
        'iconSel': Icons.people_rounded,
        'label': 'Doctors'
      },
      {
        'icon': Icons.insert_chart_outlined,
        'iconSel': Icons.insert_chart_rounded,
        'label': 'Records'
      },
      {
        'icon': Icons.chat_bubble_outline,
        'iconSel': Icons.chat_bubble_rounded,
        'label': 'AI Chat'
      },
      {
        'icon': Icons.person_outline,
        'iconSel': Icons.person_rounded,
        'label': 'Profile'
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.bgCard.withOpacity(0.95),
        border: Border(top: BorderSide(color: AppTheme.border)),
        boxShadow: const [
          BoxShadow(
              color: Color(0x66000000), blurRadius: 30, offset: Offset(0, -8))
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: items.asMap().entries.map((entry) {
              final i = entry.key;
              final item = entry.value;
              final selected = _index == i;

              return MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => _onNavTap(i),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: selected ? AppTheme.primaryGradient : null,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: selected
                          ? const [
                              BoxShadow(
                                  color: Color(0x4D0FFCBE), blurRadius: 16)
                            ]
                          : null,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          selected
                              ? item['iconSel'] as IconData
                              : item['icon'] as IconData,
                          size: 22,
                          color:
                              selected ? AppTheme.bgDeep : AppTheme.textMuted,
                        ),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeInOut,
                          child: selected
                              ? Padding(
                                  padding: const EdgeInsets.only(left: 6),
                                  child: Text(
                                    item['label'] as String,
                                    style: const TextStyle(
                                      fontFamily: 'Outfit',
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.bgDeep,
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
