import 'package:flutter/material.dart';
import 'due_date_screen.dart';

class NameInputScreen extends StatefulWidget {
  const NameInputScreen({super.key});

  @override
  State<NameInputScreen> createState() => _NameInputScreenState();
}

class _NameInputScreenState extends State<NameInputScreen> {
  final TextEditingController _nameController = TextEditingController();
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_validateName);
  }

  void _validateName() {
    setState(() {
      _isButtonEnabled = _nameController.text.trim().length >= 2;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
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
                _buildProgressDots(currentStep: 0),
                const SizedBox(height: 50),
                // Header
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'What should we\ncall you?',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF2D2D2D),
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Let\'s personalize your experience',
                          style: TextStyle(
                            fontSize: 16,
                            color: const Color(0xFF2D2D2D).withOpacity(0.6),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 50),
                        // Form
                        Text(
                          'Your Name',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF2D2D2D).withOpacity(0.7),
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildNameInputField(),
                        const SizedBox(height: 30),
                        // Tip Box
                        _buildTipBox(),
                      ],
                    ),
                  ),
                ),
                // Continue Button
                _buildContinueButton(context),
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
              color: index < currentStep * 2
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

  Widget _buildNameInputField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFFFE0EB),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6B9D).withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: TextField(
        controller: _nameController,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Color(0xFF2D2D2D),
        ),
        decoration: InputDecoration(
          hintText: 'Enter your name',
          hintStyle: TextStyle(
            color: const Color(0xFFB8B8B8),
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: const Padding(
            padding: EdgeInsets.only(left: 20, right: 16),
            child: Icon(
              Icons.person,
              color: Color(0xFFFF6B9D),
              size: 24,
            ),
          ),
          suffixIcon: _nameController.text.isNotEmpty
              ? IconButton(
            icon: const Icon(
              Icons.cancel,
              color: Color(0xFFB8B8B8),
              size: 20,
            ),
            onPressed: () {
              _nameController.clear();
            },
          )
              : null,
          border: InputBorder.none,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        ),
      ),
    );
  }

  Widget _buildTipBox() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFE0EB).withOpacity(0.3),
        border: Border.all(
          color: const Color(0xFFFF6B9D).withOpacity(0.2),
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFFF6B9D).withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.lightbulb,
              color: Color(0xFFFF6B9D),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'We\'ll use this to give you a warm, personalized experience throughout your journey',
              style: TextStyle(
                fontSize: 13,
                color: const Color(0xFF2D2D2D).withOpacity(0.7),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueButton(BuildContext context) {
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
            Navigator.of(context).push(
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    DueDateScreen(userName: _nameController.text.trim()),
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
          child: Center(
            child: Text(
              'Continue',
              style: TextStyle(
                color: _isButtonEnabled ? Colors.white : const Color(0xFFB8B8B8),
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}