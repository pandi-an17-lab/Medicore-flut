import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/common_widgets.dart';
import '../booking/booking_screen.dart';

class DoctorsScreen extends StatefulWidget {
  final bool showBackButton;

  const DoctorsScreen({super.key, this.showBackButton = false});
  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  final _search = TextEditingController();
  String _selectedSpec = 'All';

  final _specialties = [
    'All',
    'Cardiology',
    'Neurology',
    'Pediatrics',
    'Dermatology',
    'Orthopedics'
  ];

  final _doctors = [
    {
      'name': 'Dr. Karthik Raj',
      'image': 'assets/images/drkarthick.png',
      'specialty': 'Cardiology',
      'rating': 4.9,
      'reviews': 312,
      'fee': 3500,
      'available': true,
      'exp': '12 yrs',
      'color': AppTheme.teal,
    },
    {
      'name': 'Dr. Suresh Babu',
      'image': 'assets/images/drsuresh.png',
      'specialty': 'Neurology',
      'rating': 4.8,
      'reviews': 218,
      'fee': 1500,
      'available': true,
      'exp': '8 yrs',
      'color': AppTheme.violet,
    },
    {
      'name': 'Dr. Priya Raman',
      'image': 'assets/images/drpriya.png',
      'specialty': 'Dermatology',
      'rating': 4.7,
      'reviews': 175,
      'fee': 1200,
      'available': false,
      'exp': '6 yrs',
      'color': AppTheme.rose,
    },
    {
      'name': 'Dr. Anand Krishnan',
      'image': 'assets/images/dranand.png',
      'specialty': 'Pediatrics',
      'rating': 4.9,
      'reviews': 405,
      'fee': 3200,
      'available': true,
      'exp': '15 yrs',
      'color': AppTheme.warning,
    },
    {
      'name': 'Dr. Divya Shankar',
      'image': 'assets/images/drdivya.png',
      'specialty': 'Orthopedics',
      'rating': 4.6,
      'reviews': 143,
      'fee': 1600,
      'available': true,
      'exp': '10 yrs',
      'color': AppTheme.success,
    },
  ];

  List<Map<String, dynamic>> get _filtered {
    return _doctors
        .where((d) {
          final matchSpec =
              _selectedSpec == 'All' || d['specialty'] == _selectedSpec;
          final matchSearch = _search.text.isEmpty ||
              (d['name'] as String)
                  .toLowerCase()
                  .contains(_search.text.toLowerCase());
          return matchSpec && matchSearch;
        })
        .cast<Map<String, dynamic>>()
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearch(),
            _buildSpecialtyFilter(),
            Expanded(child: _buildDoctorList()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Find Doctors',
                    style: TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary)),
                Text('${_filtered.length} specialists available',
                    style: const TextStyle(
                        color: AppTheme.textMuted, fontSize: 13)),
              ],
            ),
          ),
          const Spacer(),
          FadeInRight(
            child: GlassCard(
              padding: const EdgeInsets.all(10),
              child: const Icon(Icons.tune, color: AppTheme.teal, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: FadeInUp(
        child: TextField(
          controller: _search,
          onChanged: (_) => setState(() {}),
          style: const TextStyle(color: AppTheme.textPrimary),
          decoration: InputDecoration(
            hintText: 'Search doctors, specialties...',
            prefixIcon: const Icon(Icons.search, color: AppTheme.textMuted),
            suffixIcon: _search.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close,
                        color: AppTheme.textMuted, size: 18),
                    onPressed: () {
                      _search.clear();
                      setState(() {});
                    },
                  )
                : null,
          ),
        ),
      ),
    );
  }

  Widget _buildSpecialtyFilter() {
    return SizedBox(
      height: 56,
      child: FadeInUp(
        delay: const Duration(milliseconds: 100),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          itemCount: _specialties.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) {
            final spec = _specialties[i];
            final active = spec == _selectedSpec;
            return MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => setState(() => _selectedSpec = spec),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  alignment: Alignment.center,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    gradient: active ? AppTheme.primaryGradient : null,
                    color: active ? null : AppTheme.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: active ? Colors.transparent : AppTheme.border,
                    ),
                  ),
                  child: Text(
                    spec,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: active ? AppTheme.bgDeep : AppTheme.textMuted,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDoctorList() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      itemCount: _filtered.length,
      itemBuilder: (_, i) => FadeInUp(
        delay: Duration(milliseconds: i * 80),
        child: _DoctorCard(doctor: _filtered[i]),
      ),
    );
  }
}

class _DoctorCard extends StatelessWidget {
  final Map<String, dynamic> doctor;
  const _DoctorCard({required this.doctor});

  @override
  Widget build(BuildContext context) {
    final color = doctor['color'] as Color;
    final available = doctor['available'] as bool;
    final imagePath = doctor['image'] as String?;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: GlassCard(
        borderColor: color.withOpacity(0.2),
        onTap: available
            ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => BookingScreen(doctor: doctor)),
                );
              }
            : null,
        child: Row(
          children: [
            // Avatar
            Stack(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color.withOpacity(0.4), color.withOpacity(0.1)],
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: imagePath != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: Image.asset(
                            imagePath,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                Icon(Icons.person, color: color, size: 34),
                          ),
                        )
                      : Icon(Icons.person, color: color, size: 34),
                ),
                if (available)
                  Positioned(
                    right: 2,
                    bottom: 2,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: AppTheme.teal,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.bgCard, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(doctor['name'] as String,
                      style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 15)),
                  const SizedBox(height: 3),
                  Text(doctor['specialty'] as String,
                      style: TextStyle(
                          color: color,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star,
                          color: Color(0xFFFBBC05), size: 14),
                      const SizedBox(width: 3),
                      Text('${doctor['rating']}',
                          style: const TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(width: 4),
                      Text('(${doctor['reviews']})',
                          style: const TextStyle(
                              color: AppTheme.textMuted, fontSize: 11)),
                      const SizedBox(width: 10),
                      const Icon(Icons.work_outline,
                          color: AppTheme.textMuted, size: 12),
                      const SizedBox(width: 3),
                      Text(doctor['exp'] as String,
                          style: const TextStyle(
                              color: AppTheme.textMuted, fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('₹${doctor['fee']}',
                    style: const TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary)),
                const Text('per visit',
                    style: TextStyle(color: AppTheme.textMuted, fontSize: 10)),
                const SizedBox(height: 8),
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      gradient: available ? AppTheme.primaryGradient : null,
                      color: available ? null : AppTheme.surface2,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      available ? 'Book' : 'Busy',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: available ? AppTheme.bgDeep : AppTheme.textMuted,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
