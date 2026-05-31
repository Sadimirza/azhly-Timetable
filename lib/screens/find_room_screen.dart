// lib/screens/find_room_screen.dart
import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../constants/app_data.dart';
import 'booking_screen.dart';

class FindRoomScreen extends StatefulWidget {
  const FindRoomScreen({super.key});
  @override
  State<FindRoomScreen> createState() => _FindRoomScreenState();
}

class _FindRoomScreenState extends State<FindRoomScreen> {
  String _selectedDay = 'Friday';
  String _selectedSlot = '1:30 PM – 3:00 PM';
  String _selectedDept = 'Computer Science';
  String _selectedFilter = 'All Rooms';
  String _selectedSort = 'Room No';
  bool _searched = false;
  List<Map<String, dynamic>> _results = [];

  final List<String> _days = ['Monday','Tuesday','Wednesday','Thursday','Friday'];
  final List<String> _slots = [
    '8:40 AM – 10:10 AM','10:10 AM – 11:40 AM','11:40 AM – 1:10 PM',
    '1:30 PM – 3:00 PM','3:00 PM – 4:30 PM','4:30 PM – 6:00 PM','6:00 PM – 7:30 PM',
  ];
  final List<String> _depts = [
    'Computer Science','Software Engineering','Artificial Intelligence',
    'Cyber Security','Electrical Engineering','All Departments',
  ];
  final List<String> _filters = ['All Rooms','Available','Booked','Occupied','Pending Approval'];
  final List<String> _sorts = ['Room No','Floor','Capacity'];

  // All rooms data including occupied/booked states
  final List<Map<String, dynamic>> _allRooms = [
    {'id':'B-101','dept':'CS','floor':'1st','capacity':56,'course':'Machine Learning','instructor':'Aneeza Fatima','slot':'1:30 PM – 3:00 PM','status':'occupied','bookedBy':''},
    {'id':'B-213','dept':'CS','floor':'2nd','capacity':40,'course':'','instructor':'','slot':'1:30 PM – 3:00 PM','status':'available','bookedBy':''},
    {'id':'B-205','dept':'CS','floor':'2nd','capacity':75,'course':'','instructor':'Usman Ahmed','slot':'1:30 PM – 3:00 PM','status':'booked','bookedBy':'Usman Ahmed'},
    {'id':'E-301','dept':'CS','floor':'3rd','capacity':60,'course':'','instructor':'Hina Malik','slot':'1:30 PM – 3:00 PM','status':'pending','bookedBy':'Hina Malik'},
    {'id':'B-112','dept':'CS','floor':'1st','capacity':56,'course':'Data Structures','instructor':'Ali Raza','slot':'1:30 PM – 3:00 PM','status':'occupied','bookedBy':''},
    {'id':'B-409','dept':'CS','floor':'4th','capacity':70,'course':'','instructor':'','slot':'1:30 PM – 3:00 PM','status':'available','bookedBy':''},
    {'id':'A-101','dept':'CS','floor':'1st','capacity':60,'course':'','instructor':'','slot':'1:30 PM – 3:00 PM','status':'available','bookedBy':''},
    {'id':'C-201','dept':'SE','floor':'2nd','capacity':45,'course':'SE Lab','instructor':'Sara Khan','slot':'1:30 PM – 3:00 PM','status':'occupied','bookedBy':''},
    {'id':'D-105','dept':'AI','floor':'1st','capacity':35,'course':'','instructor':'','slot':'1:30 PM – 3:00 PM','status':'available','bookedBy':''},
  ];

  void _searchRooms() {
    List<Map<String, dynamic>> results = _allRooms.where((room) {
      if (_selectedDept != 'All Departments') {
        final deptShort = _selectedDept.split(' ').first.substring(0,2).toUpperCase();
        if (room['dept'] != 'CS' && _selectedDept == 'Computer Science') return true;
        if (_selectedDept != 'All Departments' && !_selectedDept.toLowerCase().contains(room['dept'].toString().toLowerCase())) {
          if (room['dept'] != 'CS') return false;
        }
      }
      return true;
    }).toList();

    setState(() {
      _results = results;
      _searched = true;
      _selectedFilter = 'All Rooms';
    });
  }

  List<Map<String, dynamic>> get _filteredResults {
    if (_selectedFilter == 'All Rooms') return _results;
    final statusMap = {'Available':'available','Booked':'booked','Occupied':'occupied','Pending Approval':'pending'};
    return _results.where((r) => r['status'] == statusMap[_selectedFilter]).toList();
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'available': return const Color(0xFF15803D);
      case 'booked': return const Color(0xFF1D4ED8);
      case 'occupied': return const Color(0xFFDC2626);
      case 'pending': return const Color(0xFFB45309);
      default: return AppColors.textSecondary;
    }
  }

  Color _statusBg(String status) {
    switch (status) {
      case 'available': return const Color(0xFFDCFCE7);
      case 'booked': return const Color(0xFFDBEAFE);
      case 'occupied': return const Color(0xFFFEE2E2);
      case 'pending': return const Color(0xFFFEF3C7);
      default: return const Color(0xFFF3F4F6);
    }
  }

  String _statusLabel(String status) {
    switch (status) {
      case 'available': return 'Available';
      case 'booked': return 'Booked';
      case 'occupied': return 'Occupied';
      case 'pending': return 'Pending Approval';
      default: return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          const Text('Find Available Rooms', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 4),
          const Text('Search rooms based on your preferred schedule.', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          const SizedBox(height: 16),

          // Search filters card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(AppRadius.card), boxShadow: AppShadow.card),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Day + Slot + Dept in row
                LayoutBuilder(
                  builder: (ctx, constraints) {
                    if (constraints.maxWidth > 500) {
                      return Row(
                        children: [
                          Expanded(child: _buildDropdown('Select Day', Icons.calendar_today_outlined, _selectedDay, _days, (v) => setState(() => _selectedDay = v!))),
                          const SizedBox(width: 10),
                          Expanded(child: _buildDropdown('Select Time Slot', Icons.access_time_outlined, _selectedSlot, _slots, (v) => setState(() => _selectedSlot = v!))),
                          const SizedBox(width: 10),
                          Expanded(child: _buildDropdown('Select Department', Icons.business_outlined, _selectedDept, _depts, (v) => setState(() => _selectedDept = v!))),
                        ],
                      );
                    }
                    return Column(
                      children: [
                        _buildDropdown('Select Day', Icons.calendar_today_outlined, _selectedDay, _days, (v) => setState(() => _selectedDay = v!)),
                        const SizedBox(height: 10),
                        _buildDropdown('Select Time Slot', Icons.access_time_outlined, _selectedSlot, _slots, (v) => setState(() => _selectedSlot = v!)),
                        const SizedBox(height: 10),
                        _buildDropdown('Select Department (Optional)', Icons.business_outlined, _selectedDept, _depts, (v) => setState(() => _selectedDept = v!)),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _searchRooms,
                    icon: const Icon(Icons.search, size: 18),
                    label: const Text('Search Rooms'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.purple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Results section
          if (_searched) ...[
            const SizedBox(height: 20),
            // Block title + filter tabs + sort
            Row(
              children: [
                const Text('Room Availability (Block B)', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                const Spacer(),
                // Sort
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6), border: Border.all(color: AppColors.border)),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedSort,
                      isDense: true,
                      style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                      items: _sorts.map((s) => DropdownMenuItem(value: s, child: Text('Sort by: $s'))).toList(),
                      onChanged: (v) => setState(() => _selectedSort = v!),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Filter tabs
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _filters.map((f) {
                  final isActive = _selectedFilter == f;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedFilter = f),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: isActive ? AppColors.navyDark : Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: isActive ? AppColors.navyDark : AppColors.border),
                      ),
                      child: Text(f, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: isActive ? Colors.white : AppColors.textSecondary)),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 12),

            // Room grid
            LayoutBuilder(
              builder: (ctx, constraints) {
                final cols = constraints.maxWidth > 500 ? 3 : 1;
                final rooms = _filteredResults;
                if (rooms.isEmpty) {
                  return Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(AppRadius.card)),
                    child: const Center(child: Text('No rooms found for this filter.', style: TextStyle(color: AppColors.textSecondary))),
                  );
                }
                if (cols == 1) {
                  return Column(children: rooms.map((r) => _buildRoomCard(context, r)).toList());
                }
                // 3 column grid
                final rows = <Widget>[];
                for (int i = 0; i < rooms.length; i += 3) {
                  rows.add(Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildRoomCard(context, rooms[i])),
                      const SizedBox(width: 10),
                      Expanded(child: i+1 < rooms.length ? _buildRoomCard(context, rooms[i+1]) : const SizedBox()),
                      const SizedBox(width: 10),
                      Expanded(child: i+2 < rooms.length ? _buildRoomCard(context, rooms[i+2]) : const SizedBox()),
                    ],
                  ));
                  rows.add(const SizedBox(height: 10));
                }
                return Column(children: rows);
              },
            ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildDropdown(String label, IconData icon, String value, List<String> items, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w500)),
        const SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(color: AppColors.bgLight, borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.border)),
          child: DropdownButtonFormField<String>(
            value: value, isDense: true,
            decoration: InputDecoration(prefixIcon: Icon(icon, size: 15, color: AppColors.textSecondary), border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8)),
            isExpanded: true,
            style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
            items: items.map((i) => DropdownMenuItem(value: i, child: Text(i))).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildRoomCard(BuildContext context, Map<String, dynamic> room) {
    final status = room['status'] as String;
    final isAvailable = status == 'available';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.card),
        boxShadow: AppShadow.card,
        border: Border.all(color: isAvailable ? const Color(0xFFBBF7D0) : AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Department: ${room['dept']}', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
              Container(
                width: 8, height: 8,
                decoration: BoxDecoration(color: _statusColor(status), shape: BoxShape.circle),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text('Room No: ${room['id']}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          Text('Capacity: ${room['capacity']}', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
          Text('Floor: ${room['floor']}', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
          if (room['course'] != null && room['course'] != '')
            Text('Course: ${room['course']}', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
          if (room['instructor'] != null && room['instructor'] != '')
            Text(status == 'booked' ? 'Booked By: ${room['instructor']}' : 'Instructor: ${room['instructor']}', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
          Text('Time Slot: ${room['slot']}', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
          const SizedBox(height: 10),

          // Status button or Book Now
          SizedBox(
            width: double.infinity,
            child: isAvailable
                ? ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => BookingScreen(room: room, timeSlot: room['slot'], day: _selectedDay),
                      ));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.purple,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('Book Now', style: TextStyle(fontSize: 12)),
                  )
                : Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(color: _statusBg(status), borderRadius: BorderRadius.circular(8)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          status == 'occupied' ? Icons.cancel_outlined : status == 'pending' ? Icons.hourglass_empty : Icons.lock_outline,
                          size: 14,
                          color: _statusColor(status),
                        ),
                        const SizedBox(width: 4),
                        Text(_statusLabel(status), style: TextStyle(fontSize: 12, color: _statusColor(status), fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}