// lib/screens/free_rooms_screen.dart

import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../constants/app_data.dart';
import '../widgets/app_header.dart';

class FreeRoomsScreen extends StatefulWidget {
  const FreeRoomsScreen({super.key});

  @override
  State<FreeRoomsScreen> createState() => _FreeRoomsScreenState();
}

class _FreeRoomsScreenState extends State<FreeRoomsScreen> {
  List<Map<String, dynamic>> get _availableRooms =>
      kRooms.where((r) => r['status'] == 'available').toList();

  void _openBookingDialog(Map<String, dynamic> room) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _BookingSheet(room: room),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,
      appBar: const AppHeader(
        title: 'Free Rooms Cards',
        subtitle: 'Browse and book available rooms',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with count
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: const [
                    Icon(Icons.grid_view, color: AppColors.purpleLight, size: 18),
                    SizedBox(width: 6),
                    Text('Free Rooms Cards', style: AppTextStyles.sectionTitle),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(AppRadius.chip),
                  ),
                  child: Text(
                    '${_availableRooms.length} available',
                    style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Horizontal scrolling room cards
            SizedBox(
              height: 200,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _availableRooms.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final room = _availableRooms[index];
                  return _buildRoomCard(room);
                },
              ),
            ),

            const SizedBox(height: 20),

            // All rooms list
            const Text('All Rooms', style: AppTextStyles.sectionTitle),
            const SizedBox(height: 10),
            ...kRooms.map((room) => _buildRoomListItem(room)),
          ],
        ),
      ),
    );
  }

  Widget _buildRoomCard(Map<String, dynamic> room) {
    final isBest = room['isBestMatch'] as bool;

    return GestureDetector(
      onTap: () => _openBookingDialog(room),
      child: Container(
        width: 200,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppRadius.card),
          boxShadow: AppShadow.card,
          border: Border.all(
            color: isBest ? const Color(0xFFBBF7D0) : AppColors.border,
            width: isBest ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  room['name'],
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: isBest ? const Color(0xFFDCFCE7) : const Color(0xFFDCFCE7),
                    borderRadius: BorderRadius.circular(AppRadius.chip),
                  ),
                  child: Text(
                    isBest ? 'Best Match' : 'Available',
                    style: const TextStyle(fontSize: 9, color: Color(0xFF15803D), fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${room['floor']} (${room['department'].toString().split('(').last.replaceAll(')', '')})',
              style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.people_outline, size: 13, color: AppColors.textSecondary),
                const SizedBox(width: 4),
                Text('Cap: ${room['capacity']}', style: AppTextStyles.bodySmall),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.meeting_room_outlined, size: 13, color: AppColors.textSecondary),
                const SizedBox(width: 4),
                Text(room['type'], style: AppTextStyles.bodySmall),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _openBookingDialog(room),
                icon: Icon(isBest ? Icons.star : Icons.book_online, size: 14),
                label: Text(isBest ? 'Best Match' : 'Book Room', style: const TextStyle(fontSize: 12)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isBest ? const Color(0xFF16A34A) : AppColors.purple,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoomListItem(Map<String, dynamic> room) {
    final isAvailable = room['status'] == 'available';

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.card),
        boxShadow: AppShadow.card,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: isAvailable ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.meeting_room,
              color: isAvailable ? const Color(0xFF16A34A) : const Color(0xFFDC2626),
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(room['name'], style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                Text(
                  '${room['floor']} • ${room['type']} • Cap: ${room['capacity']}',
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: isAvailable ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2),
              borderRadius: BorderRadius.circular(AppRadius.chip),
            ),
            child: Text(
              isAvailable ? 'Available' : 'Occupied',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isAvailable ? const Color(0xFF15803D) : const Color(0xFFDC2626),
              ),
            ),
          ),
          if (isAvailable) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () => _openBookingDialog(room),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.add, size: 16, color: AppColors.purple),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ───────────────── Booking Bottom Sheet ─────────────────
class _BookingSheet extends StatefulWidget {
  final Map<String, dynamic> room;

  const _BookingSheet({required this.room});

  @override
  State<_BookingSheet> createState() => _BookingSheetState();
}

class _BookingSheetState extends State<_BookingSheet> {
  String _selectedCourse = kCourses.first;
  String _selectedSection = kSections[1];
  String _selectedPurpose = kPurposes.first;
  String _selectedTimeSlot = kTimeSlots.first['label']!;
  final _teacherCtrl = TextEditingController(text: 'Mam Aneeza');

  @override
  void dispose() {
    _teacherCtrl.dispose();
    super.dispose();
  }

  void _confirmBooking() {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '${widget.room['name']} booked for $_selectedPurpose!',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF16A34A),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (ctx, scrollController) => Container(
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            // Handle
            Container(
              margin: const EdgeInsets.only(top: 10),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.calendar_month, color: AppColors.purpleLight, size: 18),
                      SizedBox(width: 6),
                      Text('Booking Dialog', style: AppTextStyles.sectionTitle),
                    ],
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, size: 20),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // Form
            Expanded(
              child: SingleChildScrollView(
                controller: scrollController,
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Room info
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3E8FF),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.meeting_room, color: AppColors.purple, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.room['name'],
                                  style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.purple),
                                ),
                                Text(
                                  '${widget.room['floor']} • ${widget.room['type']}',
                                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Form fields in 2 columns
                    Row(
                      children: [
                        Expanded(child: _buildDropdown('Course / Subject', _selectedCourse, kCourses, (v) => setState(() => _selectedCourse = v!))),
                        const SizedBox(width: 12),
                        Expanded(child: _buildDropdown('Section / Class', _selectedSection, kSections, (v) => setState(() => _selectedSection = v!))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: _buildDropdown('Purpose', _selectedPurpose, kPurposes, (v) => setState(() => _selectedPurpose = v!))),
                        const SizedBox(width: 12),
                        Expanded(child: _buildDropdown('Time Slot', _selectedTimeSlot, kTimeSlots.map((t) => t['label']!).toList(), (v) => setState(() => _selectedTimeSlot = v!))),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Teacher field
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Teacher', style: AppTextStyles.labelSmall),
                        const SizedBox(height: 5),
                        TextField(
                          controller: _teacherCtrl,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.person_outline, size: 18),
                            hintText: 'Teacher name',
                            filled: true,
                            fillColor: AppColors.bgLight,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppRadius.input),
                              borderSide: const BorderSide(color: AppColors.border),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppRadius.input),
                              borderSide: const BorderSide(color: AppColors.border),
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Action buttons
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              side: const BorderSide(color: AppColors.border),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: ElevatedButton.icon(
                            onPressed: _confirmBooking,
                            icon: const Icon(Icons.check, size: 18),
                            label: const Text('Confirm Booking'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.purple,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, String value, List<String> items, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.labelSmall),
        const SizedBox(height: 5),
        DropdownButtonFormField<String>(
          value: value,
          isDense: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.bgLight,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.input),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.input),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          ),
          style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
          items: items.map((item) => DropdownMenuItem(value: item, child: Text(item, overflow: TextOverflow.ellipsis))).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}