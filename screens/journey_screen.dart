// lib/screens/journey_screen.dart
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';

class JourneyScreen extends StatelessWidget {
  const JourneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AppState>().user;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── 1. HEADER ──
              Column(
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [
                        Color(0xFF7C4DFF),
                        AppColors.accent
                      ], // Purple to Cyan
                    ).createShader(bounds),
                    child: Text(
                      'YOUR JOURNEY',
                      style: GoogleFonts.orbitron(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Visualize your long-term growth and achievements.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.spaceGrotesk(
                      color: AppColors.textMuted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // ── 2. STAT PILLS ──
              Row(
                children: [
                  _StatPill(
                      val: '${user.totalXP}',
                      lbl: 'TOTAL XP',
                      color: AppColors.secondary),
                  const SizedBox(width: 8),
                  _StatPill(
                      val: '${user.level}',
                      lbl: 'LEVEL',
                      color: AppColors.warning),
                  const SizedBox(width: 8),
                  _StatPill(
                      val: '${user.streakDays}d',
                      lbl: 'BEST STREAK',
                      color: AppColors.success),
                ],
              ),
              const SizedBox(height: 14),

              // ── 3. XP PROGRESSION CHART (Line Chart) ──
              _ChartCard(
                title: 'XP PROGRESSION (LAST 7 DAYS)',
                child: Column(
                  children: [
                    SizedBox(
                      height: 150,
                      width: double.infinity,
                      child: CustomPaint(
                        painter: _LineChartPainter(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _ChartLabel('D-6'),
                        _ChartLabel('D-5'),
                        _ChartLabel('D-4'),
                        _ChartLabel('D-3'),
                        _ChartLabel('D-2'),
                        _ChartLabel('D-1'),
                        _ChartLabel('Today', color: AppColors.accent),
                      ],
                    ),
                  ],
                ),
              ),

              // ── 4. TASKS COMPLETED (Bar Chart) ──
              const _ChartCard(
                title: 'TASKS COMPLETED (LAST WEEK)',
                child: _BarChart(),
              ),

              // ── 5. LEVEL UP HISTORY ──
              const _ChartCard(
                title: 'LEVEL UP HISTORY',
                child: Column(
                  children: [
                    _HistoryItem(level: 7, date: '2024-07-28'),
                    _HistoryItem(level: 6, date: '2024-07-20'),
                    _HistoryItem(level: 5, date: '2024-07-12'),
                    _HistoryItem(level: 4, date: '2024-07-01'),
                    _HistoryItem(level: 3, date: '2024-06-20'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Local Widgets ──────────────────────────────────────────────────────────

class _StatPill extends StatelessWidget {
  final String val;
  final String lbl;
  final Color color;

  const _StatPill({required this.val, required this.lbl, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: color.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              val,
              style: GoogleFonts.orbitron(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.w900,
                height: 1,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              lbl,
              style: GoogleFonts.barlowCondensed(
                color: AppColors.textMuted,
                fontSize: 9,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChartCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _ChartCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.barlowCondensed(
              color: AppColors.textMuted,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.8,
            ),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _ChartLabel extends StatelessWidget {
  final String text;
  final Color? color;

  const _ChartLabel(this.text, {this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.barlowCondensed(
        color: color ?? AppColors.textMuted,
        fontSize: 10,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _HistoryItem extends StatelessWidget {
  final int level;
  final String date;

  const _HistoryItem({required this.level, required this.date});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: const Color(0xFF7C4DFF).withOpacity(0.15),
              border:
                  Border.all(color: const Color(0xFF7C4DFF).withOpacity(0.5)),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text('⚡', style: TextStyle(fontSize: 12)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Reached Level $level',
              style: GoogleFonts.barlowCondensed(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            date,
            style: GoogleFonts.barlowCondensed(
              color: AppColors.textMuted,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _BarChart extends StatelessWidget {
  const _BarChart();

  final List<int> data = const [3, 4, 2, 5, 3, 4, 1];
  final List<String> days = const [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun'
  ];
  final int maxV = 6;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(data.length, (i) {
          final isToday = i == data.length - 1;
          final pct = data[i] / maxV;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '${data[i]}',
                    style: GoogleFonts.orbitron(
                      color: AppColors.textPrimary,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOutCubic,
                    height: (120 - 30) * pct, // Leave room for text
                    decoration: BoxDecoration(
                      color: isToday
                          ? AppColors.accent
                          : const Color(0xFF7C4DFF).withOpacity(0.6),
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(5)),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    days[i],
                    style: GoogleFonts.barlowCondensed(
                      color: AppColors.textMuted,
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

// Custom Painter to mimic the HTML Canvas Line Chart
class _LineChartPainter extends CustomPainter {
  final List<double> data = const [180, 220, 290, 260, 350, 420, 310];
  final double maxV = 500;
  final double minV = 0;

  @override
  void paint(Canvas canvas, Size size) {
    const double padL = 8, padR = 8, padT = 10, padB = 10;
    final double cW = size.width - padL - padR;
    final double cH = size.height - padT - padB;

    List<Offset> pts = [];
    for (int i = 0; i < data.length; i++) {
      double x = padL + (i / (data.length - 1)) * cW;
      double y = padT + (1 - ((data[i] - minV) / (maxV - minV))) * cH;
      pts.add(Offset(x, y));
    }

    final fillPath = Path();
    fillPath.moveTo(pts.first.dx, pts.first.dy);

    for (int i = 1; i < pts.length; i++) {
      double cx = (pts[i - 1].dx + pts[i].dx) / 2;
      fillPath.cubicTo(cx, pts[i - 1].dy, cx, pts[i].dy, pts[i].dx, pts[i].dy);
    }

    // Close path for gradient fill
    fillPath.lineTo(pts.last.dx, padT + cH);
    fillPath.lineTo(pts.first.dx, padT + cH);
    fillPath.close();

    final fillPaint = Paint()
      ..shader = ui.Gradient.linear(
        const Offset(0, padT),
        Offset(0, padT + cH),
        [
          const Color(0xFF7C4DFF).withOpacity(0.35),
          const Color(0xFF7C4DFF).withOpacity(0.0)
        ],
      );
    canvas.drawPath(fillPath, fillPaint);

    final linePath = Path();
    linePath.moveTo(pts.first.dx, pts.first.dy);
    for (int i = 1; i < pts.length; i++) {
      double cx = (pts[i - 1].dx + pts[i].dx) / 2;
      linePath.cubicTo(cx, pts[i - 1].dy, cx, pts[i].dy, pts[i].dx, pts[i].dy);
    }

    final linePaint = Paint()
      ..color = const Color(0xFF7C4DFF)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(linePath, linePaint);

    // Draw dots
    for (int i = 0; i < pts.length; i++) {
      final isLast = i == pts.length - 1;
      final dotPaint = Paint()
        ..color = isLast ? AppColors.accent : const Color(0xFF7C4DFF);
      final borderPaint = Paint()
        ..color = AppColors.background
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke;

      canvas.drawCircle(pts[i], 4, dotPaint);
      canvas.drawCircle(pts[i], 4, borderPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
