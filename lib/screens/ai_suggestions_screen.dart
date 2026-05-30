// lib/screens/ai_suggestions_screen.dart

import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../widgets/app_header.dart';

class AISuggestionsScreen extends StatelessWidget {
  const AISuggestionsScreen({super.key});

  static const List<Map<String, String>> _reasons = [
    {'label': 'Free in selected time slot', 'icon': 'time'},
    {'label': 'On CS Floor (Preferred)', 'icon': 'floor'},
    {'label': 'Suitable Capacity (40-60)', 'icon': 'capacity'},
    {'label': 'No Class Conflict', 'icon': 'conflict'},
    {'label': 'Near other Classrooms', 'icon': 'near'},
  ];

  static const List<Map<String, dynamic>> _suggestions = [
    {
      'room': 'CS-101',
      'floor': '1st Floor',
      'dept': 'CS Dept',
      'capacity': 45,
      'type': 'Lecture Room',
      'score': 98,
      'isBest': true,
    },
    {
      'room': 'CS-102',
      'floor': '1st Floor',
      'dept': 'CS Dept',
      'capacity': 35,
      'type': 'Lab Room',
      'score': 92,
      'isBest': false,
    },
    {
      'room': 'SE-201',
      'floor': '2nd Floor',
      'dept': 'SE Dept',
      'capacity': 50,
      'type': 'Lecture Room',
      'score': 85,
      'isBest': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,
      appBar: const AppHeader(
        title: 'AI Suggestions',
        subtitle: 'Smart room recommendations for your class',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // AI Message card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.card),
                boxShadow: AppShadow.card,
                border: Border.all(color: const Color(0xFFE9D5FF)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.auto_awesome, color: AppColors.purpleLight, size: 18),
                      SizedBox(width: 6),
                      Text('AI Suggestions', style: AppTextStyles.sectionTitle),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // AI bubble
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F3FF),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFEDE9FE)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // AI avatar
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.purple,
                            shape: BoxShape.circle,
                            boxShadow: AppShadow.elevated,
                          ),
                          child: const Center(
                            child: Text(
                              'AI',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: const TextSpan(
                                  style: TextStyle(fontSize: 13, color: AppColors.textPrimary, height: 1.5),
                                  children: [
                                    TextSpan(text: 'Based on your filters, these are the best room recommendations for your '),
                                    TextSpan(
                                      text: 'makeup class',
                                      style: TextStyle(color: AppColors.purple, fontWeight: FontWeight.w600),
                                    ),
                                    TextSpan(text: ' on '),
                                    TextSpan(
                                      text: 'Monday',
                                      style: TextStyle(color: AppColors.purple, fontWeight: FontWeight.w600),
                                    ),
                                    TextSpan(text: ' at '),
                                    TextSpan(
                                      text: '8:40 AM',
                                      style: TextStyle(color: AppColors.purple, fontWeight: FontWeight.w600),
                                    ),
                                    TextSpan(text: '.'),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 12),
                              // Reason chips
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: _reasons.map((r) => _buildReasonChip(r['label']!)).toList(),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Suggested rooms
            const Text('Recommended Rooms', style: AppTextStyles.sectionTitle),
            const SizedBox(height: 10),
            ..._suggestions.map((room) => _buildSuggestionCard(context, room)),

            // Why these rooms section
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.navyDark, AppColors.sidebarActive],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(AppRadius.card),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Why these recommendations?',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  ...[
                    'Room availability checked in real-time',
                    'Department proximity scored for convenience',
                    'Class size matched to room capacity',
                    'Conflict detection with existing timetable',
                  ].map((tip) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle, color: AppColors.brandPink, size: 14),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            tip,
                            style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReasonChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.chip),
        border: Border.all(color: const Color(0xFFBBF7D0)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, size: 12, color: Color(0xFF16A34A)),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF15803D),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionCard(BuildContext context, Map<String, dynamic> room) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.card),
        boxShadow: AppShadow.card,
        border: room['isBest'] as bool
            ? Border.all(color: const Color(0xFFBBF7D0), width: 2)
            : Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                room['room'],
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  if (room['isBest'] as bool) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(AppRadius.chip),
                      ),
                      child: const Text(
                        'Best Match',
                        style: TextStyle(fontSize: 10, color: Color(0xFF15803D), fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3E8FF),
                      borderRadius: BorderRadius.circular(AppRadius.chip),
                    ),
                    child: Text(
                      'Score: ${room['score']}%',
                      style: const TextStyle(fontSize: 10, color: AppColors.purple, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.layers_outlined, size: 13, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text(room['floor'], style: AppTextStyles.bodySmall),
              const SizedBox(width: 12),
              const Icon(Icons.people_outlined, size: 13, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text('Cap: ${room['capacity']}', style: AppTextStyles.bodySmall),
              const SizedBox(width: 12),
              const Icon(Icons.meeting_room_outlined, size: 13, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text(room['type'], style: AppTextStyles.bodySmall),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${room['room']} booking opened!'),
                        backgroundColor: AppColors.purple,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: room['isBest'] as bool ? const Color(0xFF16A34A) : AppColors.purple,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text(
                    room['isBest'] as bool ? '⭐ Book Best Match' : 'Book Room',
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}