// lib/screens/booking_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_theme.dart';
import '../constants/app_data.dart';
import '../utils/auth_provider.dart';

class BookingScreen extends StatefulWidget {
  final Map<String, dynamic> room;
  final String timeSlot;
  final String day;
  const BookingScreen({super.key, required this.room, required this.timeSlot, required this.day});
  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _teacherCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  String _selectedCourse = kCourses.first;
  String _selectedSection = kSections.first;
  String _selectedPurpose = kPurposes.first;
  String _selectedSlot = '';
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _selectedSlot = widget.timeSlot;
    final auth = Provider.of<AuthProvider>(context, listen: false);
    _teacherCtrl.text = auth.userName;
  }

  @override
  void dispose() {
    _teacherCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendRequest() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
    final auth = Provider.of<AuthProvider>(context, listen: false);
    await auth.addBooking();
    if (!mounted) return;
    setState(() => _loading = false);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(children: [
          const Icon(Icons.check_circle, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text('Booking request for ${widget.room['id']} sent successfully!')),
        ]),
        backgroundColor: const Color(0xFF16A34A),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,
      appBar: AppBar(
        backgroundColor: AppColors.navyDark,
        title: const Text('Book a Room', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Room info card
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [AppColors.navyDark, AppColors.sidebarActive], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(AppRadius.card),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50, height: 50,
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.meeting_room, color: Colors.white, size: 26),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Room ${widget.room['id']}', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('${widget.day} • ${widget.timeSlot}', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12)),
                          Text('Floor: ${widget.room['floor']} • Capacity: ${widget.room['capacity']}', style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 11)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(8)),
                      child: const Text('Available', style: TextStyle(fontSize: 11, color: Color(0xFF15803D), fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Form title
              const Text('Booking Details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              const SizedBox(height: 4),
              const Text('Fill in the details to send a booking request.', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              const SizedBox(height: 16),

              // Form fields
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(AppRadius.card), boxShadow: AppShadow.card),
                child: Column(
                  children: [
                    // Teacher Name
                    _buildLabel('Teacher / Requester Name *'),
                    TextFormField(
                      controller: _teacherCtrl,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(hintText: 'Enter teacher name', prefixIcon: Icon(Icons.person_outline, size: 20)),
                      validator: (v) => v == null || v.isEmpty ? 'Teacher name is required' : null,
                    ),
                    const SizedBox(height: 14),

                    // Course + Section row
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('Course *'),
                              DropdownButtonFormField<String>(
                                value: _selectedCourse,
                                isDense: true,
                                decoration: const InputDecoration(prefixIcon: Icon(Icons.book_outlined, size: 18)),
                                isExpanded: true,
                                style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
                                items: kCourses.map((c) => DropdownMenuItem(value: c, child: Text(c, overflow: TextOverflow.ellipsis))).toList(),
                                onChanged: (v) => setState(() => _selectedCourse = v!),
                                validator: (v) => v == null ? 'Required' : null,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('Section *'),
                              DropdownButtonFormField<String>(
                                value: _selectedSection,
                                isDense: true,
                                decoration: const InputDecoration(prefixIcon: Icon(Icons.group_outlined, size: 18)),
                                isExpanded: true,
                                style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
                                items: kSections.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                                onChanged: (v) => setState(() => _selectedSection = v!),
                                validator: (v) => v == null ? 'Required' : null,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    // Purpose
                    _buildLabel('Purpose of Booking *'),
                    DropdownButtonFormField<String>(
                      value: _selectedPurpose,
                      isDense: true,
                      decoration: const InputDecoration(prefixIcon: Icon(Icons.category_outlined, size: 18)),
                      isExpanded: true,
                      style: const TextStyle(fontSize: 13, color: AppColors.textPrimary),
                      items: kPurposes.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
                      onChanged: (v) => setState(() => _selectedPurpose = v!),
                    ),
                    const SizedBox(height: 14),

                    // Time Slot
                    _buildLabel('Preferred Time Slot *'),
                    DropdownButtonFormField<String>(
                      value: _selectedSlot,
                      isDense: true,
                      decoration: const InputDecoration(prefixIcon: Icon(Icons.access_time_outlined, size: 18)),
                      isExpanded: true,
                      style: const TextStyle(fontSize: 13, color: AppColors.textPrimary),
                      items: kTimeSlots.map((t) => DropdownMenuItem(value: t['label']!, child: Text(t['label']!))).toList(),
                      onChanged: (v) => setState(() => _selectedSlot = v!),
                    ),
                    const SizedBox(height: 14),

                    // Notes
                    _buildLabel('Additional Notes (Optional)'),
                    TextFormField(
                      controller: _notesCtrl,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        hintText: 'Any special requirements or notes...',
                        prefixIcon: Padding(padding: EdgeInsets.only(bottom: 40), child: Icon(Icons.notes_outlined, size: 20)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Info box
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFBFDBFE))),
                child: Row(
                  children: const [
                    Icon(Icons.info_outline, color: Color(0xFF1D4ED8), size: 18),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Your booking request will be sent to the admin for approval. You will be notified once approved or rejected.',
                        style: TextStyle(fontSize: 12, color: Color(0xFF1D4ED8), height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Buttons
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
                      child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w500)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: _loading ? null : _sendRequest,
                      icon: _loading ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Icon(Icons.send, size: 18),
                      label: Text(_loading ? 'Sending...' : 'Send Request', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.purple,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
    );
  }
}