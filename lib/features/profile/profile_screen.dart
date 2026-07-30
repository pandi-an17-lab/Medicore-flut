import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/common_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      body: CustomScrollView(
        slivers: [
          _buildHeader(context),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 24),
                FadeInUp(child: _buildHealthMetrics()),
                const SizedBox(height: 20),
                FadeInUp(
                    delay: const Duration(milliseconds: 100),
                    child: _buildConnectedDevices()),
                const SizedBox(height: 20),
                FadeInUp(
                    delay: const Duration(milliseconds: 150),
                    child: _buildInsuranceCard()),
                const SizedBox(height: 20),
                FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    child: _buildEmergencyContacts()),
                const SizedBox(height: 20),
                FadeInUp(
                    delay: const Duration(milliseconds: 250),
                    child: _buildSettings(context)),
                const SizedBox(height: 20),
                FadeInUp(
                  delay: const Duration(milliseconds: 300),
                  child: GlassCard(
                    borderColor: AppTheme.error.withOpacity(0.3),
                    onTap: () => Navigator.pushNamedAndRemoveUntil(
                        context, '/login', (route) => false),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.logout, color: AppTheme.error, size: 18),
                        SizedBox(width: 8),
                        Text('Sign Out',
                            style: TextStyle(
                                color: AppTheme.error,
                                fontWeight: FontWeight.w700,
                                fontSize: 15)),
                      ],
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final canGoHome = Navigator.canPop(context);

    return SliverAppBar(
      expandedHeight: 220,
      pinned: true,
      backgroundColor: AppTheme.bgDeep,
      leading: canGoHome
          ? MouseRegion(
              cursor: SystemMouseCursors.click,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new,
                    color: AppTheme.textPrimary, size: 18),
                onPressed: () => Navigator.pop(context),
              ),
            )
          : null,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1A0A3B), Color(0xFF0A1628)],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          gradient: AppTheme.tealViolet,
                          shape: BoxShape.circle,
                          boxShadow: const [
                            BoxShadow(color: Color(0x660FFCBE), blurRadius: 30)
                          ],
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/profile.png',
                            width: 90,
                            height: 90,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 48,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 2,
                        bottom: 2,
                        child: Container(
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            color: AppTheme.teal,
                            shape: BoxShape.circle,
                            border:
                                Border.all(color: AppTheme.bgDeep, width: 2),
                          ),
                          child: const Icon(Icons.camera_alt,
                              color: AppTheme.bgDeep, size: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text('Pandeeswaran P',
                      style: TextStyle(
                          fontFamily: 'Outfit',
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.textPrimary)),
                  const SizedBox(height: 4),
                  const Text('pandeeswaran1704@gmail.com',
                      style:
                          TextStyle(color: AppTheme.textMuted, fontSize: 13)),
                  const SizedBox(height: 8),
                  const StatusBadge(
                      label: 'Premium Member', color: AppTheme.teal),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHealthMetrics() {
    final metrics = [
      {
        'label': 'Age',
        'value': '25 yrs',
        'icon': Icons.cake_outlined,
        'color': AppTheme.violet
      },
      {
        'label': 'Blood Type',
        'value': 'B+',
        'icon': Icons.opacity,
        'color': AppTheme.rose
      },
      {
        'label': 'Weight',
        'value': '76.5 kg',
        'icon': Icons.monitor_weight_outlined,
        'color': AppTheme.teal
      },
      {
        'label': 'Height',
        'value': '178 cm',
        'icon': Icons.height,
        'color': AppTheme.warning
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Health Profile'),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 2.5,
          children: metrics.map((m) {
            final color = m['color'] as Color;
            return GlassCard(
              borderColor: color.withOpacity(0.2),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                        color: color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(10)),
                    child: Icon(m['icon'] as IconData, color: color, size: 16),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(m['value'] as String,
                          style: const TextStyle(
                              fontFamily: 'Outfit',
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimary)),
                      Text(m['label'] as String,
                          style: const TextStyle(
                              color: AppTheme.textMuted, fontSize: 10)),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        GlassCard(
          borderColor: AppTheme.teal.withOpacity(0.2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Health Score',
                      style: TextStyle(
                          fontFamily: 'Outfit',
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary)),
                  StatusBadge(label: 'Excellent', color: AppTheme.teal),
                ],
              ),
              const SizedBox(height: 16),
              LinearPercentIndicator(
                lineHeight: 12,
                percent: 0.92,
                backgroundColor: AppTheme.border,
                linearGradient: const LinearGradient(
                    colors: [AppTheme.teal, AppTheme.violet]),
                barRadius: const Radius.circular(6),
                animation: true,
                animationDuration: 1200,
                trailing: const Text('92/100',
                    style: TextStyle(
                        color: AppTheme.teal,
                        fontWeight: FontWeight.w700,
                        fontSize: 13)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConnectedDevices() {
    final devices = [
      {
        'name': 'Apple Watch Series 9',
        'status': 'Connected',
        'icon': Icons.watch,
        'color': AppTheme.teal
      },
      {
        'name': 'Omron BP Monitor',
        'status': 'Connected',
        'icon': Icons.monitor_heart,
        'color': AppTheme.rose
      },
      {
        'name': 'Glucose Meter Pro',
        'status': 'Pairing...',
        'icon': Icons.bloodtype,
        'color': AppTheme.warning
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
            title: '📡 Connected Devices', actionLabel: 'Add Device'),
        const SizedBox(height: 14),
        ...devices.map((d) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GlassCard(
                borderColor: (d['color'] as Color).withOpacity(0.2),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                          color: (d['color'] as Color).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(13)),
                      child: Icon(d['icon'] as IconData,
                          color: d['color'] as Color, size: 22),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(d['name'] as String,
                              style: const TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14)),
                          StatusBadge(
                              label: d['status'] as String,
                              color: d['color'] as Color),
                        ],
                      ),
                    ),
                    Switch(
                      value: d['status'] == 'Connected',
                      onChanged: (_) {},
                      activeColor: AppTheme.teal,
                      activeTrackColor: AppTheme.tealDim,
                      inactiveThumbColor: AppTheme.textMuted,
                      inactiveTrackColor: AppTheme.surface2,
                    ),
                  ],
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildInsuranceCard() {
    return GlassCard(
      borderColor: AppTheme.violet.withOpacity(0.25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.health_and_safety, color: AppTheme.violet, size: 20),
              SizedBox(width: 8),
              Text('Insurance',
                  style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary)),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1E1040), Color(0xFF0F1B35)],
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.violet.withOpacity(0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('BlueCross BlueShield',
                        style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 14)),
                    Icon(Icons.verified, color: AppTheme.teal, size: 18),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('Member ID',
                    style: TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 10,
                        letterSpacing: 0.5)),
                const Text('BCB-2024-78941203',
                    style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _infoChip('Plan: PPO Gold'),
                    const SizedBox(width: 8),
                    _infoChip('Deductible: \₹47,817.25 '),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoChip(String label) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
            color: AppTheme.surface2, borderRadius: BorderRadius.circular(6)),
        child: Text(label,
            style: const TextStyle(color: AppTheme.textMuted, fontSize: 10)),
      );

  Widget _buildEmergencyContacts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
            title: '🚨 Emergency Contacts', actionLabel: 'Edit'),
        const SizedBox(height: 14),
        ...[
          {
            'name': 'Lavanya Pandi',
            'rel': 'Spouse',
            'phone': '+91 8670004300',
            'color': AppTheme.rose
          },
          {
            'name': 'Periya Pandi',
            'rel': 'Father',
            'phone': '+91 9788875645',
            'color': AppTheme.violet
          },
        ].map((c) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GlassCard(
                borderColor: (c['color'] as Color).withOpacity(0.2),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: (c['color'] as Color).withOpacity(0.15),
                      child: Text(
                        (c['name'] as String)[0],
                        style: TextStyle(
                            color: c['color'] as Color,
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                            fontFamily: 'Outfit'),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(c['name'] as String,
                              style: const TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14)),
                          Text('${c['rel']} • ${c['phone']}',
                              style: const TextStyle(
                                  color: AppTheme.textMuted, fontSize: 12)),
                        ],
                      ),
                    ),
                    GlassCard(
                      padding: const EdgeInsets.all(8),
                      child: const Icon(Icons.call,
                          color: AppTheme.teal, size: 18),
                    ),
                  ],
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildSettings(BuildContext context) {
    final items = [
      {
        'icon': Icons.notifications_outlined,
        'label': 'Notifications',
        'color': AppTheme.teal
      },
      {
        'icon': Icons.privacy_tip_outlined,
        'label': 'Privacy & Security',
        'color': AppTheme.violet
      },
      {
        'icon': Icons.language,
        'label': 'Language & Region',
        'color': AppTheme.warning
      },
      {
        'icon': Icons.help_outline,
        'label': 'Help & Support',
        'color': AppTheme.rose
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Settings',
            style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary)),
        const SizedBox(height: 14),
        GlassCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: items.asMap().entries.map((entry) {
              final i = entry.key;
              final item = entry.value;
              final color = item['color'] as Color;
              return Column(
                children: [
                  ListTile(
                    mouseCursor: SystemMouseCursors.click,
                    leading: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                          color: color.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10)),
                      child: Icon(item['icon'] as IconData,
                          color: color, size: 18),
                    ),
                    title: Text(item['label'] as String,
                        style: const TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w500)),
                    trailing: const Icon(Icons.chevron_right,
                        color: AppTheme.textMuted, size: 18),
                    onTap: () {},
                  ),
                  if (i < items.length - 1)
                    Divider(color: AppTheme.border, height: 1, indent: 60),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
