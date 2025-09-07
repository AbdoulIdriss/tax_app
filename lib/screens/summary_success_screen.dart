import 'package:flutter/material.dart';

class SummarySuccessScreen extends StatefulWidget {
  const SummarySuccessScreen({super.key});

  @override
  State<SummarySuccessScreen> createState() => _SummarySuccessScreenState();
}

class _SummarySuccessScreenState extends State<SummarySuccessScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    ));

    _slideAnimation = Tween<double>(
      begin: 50.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 0.8, curve: Curves.easeOut),
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Stack(
          children: [
            // Close button
            Positioned(
              top: 20,
              right: 20,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.close,
                    color: Color(0xFF1A1A1A),
                    size: 18,
                  ),
                ),
              ),
            ),

            // Main content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  const Spacer(flex: 2),

                  // Illustration
                  AnimatedBuilder(
                    animation: _animationController,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, _slideAnimation.value),
                        child: Opacity(
                          opacity: _fadeAnimation.value,
                          child: _buildIllustration(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 60),

                  // Success message
                  AnimatedBuilder(
                    animation: _animationController,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, _slideAnimation.value * 0.5),
                        child: Opacity(
                          opacity: _fadeAnimation.value,
                          child: Column(
                            children: [
                              const Text(
                                'Great! Everything looks fine!',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1A1A1A),
                                  height: 1.2,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Your return is Neatly done',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1A1A1A),
                                  height: 1.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                  const Spacer(flex: 3),

                  // Continue button
                  AnimatedBuilder(
                    animation: _animationController,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, _slideAnimation.value * 0.3),
                        child: Opacity(
                          opacity: _fadeAnimation.value,
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                                // You can navigate to the next screen here
                                // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => NextScreen()));
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4F7EFF),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 18),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                elevation: 0,
                              ),
                              child: const Text(
                                'Continue',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIllustration() {
    return SizedBox(
      width: 280,
      height: 280,
      child: Stack(
        children: [
          // Background circle
          Positioned(
            left: 40,
            top: 40,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFF4F7EFF).withValues(alpha: 0.8),
                    const Color(0xFF6366F1).withValues(alpha: 0.6),
                  ],
                ),
              ),
            ),
          ),

          // Inner circle
          Positioned(
            left: 60,
            top: 60,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF4F7EFF).withValues(alpha: 0.3),
              ),
            ),
          ),

          // Document/Receipt
          Positioned(
            left: 50,
            top: 120,
            child: Container(
              width: 40,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Container(
                    width: 24,
                    height: 2,
                    color: const Color(0xFF6B7280),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 20,
                    height: 2,
                    color: const Color(0xFF6B7280),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 16,
                    height: 2,
                    color: const Color(0xFF6B7280),
                  ),
                ],
              ),
            ),
          ),

          // Person illustration
          Positioned(
            left: 110,
            top: 80,
            child: SizedBox(
              width: 80,
              height: 120,
              child: CustomPaint(
                painter: PersonPainter(),
              ),
            ),
          ),

          // Floating elements (checkmarks/badges)
          Positioned(
            left: 10,
            top: 80,
            child: Container(
              width: 24,
              height: 16,
              decoration: BoxDecoration(
                color: const Color(0xFF374151),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(
                Icons.check,
                color: Colors.white,
                size: 12,
              ),
            ),
          ),

          Positioned(
            left: 15,
            top: 110,
            child: Container(
              width: 24,
              height: 16,
              decoration: BoxDecoration(
                color: const Color(0xFF374151),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(
                Icons.check,
                color: Colors.white,
                size: 12,
              ),
            ),
          ),

          Positioned(
            right: 20,
            top: 100,
            child: Container(
              width: 32,
              height: 20,
              decoration: BoxDecoration(
                color: const Color(0xFF16A34A),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Center(
                child: Text(
                  '✓',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PersonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Head
    paint.color = const Color(0xFFFDBB9A); // Skin color
    canvas.drawOval(
      Rect.fromLTWH(25, 10, 30, 35),
      paint,
    );

    // Hair
    paint.color = const Color(0xFF1F2937);
    final hairPath = Path();
    hairPath.moveTo(25, 25);
    hairPath.quadraticBezierTo(15, 10, 30, 5);
    hairPath.quadraticBezierTo(45, 0, 55, 15);
    hairPath.quadraticBezierTo(60, 25, 50, 30);
    hairPath.quadraticBezierTo(45, 35, 40, 30);
    hairPath.quadraticBezierTo(30, 25, 25, 25);
    canvas.drawPath(hairPath, paint);

    // Body (white shirt)
    paint.color = Colors.white;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(20, 45, 40, 50),
        const Radius.circular(8),
      ),
      paint,
    );

    // Arms
    paint.color = Colors.white;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(5, 55, 20, 30),
        const Radius.circular(6),
      ),
      paint,
    );

    // Hands
    paint.color = const Color(0xFFFDBB9A);
    canvas.drawCircle(const Offset(12, 85), 6, paint);

    // Legs (blue pants)
    paint.color = const Color(0xFF4F7EFF);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(25, 95, 15, 25),
        const Radius.circular(4),
      ),
      paint,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(45, 95, 15, 25),
        const Radius.circular(4),
      ),
      paint,
    );

    // Shoes
    paint.color = const Color(0xFF1F2937);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(20, 115, 25, 8),
        const Radius.circular(4),
      ),
      paint,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(40, 115, 25, 8),
        const Radius.circular(4),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}