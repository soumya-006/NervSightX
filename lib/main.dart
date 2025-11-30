import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(NervSightxApp());
}

class NervSightxApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NervSightx',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Color(0xFFFFE6C9), // soft warm bg
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final int fomoScore = 72;
  final String greeting = 'Good afternoon';
  final String warning =
      'Your stress peaks right after late-night social scrolling';

  @override
  Widget build(BuildContext context) {
    // main paddings sized to phone-like proportions
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 12.0),
          child: Column(
            children: [
              // Top header + small illustration (simple boxes)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildHeader(),
                  ),
                ],
              ),
              SizedBox(height: 10),
              _buildWarningCard(context),
              SizedBox(height: 18),
              // FoMO Score gauge area
              _FoMOGauge(score: fomoScore),
              SizedBox(height: 12),
              // Today's activity card
              _ActivityCard(),
              Spacer(),
              // Buttons and cat peek
              _BottomButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('NervSightx',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF6B2F00),
            )),
        SizedBox(height: 6),
        Row(
          children: [
            Text(greeting,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF6B2F00),
                )),
          ],
        ),
        SizedBox(height: 8),
        // small step blocks illustration (minimal)
        Row(
          children: [
            _smallStepBox('ideas'),
            SizedBox(width: 6),
            _smallStepBox('plan'),
            SizedBox(width: 6),
            _smallStepBox('execution'),
          ],
        ),
      ],
    );
  }

  Widget _smallStepBox(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Color(0xFFFFD9B0),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 10, color: Color(0xFF6B2F00)),
      ),
    );
  }

  Widget _buildWarningCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Color(0xFFFFF4E6),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(0xFFE7B88D)),
      ),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: Color(0xFFB45A00)),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              warning,
              style: TextStyle(
                fontSize: 14.5,
                color: Color(0xFF5A2A00),
                fontWeight: FontWeight.w600,
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _FoMOGauge extends StatelessWidget {
  final int score;
  const _FoMOGauge({required this.score});

  @override
  Widget build(BuildContext context) {
    final label = score >= 70 ? 'HIGH' : (score >= 40 ? 'MED' : 'LOW');

    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'FoMO Score',
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF6B2F00)),
          ),
        ),
        SizedBox(height: 8),
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xFFFFF3E8),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Color(0xFFE8C7A2)),
          ),
          child: Column(
            children: [
              SizedBox(
                height: 110,
                child: CustomPaint(
                  size: Size(double.infinity, 110),
                  painter: _SemiCircleGaugePainter(score: score),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$score',
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF7B2F00),
                          ),
                        ),
                        Text(
                          label,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF7B2F00),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SemiCircleGaugePainter extends CustomPainter {
  final int score; // 0..100
  _SemiCircleGaugePainter({required this.score});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.95);
    final radius = min(size.width / 2 - 10, size.height * 0.9);
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Background arc
    final bgPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..color = Color(0xFFFFE0C7).withOpacity(0.9)
      ..strokeCap = StrokeCap.round;

    // Foreground gradient-like (drawn as two arcs color-separated)
    final startAngle = pi; // left
    final sweepFull = pi; // half circle

    // draw background arc
    canvas.drawArc(rect, startAngle, sweepFull, false, bgPaint);

    // Map score (0..100) to sweep angle
    final sweep = (score.clamp(0, 100) / 100) * sweepFull;

    // draw layered foreground with a warm color
    final fgPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..color = Color(0xFFD86A1F);

    // slightly lighter inner arc to give multi-tone look
    final innerPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round
      ..color = Color(0xFFFFA94D);

    canvas.drawArc(rect, startAngle, sweep, false, fgPaint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius - 10), startAngle,
        sweep, false, innerPaint);

    // small needle at the end
    final needleAngle = startAngle + sweep;
    final needleLen = radius - 4;
    final needleEnd = Offset(center.dx + needleLen * cos(needleAngle),
        center.dy + needleLen * sin(needleAngle));

    final needlePaint = Paint()
      ..color = Color(0xFF4B1B00)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(center, needleEnd, needlePaint);

    // tiny center dot
    final dotPaint = Paint()..color = Color(0xFF4B1B00);
    canvas.drawCircle(center, 4, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _SemiCircleGaugePainter oldDelegate) {
    return oldDelegate.score != score;
  }
}

class _ActivityCard extends StatelessWidget {
  // sample values
  final int socialOpens = 54;
  final int shortSessions = 31; // minutes
  final int nightUsage = 42; // minutes

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Today's Activity",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF6B2F00),
          ),
        ),
        SizedBox(height: 8),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Color(0xFFFFF4E6),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Color(0xFFE7B88D)),
          ),
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          child: Column(
            children: [
              _ActivityRow(
                label: 'Social App Opens',
                valueText: '$socialOpens',
                progress: (socialOpens / 100).clamp(0.0, 1.0),
              ),
              SizedBox(height: 10),
              _ActivityRow(
                label: 'Short Sessions',
                valueText: '$shortSessions min',
                progress: (shortSessions / 60).clamp(0.0, 1.0),
              ),
              SizedBox(height: 10),
              _ActivityRow(
                label: 'Night Usage',
                valueText: '$nightUsage min',
                progress: (nightUsage / 120).clamp(0.0, 1.0),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ActivityRow extends StatelessWidget {
  final String label;
  final String valueText;
  final double progress; // 0..1

  const _ActivityRow({
    required this.label,
    required this.valueText,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final barFullColor = Color(0xFFD98A45);
    final barBgColor = Color(0xFFF6D9BF);

    return Row(
      children: [
        Expanded(
          flex: 55,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF5A2A00),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          flex: 40,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // progress bars: we create a row of small blocks to look like original
              Flexible(
                child: Container(
                  height: 12,
                  margin: EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    color: barBgColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Stack(
                    children: [
                      FractionallySizedBox(
                        widthFactor: progress,
                        child: Container(
                          decoration: BoxDecoration(
                            color: barFullColor,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Text(
                valueText,
                style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6B2F00),
                    fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BottomButtons extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final buttonColor = Color(0xFFCB6B2B);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  // TODO: hook to track stress
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text('Track Stress',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    )),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  // TODO: open FoMO tips
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text('FoMO Tips',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    )),
              ),
            ),
          ],
        ),
        // cat peek row
        SizedBox(height: 8),
        Align(
          alignment: Alignment.center,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: Color(0xFFFFF3E8),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '🐱',
              style: TextStyle(fontSize: 28),
            ),
          ),
        ),
        SizedBox(height: 6),
      ],
    );
  }
}
