// lib/screens/search_screen.dart
import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../constants/app_data.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _selectedDay = 'Monday';
  String _selectedTimeSlot = '8:40 AM – 10:10 AM';
  String _selectedDepartment = 'All Departments';
  String _selectedFloor = 'All Floors';
  String _selectedCapacity = 'Any Capacity';
  bool _searched = false;
  List<Map<String, dynamic>> _results = [];

  void _doSearch() {
    // Filter rooms based on selections
    List<Map<String, dynamic>> filtered = kRooms.where((room) {
      if (room['status'] != 'available') return false;
      if (_selectedDepartment != 'All Departments' && room['department'] != _selectedDepartment) return false;
      if (_selectedFloor != 'All Floors' && room['floor'] != _selectedFloor) return false;
      if (_selectedCapacity != 'Any Capacity' && room['capacity'] != _selectedCapacity) return false;
      return true;
    }).toList();

    setState(() {
      _searched = true;
      _results = filtered;
    });
  }

  void _bookRoom(Map<String, dynamic> room) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _BookingSheet(room: room, timeSlot: _selectedTimeSlot, day: _selectedDay),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Filter card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.card),
                boxShadow: AppShadow.card,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: const [
                    Icon(Icons.tune, color: AppColors.purpleLight, size: 18),
                    SizedBox(width: 6),
                    Text('Search Filters', style: AppTextStyles.sectionTitle),
                  ]),
                  const SizedBox(height: 16),
                  _buildDropdown('Day', Icons.calendar_today_outlined, _selectedDay, kDays, (v) => setState(() => _selectedDay = v!)),
                  const SizedBox(height: 12),
                  _buildDropdown('Time Slot', Icons.access_time_outlined, _selectedTimeSlot,
                      kTimeSlots.map((t) => t['label']!).toList(), (v) => setState(() => _selectedTimeSlot = v!)),
                  const SizedBox(height: 12),
                  _buildDropdown('Department', Icons.school_outlined, _selectedDepartment, kDepartments, (v) => setState(() => _selectedDepartment = v!)),
                  const SizedBox(height: 12),
                  _buildDropdown('Floor', Icons.layers_outlined, _selectedFloor, kFloors, (v) => setState(() => _selectedFloor = v!)),
                  const SizedBox(height: 12),
                  _buildDropdown('Capacity', Icons.people_outlined, _selectedCapacity, kCapacities, (v) => setState(() => _selectedCapacity = v!)),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _doSearch,
                          icon: const Icon(Icons.search, size: 18),
                          label: const Text('Search Rooms'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.purple,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.button)),
                          ),
                        ),
                      ),
                      if (_searched) ...[
                        const SizedBox(width: 10),
                        OutlinedButton(
                          onPressed: () => setState(() { _searched = false; _results = []; }),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                            side: const BorderSide(color: AppColors.border),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.button)),
                          ),
                          child: const Text('Clear', style: TextStyle(color: AppColors.textSecondary)),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),

            // Search Results
            if (_searched) ...[
              const SizedBox(height: 20),
              Row(
                children: [
                  const Icon(Icons.search_outlined, color: AppColors.purpleLight, size: 18),
                  const SizedBox(width: 6),
                  Text('Search Results', style: AppTextStyles.sectionTitle),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _results.isEmpty ? const Color(0xFFFEE2E2) : const Color(0xFFDCFCE7),
                      borderRadius: BorderRadius.circular(AppRadius.chip),
                    ),
                    child: Text(
                      '${_results.length} found',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _results.isEmpty ? const Color(0xFFDC2626) : const Color(0xFF15803D),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              if (_results.isEmpty)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    boxShadow: AppShadow.card,
                  ),
                  child: Column(
                    children: const [
                      Icon(Icons.search_off, size: 40, color: AppColors.textSecondary),
                      SizedBox(height: 10),
                      Text('No rooms found', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                      SizedBox(height: 4),
                      Text('Try changing your filters', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                    ],
                  ),
                )
              else
                ..._results.asMap().entries.map((entry) {
                  final room = entry.value;
                  final isBest = entry.key == 0;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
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
                          children: [
                            Text(room['name'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            const SizedBox(width: 8),
                            if (isBest) Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(10)),
                              child: const Text('Best Match', style: TextStyle(fontSize: 10, color: Color(0xFF15803D), fontWeight: FontWeight.w600)),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(10)),
                              child: const Text('Available', style: TextStyle(fontSize: 10, color: Color(0xFF15803D), fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 12,
                          children: [
                            _infoChip(Icons.layers_outlined, room['floor']),
                            _infoChip(Icons.people_outline, room['capacity']),
                            _infoChip(Icons.meeting_room_outlined, room['type']),
                          ],
                        ),
                        const SizedBox(height: 10),
                        _infoChip(Icons.access_time_outlined, '$_selectedDay • $_selectedTimeSlot'),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () => _bookRoom(room),
                            icon: Icon(isBest ? Icons.star : Icons.book_online, size: 16),
                            label: Text(isBest ? 'Book Best Match' : 'Book This Room'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isBest ? const Color(0xFF16A34A) : AppColors.purple,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
            ],
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Text(label, style: AppTextStyles.bodySmall),
      ],
    );
  }

  Widget _buildDropdown(String label, IconData icon, String value, List<String> items, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.labelSmall),
        const SizedBox(height: 5),
        Container(
          decoration: BoxDecoration(
            color: AppColors.bgLight,
            borderRadius: BorderRadius.circular(AppRadius.input),
            border: Border.all(color: AppColors.border),
          ),
          child: DropdownButtonFormField<String>(
            value: value,
            decoration: InputDecoration(
              prefixIcon: Icon(icon, size: 18, color: AppColors.textSecondary),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              isDense: true,
            ),
            isExpanded: true,
            style: const TextStyle(fontSize: 13, color: AppColors.textPrimary),
            items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

// ─── Booking Sheet ───
class _BookingSheet extends StatefulWidget {
  final Map<String, dynamic> room;
  final String timeSlot;
  final String day;
  const _BookingSheet({required this.room, required this.timeSlot, required this.day});
  @override
  State<_BookingSheet> createState() => _BookingSheetState();
}

class _BookingSheetState extends State<_BookingSheet> {
  String _selectedCourse = kCourses.first;
  String _selectedSection = kSections[1];
  String _selectedPurpose = kPurposes.first;
  final _teacherCtrl = TextEditingController(text: 'Mam Aneeza');

  @override
  void dispose() { _teacherCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85, minChildSize: 0.5, maxChildSize: 0.95,
      builder: (ctx, scrollCtrl) => Container(
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 10),
              width: 40, height: 4,
              decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: const [
                    Icon(Icons.calendar_month, color: AppColors.purpleLight, size: 18),
                    SizedBox(width: 6),
                    Text('Book a Room', style: AppTextStyles.sectionTitle),
                  ]),
                  IconButton(onPressed: () => Navigator.pop(ctx), icon: const Icon(Icons.close, size: 20)),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: SingleChildScrollView(
                controller: scrollCtrl,
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: const Color(0xFFF3E8FF), borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        children: [
                          const Icon(Icons.meeting_room, color: AppColors.purple, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(widget.room['name'], style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.purple)),
                                Text('${widget.day} • ${widget.timeSlot}', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(child: _buildDrop('Course', _selectedCourse, kCourses, (v) => setState(() => _selectedCourse = v!))),
                        const SizedBox(width: 12),
                        Expanded(child: _buildDrop('Section', _selectedSection, kSections, (v) => setState(() => _selectedSection = v!))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: _buildDrop('Purpose', _selectedPurpose, kPurposes, (v) => setState(() => _selectedPurpose = v!))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Teacher', style: AppTextStyles.labelSmall),
                        const SizedBox(height: 5),
                        TextField(
                          controller: _teacherCtrl,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.person_outline, size: 18),
                            filled: true, fillColor: AppColors.bgLight,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.input), borderSide: const BorderSide(color: AppColors.border)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.input), borderSide: const BorderSide(color: AppColors.border)),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(ctx),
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
                            onPressed: () {
                              Navigator.pop(ctx);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Row(children: [
                                    const Icon(Icons.check_circle, color: Colors.white, size: 18),
                                    const SizedBox(width: 8),
                                    Expanded(child: Text('${widget.room['name']} booked for $_selectedPurpose!')),
                                  ]),
                                  backgroundColor: const Color(0xFF16A34A),
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  duration: const Duration(seconds: 3),
                                ),
                              );
                            },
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

  Widget _buildDrop(String label, String value, List<String> items, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.labelSmall),
        const SizedBox(height: 5),
        DropdownButtonFormField<String>(
          value: value,
          isDense: true,
          decoration: InputDecoration(
            filled: true, fillColor: AppColors.bgLight,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.input), borderSide: const BorderSide(color: AppColors.border)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.input), borderSide: const BorderSide(color: AppColors.border)),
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