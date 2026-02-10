import 'package:flutter/material.dart';
import 'home_screen.dart';

class DueDateScreen extends StatefulWidget {
  final String userName;

  const DueDateScreen({super.key, required this.userName});

  @override
  State<DueDateScreen> createState() => _DueDateScreenState();
}

class _DueDateScreenState extends State<DueDateScreen> {
  bool _isDueDateMode = true;
  DateTime? _selectedDate;
  int _currentWeek = 0;
  bool _isButtonEnabled = false;

  Future<void> _selectDate() async {
    final now = DateTime.now();
    DateTime? pickedDate;

    if (_isDueDateMode) {
      // Due date: future dates only
      pickedDate = await showDatePicker(
        context: context,
        initialDate: now.add(const Duration(days: 140)),
        firstDate: now,
        lastDate: now.add(const Duration(days: 280)),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Color(0xFFFF6B9D),
                onPrimary: Colors.white,
                surface: Colors.white,
                onSurface: Color(0xFF2D2D2D),
              ),
            ),
            child: child!,
          );
        },
      );
    } else {
      // LMP: past dates only
      pickedDate = await showDatePicker(
        context: context,
        initialDate: now.subtract(const Duration(days: 70)),
        firstDate: now.subtract(const Duration(days: 280)),
        lastDate: now,
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Color(0xFFFF6B9D),
                onPrimary: Colors.white,
                surface: Colors.white,
                onSurface: Color(0xFF2D2D2D),
              ),
            ),
            child: child!,
          );
        },
      );
    }

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
        _calculateWeek();
        _isButtonEnabled = true;
      });
    }
  }

  void _calculateWeek() {
    if (_selectedDate == null) return;

    final now = DateTime.now();
    int weeksPregnant;

    if (_isDueDateMode) {
      final daysUntilDue = _selectedDate!.difference(now).inDays;
      weeksPregnant = ((280 - daysUntilDue) / 7).floor();
    } else {
      final daysSinceLMP = now.difference(_selectedDate!).inDays;
      weeksPregnant = (daysSinceLMP / 7).floor();
    }

    _currentWeek = weeksPregnant.clamp(0, 42);
  }

  String _formatDate(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFE0EB),
              Color(0xFFFFF5F8),
              Color(0xFFFFD6E8),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Back Button
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(12),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          color: Color(0xFFFF6B9D),
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                // Progress Dots
                _buildProgressDots(currentStep: 1),
                const SizedBox(height: 50),
                // Content
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Text(
                          'Hi ${widget.userName}! 👋',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFFF6B9D),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'When is your\nbaby due?',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF2D2D2D),
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'This helps us personalize your wellness journey',
                          style: TextStyle(
                            fontSize: 16,
                            color: const Color(0xFF2D2D2D).withOpacity(0.6),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 30),
                        // Toggle
                        _buildToggle(),
                        const SizedBox(height: 30),
                        // Date Picker Card
                        _buildDatePickerCard(),
                        // Week Display
                        if (_selectedDate != null) ...[
                          const SizedBox(height: 20),
                          _buildWeekDisplay(),
                        ],
                      ],
                    ),
                  ),
                ),
                // Start Journey Button
                _buildStartJourneyButton(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressDots({required int currentStep}) {
    return Row(
      children: List.generate(5, (index) {
        if (index.isOdd) {
          // Line
          return Expanded(
            child: Container(
              height: 2,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              color: index < currentStep * 2 + 1
                  ? const Color(0xFFFF6B9D)
                  : const Color(0xFFE8E8E8),
            ),
          );
        } else {
          // Dot
          final dotIndex = index ~/ 2;
          final isActive = dotIndex <= currentStep;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: isActive ? 12 : 8,
            height: isActive ? 12 : 8,
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFFFF6B9D) : const Color(0xFFE8E8E8),
              shape: BoxShape.circle,
              boxShadow: isActive
                  ? [
                BoxShadow(
                  color: const Color(0xFFFF6B9D).withOpacity(0.4),
                  blurRadius: 8,
                ),
              ]
                  : null,
            ),
          );
        }
      }),
    );
  }

  Widget _buildToggle() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFE0EB).withOpacity(0.3),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Expanded(
            child: _buildToggleOption(
              label: 'Due Date',
              isActive: _isDueDateMode,
              onTap: () {
                setState(() {
                  _isDueDateMode = true;
                  _selectedDate = null;
                  _isButtonEnabled = false;
                });
              },
            ),
          ),
          Expanded(
            child: _buildToggleOption(
              label: 'Last Period (LMP)',
              isActive: !_isDueDateMode,
              onTap: () {
                setState(() {
                  _isDueDateMode = false;
                  _selectedDate = null;
                  _isButtonEnabled = false;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleOption({
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Material(
      color: isActive ? Colors.white : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: isActive
                ? [
              BoxShadow(
                color: const Color(0xFFFF6B9D).withOpacity(0.2),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ]
                : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: isActive
                  ? const Color(0xFFFF6B9D)
                  : const Color(0xFF2D2D2D).withOpacity(0.5),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDatePickerCard() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _selectDate,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: _selectedDate != null
                  ? const Color(0xFFFF6B9D)
                  : const Color(0xFFFFE0EB),
              width: 2,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF6B9D).withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE0EB).withOpacity(0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.calendar_today,
                  color: Color(0xFFFF6B9D),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isDueDateMode ? 'Due Date' : 'Last Menstrual Period',
                      style: TextStyle(
                        fontSize: 13,
                        color: const Color(0xFF2D2D2D).withOpacity(0.6),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _selectedDate != null
                          ? _formatDate(_selectedDate!)
                          : 'Select Date',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: _selectedDate != null
                            ? const Color(0xFF2D2D2D)
                            : const Color(0xFFB8B8B8),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: const Color(0xFF2D2D2D).withOpacity(0.3),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeekDisplay() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFFFF6B9D).withOpacity(0.1),
            const Color(0xFF9B7EBD).withOpacity(0.1),
          ],
        ),
        border: Border.all(
          color: const Color(0xFFFF6B9D).withOpacity(0.3),
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFFF6B9D).withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.favorite,
              color: Color(0xFFFF6B9D),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'You are currently',
                  style: TextStyle(
                    fontSize: 13,
                    color: const Color(0xFF2D2D2D).withOpacity(0.7),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$_currentWeek weeks pregnant',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFFF6B9D),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStartJourneyButton(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        gradient: _isButtonEnabled
            ? const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFFFF6B9D),
            Color(0xFFFF8FB3),
          ],
        )
            : null,
        color: _isButtonEnabled ? null : const Color(0xFFE8E8E8),
        borderRadius: BorderRadius.circular(30),
        boxShadow: _isButtonEnabled
            ? [
          BoxShadow(
            color: const Color(0xFFFF6B9D).withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _isButtonEnabled
              ? () {
            // Calculate due date
            DateTime dueDate = _selectedDate!;
            if (!_isDueDateMode) {
              dueDate = _selectedDate!.add(const Duration(days: 280));
            }

            Navigator.of(context).pushReplacement(
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    HomeScreen(
                      userName: widget.userName,
                      dueDate: dueDate,
                      currentWeek: _currentWeek,
                    ),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
                transitionDuration: const Duration(milliseconds: 600),
              ),
            );
          }
              : null,
          borderRadius: BorderRadius.circular(30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Start My Journey',
                style: TextStyle(
                  color:
                  _isButtonEnabled ? Colors.white : const Color(0xFFB8B8B8),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward,
                color:
                _isButtonEnabled ? Colors.white : const Color(0xFFB8B8B8),
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}