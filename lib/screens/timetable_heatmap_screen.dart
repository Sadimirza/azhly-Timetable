// lib/screens/timetable_heatmap_screen.dart

import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../constants/app_data.dart';
import '../widgets/app_header.dart';

class TimetableHeatmapScreen extends StatelessWidget {
  const TimetableHeatmapScreen({super.key});

  static const List<String> _slotKeys = ['8:40', '10:10', '11:40', 'duhar', '13:30', '15:00', '16:30', '18:00'];

  Color _statusColor(String status) {
    switch (status) {
      case 'occupied': return AppColors.occupied;
      case 'free': return AppColors.free;
      case 'makeup': return AppColors.makeup;
      case 'break': return AppColors.breakColor;
      default: return AppColors.free;
    }
  }

  String _getCellStatus(String day, String slot) {
    final cell = kHeatmapData.firstWhere(
      (c) => c['day'] == day && c['slot'] == slot,
      orElse: () => {'status': 'free'},
    );
    return cell['status'] ?? 'free';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,
      appBar: const AppHeader(
        title: 'Timetable Heatmap',
        subtitle: 'Room availability across all time slots',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.card),
                boxShadow: AppShadow.card,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header + Legend
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.grid_on, color: AppColors.purpleLight, size: 18),
                          SizedBox(width: 6),
                          Text('Timetable Heatmap', style: AppTextStyles.sectionTitle),
                        ],
                      ),
                    ],
                  ),

                  // Legend
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 12,
                    runSpacing: 6,
                    children: [
                      _buildLegendItem('Occupied', AppColors.occupied),
                      _buildLegendItem('Free', AppColors.free),
                      _buildLegendItem('Makeup', AppColors.makeup),
                      _buildLegendItem('Break', AppColors.breakColor),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Heatmap table
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Time headers
                        Row(
                          children: [
                            SizedBox(
                              width: 74,
                              child: Text('Day / Time', style: AppTextStyles.labelSmall),
                            ),
                            ..._slotKeys.map((slot) => Container(
                              width: 70,
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                kSlotLabels[slot] ?? slot,
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                  color: slot == 'duhar' ? const Color(0xFFEA580C) : AppColors.textSecondary,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                              ),
                            )),
                          ],
                        ),
                        const SizedBox(height: 4),

                        // Rows for each day
                        ...kDays.map((day) => Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 74,
                                child: Text(
                                  day,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              ..._slotKeys.map((slot) {
                                final status = _getCellStatus(day, slot);
                                return GestureDetector(
                                  onTap: status == 'break' ? null : () {
                                    _showSlotInfo(context, day, slot, status);
                                  },
                                  child: Container(
                                    width: 64,
                                    height: 30,
                                    margin: const EdgeInsets.symmetric(horizontal: 3),
                                    decoration: BoxDecoration(
                                      color: _statusColor(status).withOpacity(status == 'break' ? 0.4 : 1),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                );
                              }),
                            ],
                          ),
                        )),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),
                  const Text(
                    '* Tap on any slot to view room availability',
                    style: TextStyle(fontSize: 11, color: AppColors.textSecondary, fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Stats cards
            const Text('Quick Stats', style: AppTextStyles.sectionTitle),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildStatBox('Free Slots', '${_countStatus('free')}', AppColors.free, const Color(0xFF15803D)),
                const SizedBox(width: 10),
                _buildStatBox('Occupied', '${_countStatus('occupied')}', AppColors.occupied, const Color(0xFFDC2626)),
                const SizedBox(width: 10),
                _buildStatBox('Makeup', '${_countStatus('makeup')}', AppColors.makeup, const Color(0xFFB45309)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  int _countStatus(String status) =>
      kHeatmapData.where((c) => c['status'] == status).length;

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
      ],
    );
  }

  Widget _buildStatBox(String label, String value, Color bg, Color textColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bg.withOpacity(0.4),
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: bg),
        ),
        child: Column(
          children: [
            Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
            Text(label, style: TextStyle(fontSize: 11, color: textColor.withOpacity(0.8))),
          ],
        ),
      ),
    );
  }

  void _showSlotInfo(BuildContext context, String day, String slot, String status) {
    final slotLabel = kSlotLabels[slot] ?? slot;
    final statusLabel = {'free': 'Free', 'occupied': 'Occupied', 'makeup': 'Makeup Class'}[status] ?? status;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('$day', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Time: $slotLabel', style: AppTextStyles.bodyMedium),
            const SizedBox(height: 6),
            Row(
              children: [
                const Text('Status: ', style: TextStyle(fontSize: 14)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _statusColor(status),
                    borderRadius: BorderRadius.circular(AppRadius.chip),
                  ),
                  child: Text(
                    statusLabel,
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          if (status == 'free')
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.purple),
              child: const Text('Book This Slot'),
            ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}