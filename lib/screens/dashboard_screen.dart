// lib/screens/dashboard_screen.dart

import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../widgets/app_header.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<Map<String, dynamic>> _tasks = [
    {'id': 1, 'title': 'ML Makeup Class', 'subject': 'Machine Learning', 'time': '8:40 AM – 10:10 AM', 'day': 'Monday', 'type': 'makeup', 'done': false},
    {'id': 2, 'title': 'OOP Lab Session', 'subject': 'Object Oriented Prog', 'time': '10:10 AM – 11:40 AM', 'day': 'Monday', 'type': 'lab', 'done': true},
    {'id': 3, 'title': 'DB Systems Makeup', 'subject': 'Database Systems', 'time': '1:30 PM – 3:00 PM', 'day': 'Tuesday', 'type': 'makeup', 'done': false},
    {'id': 4, 'title': 'Web Engineering Seminar', 'subject': 'Web Engineering', 'time': '3:00 PM – 4:30 PM', 'day': 'Tuesday', 'type': 'seminar', 'done': false},
    {'id': 5, 'title': 'Data Structures Extra', 'subject': 'Data Structures', 'time': '8:40 AM – 10:10 AM', 'day': 'Wednesday', 'type': 'extra', 'done': false},
    {'id': 6, 'title': 'CN Makeup Class', 'subject': 'Computer Networks', 'time': '4:30 PM – 6:00 PM', 'day': 'Wednesday', 'type': 'makeup', 'done': true},
    {'id': 7, 'title': 'AI Lab Session', 'subject': 'Artificial Intelligence', 'time': '10:10 AM – 11:40 AM', 'day': 'Thursday', 'type': 'lab', 'done': false},
    {'id': 8, 'title': 'OS Makeup Class', 'subject': 'Operating Systems', 'time': '6:00 PM – 7:30 PM', 'day': 'Friday', 'type': 'makeup', 'done': false},
  ];

  final List<String> _days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'];
  int _selectedDayIndex = 0;
  late DateTime _currentDate;
  late int _currentMonth;
  late int _currentYear;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _currentDate = now;
    _currentMonth = now.month;
    _currentYear = now.year;
  }

  List<Map<String, dynamic>> get _filteredTasks {
    final selectedDay = _days[_selectedDayIndex];
    return _tasks.where((t) => t['day'] == selectedDay).toList();
  }

  void _toggleTask(int id) {
    setState(() {
      final idx = _tasks.indexWhere((t) => t['id'] == id);
      if (idx != -1) _tasks[idx]['done'] = !_tasks[idx]['done'];
    });
  }

  @override
  Widget build(BuildContext context) {
    final completedCount = _tasks.where((t) => t['done'] == true).length;
    final totalCount = _tasks.length;

    return Scaffold(
      backgroundColor: AppColors.bgLight,
      appBar: const AppHeader(
        title: 'Dashboard',
        subtitle: 'Your tasks, calendar, and weekly overview',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats row
            Row(
              children: [
                _buildStatCard('Total Tasks', '$totalCount', Icons.assignment_outlined, AppColors.purple),
                const SizedBox(width: 10),
                _buildStatCard('Completed', '$completedCount', Icons.check_circle_outline, const Color(0xFF16A34A)),
                const SizedBox(width: 10),
                _buildStatCard('Pending', '${totalCount - completedCount}', Icons.schedule_outlined, const Color(0xFFEA580C)),
              ],
            ),
            const SizedBox(height: 16),

            // Progress bar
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Weekly Progress', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                      Text(
                        '$completedCount / $totalCount done',
                        style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: totalCount > 0 ? completedCount / totalCount : 0,
                      minHeight: 8,
                      backgroundColor: const Color(0xFFE9D5FF),
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.purple),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Mini Calendar
            _buildCalendar(),
            const SizedBox(height: 16),

            // Day filter tabs
            const Text('Tasks by Day', style: AppTextStyles.sectionTitle),
            const SizedBox(height: 10),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _days.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final isSelected = _selectedDayIndex == i;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedDayIndex = i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.purple : AppColors.white,
                        borderRadius: BorderRadius.circular(AppRadius.chip),
                        border: Border.all(
                          color: isSelected ? AppColors.purple : AppColors.border,
                        ),
                      ),
                      child: Text(
                        _days[i].substring(0, 3),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            // Task list
            if (_filteredTasks.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  boxShadow: AppShadow.card,
                ),
                child: Text(
                  'No tasks for ${_days[_selectedDayIndex]}',
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              )
            else
              ...(_filteredTasks.map((task) => _buildTaskCard(task))),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppRadius.card),
          boxShadow: AppShadow.card,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(height: 8),
            Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
            Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendar() {
    final daysInMonth = DateTime(_currentYear, _currentMonth + 1, 0).day;
    final firstWeekday = DateTime(_currentYear, _currentMonth, 1).weekday;
    final monthNames = ['', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.card),
        boxShadow: AppShadow.card,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 16, color: AppColors.purple),
                  const SizedBox(width: 6),
                  Text(
                    '${monthNames[_currentMonth]} $_currentYear',
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: AppColors.purpleLight),
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.all(4),
                    icon: const Icon(Icons.chevron_left, size: 20),
                    onPressed: () {
                      setState(() {
                        if (_currentMonth == 1) {
                          _currentMonth = 12;
                          _currentYear--;
                        } else {
                          _currentMonth--;
                        }
                      });
                    },
                  ),
                  IconButton(
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.all(4),
                    icon: const Icon(Icons.chevron_right, size: 20),
                    onPressed: () {
                      setState(() {
                        if (_currentMonth == 12) {
                          _currentMonth = 1;
                          _currentYear++;
                        } else {
                          _currentMonth++;
                        }
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Day headers
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['S', 'M', 'T', 'W', 'T', 'F', 'S']
                .map((d) => Expanded(
                      child: Center(
                        child: Text(d, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 6),
          // Calendar grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 2,
              crossAxisSpacing: 2,
              childAspectRatio: 1.2,
            ),
            itemCount: daysInMonth + firstWeekday - 1,
            itemBuilder: (context, index) {
              if (index < firstWeekday - 1) return const SizedBox();
              final day = index - firstWeekday + 2;
              final isToday = day == _currentDate.day &&
                  _currentMonth == _currentDate.month &&
                  _currentYear == _currentDate.year;

              return Container(
                decoration: BoxDecoration(
                  color: isToday ? AppColors.purple : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(
                  child: Text(
                    '$day',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                      color: isToday ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(Map<String, dynamic> task) {
    final typeColors = {
      'makeup': {'bg': AppColors.makeupBg, 'text': AppColors.makeupText, 'label': 'Makeup'},
      'lab': {'bg': AppColors.labBg, 'text': AppColors.labText, 'label': 'Lab'},
      'seminar': {'bg': AppColors.seminarBg, 'text': AppColors.seminarText, 'label': 'Seminar'},
      'extra': {'bg': AppColors.extraBg, 'text': AppColors.extraText, 'label': 'Extra'},
    };
    final colors = typeColors[task['type']] ?? typeColors['makeup']!;
    final bool isDone = task['done'] as bool;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.card),
        boxShadow: AppShadow.card,
        border: Border.all(color: AppColors.border),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: GestureDetector(
          onTap: () => _toggleTask(task['id']),
          child: Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: isDone ? AppColors.purple : Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(
                color: isDone ? AppColors.purple : AppColors.border,
                width: 2,
              ),
            ),
            child: isDone
                ? const Icon(Icons.check, color: Colors.white, size: 14)
                : null,
          ),
        ),
        title: Text(
          task['title'],
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isDone ? AppColors.textSecondary : AppColors.textPrimary,
            decoration: isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          '${task['subject']} • ${task['time']}',
          style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: colors['bg'] as Color,
            borderRadius: BorderRadius.circular(AppRadius.chip),
          ),
          child: Text(
            colors['label'] as String,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: colors['text'] as Color,
            ),
          ),
        ),
      ),
    );
  }
}