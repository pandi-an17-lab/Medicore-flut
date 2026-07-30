import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/common_widgets.dart';

class BookingScreen extends StatefulWidget {
  final Map<String, dynamic> doctor;

  const BookingScreen({super.key, required this.doctor});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime _selectedDate = DateTime.now();
  String _selectedTime = '';
  bool _isLoading = false;

  final List<String> _morningSlots = [
    '09:00 AM',
    '09:30 AM',
    '10:00 AM',
    '10:30 AM',
    '11:00 AM',
    '11:30 AM'
  ];
  final List<String> _afternoonSlots = [
    '12:00 PM',
    '12:30 PM',
    '01:00 PM',
    '02:00 PM',
    '02:30 PM',
    '03:00 PM',
    '04:00 PM'
  ];
  final List<String> _eveningSlots = [
    '05:00 PM',
    '05:30 PM',
    '06:00 PM',
    '07:00 PM'
  ];

  // Mock disabled slots
  final List<String> _bookedSlots = ['10:00 AM', '02:30 PM', '05:00 PM'];

  List<DateTime> _getDates() {
    return List.generate(
        14, (index) => DateTime.now().add(Duration(days: index)));
  }

  Future<void> _pickDateFromCalendar() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year, now.month, now.day);
    final lastDate = firstDate.add(const Duration(days: 13));

    final picked = await showDatePicker(
      context: context,
      initialDate:
          _selectedDate.isBefore(firstDate) || _selectedDate.isAfter(lastDate)
              ? firstDate
              : _selectedDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppTheme.teal,
              onPrimary: AppTheme.bgDeep,
              surface: AppTheme.bgCard,
              onSurface: AppTheme.textPrimary,
            ),
            dialogBackgroundColor: AppTheme.bgCard,
          ),
          child: child!,
        );
      },
    );

    if (picked != null && mounted) {
      setState(() {
        _selectedDate = DateTime(picked.year, picked.month, picked.day);
        _selectedTime = '';
      });
    }
  }

  void _confirmBooking() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _isLoading = false);

      // Show success dialog
      showDialog(
        context: context,
        barrierColor: Colors.black54,
        builder: (ctx) => _SuccessDialog(
          doctorName: widget.doctor['name'],
          date: _selectedDate,
          time: _selectedTime,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.doctor['color'] as Color;

    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      appBar: AppBar(
        title: const Text('Book Appointment',
            style:
                TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.w700)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FadeInDown(child: _buildDoctorProfile(color)),
                    const SizedBox(height: 32),
                    FadeInUp(
                        delay: const Duration(milliseconds: 100),
                        child: _buildDateSelector()),
                    const SizedBox(height: 32),
                    FadeInUp(
                        delay: const Duration(milliseconds: 200),
                        child: _buildTimeSlots('Morning', _morningSlots,
                            Icons.wb_sunny_outlined, AppTheme.warning)),
                    const SizedBox(height: 24),
                    FadeInUp(
                        delay: const Duration(milliseconds: 300),
                        child: _buildTimeSlots('Afternoon', _afternoonSlots,
                            Icons.cloud_outlined, AppTheme.teal)),
                    const SizedBox(height: 24),
                    FadeInUp(
                        delay: const Duration(milliseconds: 400),
                        child: _buildTimeSlots('Evening', _eveningSlots,
                            Icons.nights_stay_outlined, AppTheme.violet)),
                  ],
                ),
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildDoctorProfile(Color color) {
    final imagePath = widget.doctor['image'] as String?;

    return GlassCard(
      borderColor: color.withOpacity(0.2),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [color.withOpacity(0.4), color.withOpacity(0.1)]),
              borderRadius: BorderRadius.circular(20),
            ),
            child: imagePath != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          Icon(Icons.person, color: color, size: 40),
                    ),
                  )
                : Icon(Icons.person, color: color, size: 40),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.doctor['name'],
                    style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                        fontFamily: 'Outfit')),
                const SizedBox(height: 4),
                Text(widget.doctor['specialty'],
                    style: TextStyle(
                        color: color,
                        fontSize: 14,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFFBBC05), size: 14),
                    const SizedBox(width: 4),
                    Text(
                        '${widget.doctor['rating']} (${widget.doctor['reviews']} reviews)',
                        style: const TextStyle(
                            color: AppTheme.textMuted, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateSelector() {
    final dates = _getDates();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text('Select Date',
                style: TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary)),
            const Spacer(),
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: _pickDateFromCalendar,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.border),
                  ),
                  child: const Icon(Icons.calendar_month,
                      color: AppTheme.teal, size: 20),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 80,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: dates.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) {
              final date = dates[i];
              final isSelected = date.day == _selectedDate.day &&
                  date.month == _selectedDate.month;

              return MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => setState(() {
                    _selectedDate = date;
                    _selectedTime = '';
                  }),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: 64,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      gradient: isSelected ? AppTheme.primaryGradient : null,
                      color: isSelected ? null : AppTheme.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: isSelected
                              ? Colors.transparent
                              : AppTheme.border),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(DateFormat('MMM').format(date).toUpperCase(),
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? AppTheme.bgDeep.withOpacity(0.8)
                                    : AppTheme.textMuted)),
                        const SizedBox(height: 4),
                        Text('${date.day}',
                            style: TextStyle(
                                fontFamily: 'Outfit',
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: isSelected
                                    ? AppTheme.bgDeep
                                    : AppTheme.textPrimary)),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTimeSlots(
      String title, List<String> slots, IconData icon, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 8),
            Text(title,
                style: const TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary)),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: slots.map((time) {
            final isSelected = _selectedTime == time;
            final isBooked = _bookedSlots.contains(time) &&
                _selectedDate.day ==
                    DateTime.now().day; // Only mock disabled for "today"

            return MouseRegion(
              cursor: isBooked ? MouseCursor.defer : SystemMouseCursors.click,
              child: GestureDetector(
                onTap: isBooked
                    ? null
                    : () => setState(() => _selectedTime = time),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.teal.withOpacity(0.15)
                        : (isBooked
                            ? AppTheme.surface.withOpacity(0.5)
                            : AppTheme.surface),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.teal
                          : (isBooked ? Colors.transparent : AppTheme.border),
                    ),
                  ),
                  child: Text(
                    time,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected
                          ? AppTheme.teal
                          : (isBooked
                              ? AppTheme.textMuted.withOpacity(0.4)
                              : AppTheme.textPrimary),
                      decoration: isBooked ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        border: const Border(top: BorderSide(color: AppTheme.border)),
        boxShadow: const [
          BoxShadow(
              color: Color(0x33000000), blurRadius: 20, offset: Offset(0, -5))
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Total Fee',
                  style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
              const SizedBox(height: 2),
              Text('\₹${widget.doctor['fee']}',
                  style: const TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary)),
            ],
          ),
          const SizedBox(width: 24),
          Expanded(
            child: GradientButton(
              text: 'Confirm Booking',
              isLoading: _isLoading,
              onPressed: _selectedTime.isEmpty ? null : _confirmBooking,
            ),
          ),
        ],
      ),
    );
  }
}

class _SuccessDialog extends StatelessWidget {
  final String doctorName;
  final DateTime date;
  final String time;

  const _SuccessDialog(
      {required this.doctorName, required this.date, required this.time});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.black,
      elevation: 0,
      child: GlassCard(
        padding: const EdgeInsets.all(32),
        borderRadius: 24,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppTheme.teal.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_rounded,
                  color: AppTheme.teal, size: 40),
            ),
            const SizedBox(height: 24),
            const Text('Booking Confirmed!',
                style: TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary)),
            const SizedBox(height: 8),
            Text('Your appointment with $doctorName is scheduled for:',
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: AppTheme.textMuted, fontSize: 14, height: 1.5)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                  color: AppTheme.surface2,
                  borderRadius: BorderRadius.circular(12)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.calendar_today,
                      color: AppTheme.teal, size: 16),
                  const SizedBox(width: 8),
                  Text('${DateFormat('MMM d, yyyy').format(date)} at $time',
                      style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w600,
                          fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.teal,
                  foregroundColor: AppTheme.bgDeep,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  Navigator.pop(context); // Close booking screen
                },
                child: const Text('Done',
                    style: TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 16,
                        fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
