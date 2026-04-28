import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../data/apis/api_methods/auth_service.dart';
import '../../../data/apis/api_models/reading_detail_model.dart';

// ─── Colors matching DreamsView aesthetic ───────────────────────────────────
const _bg         = Color(0xFFFFFBED);
const _primary    = Color(0xFFBD00DA);
const _purple     = Color(0xFF9810FA);
const _darkText   = Color(0xFF181C2E);
const _grey       = Color(0xFF8E8E93);
const _cardBg     = Color(0xFFFFFFFF);
const _borderColor = Color(0xFFF0F0F0);
const _icBackBg   = Color(0xFFEDF1F5);
const _activeColor = Color(0xFFE9E9E9);

// ─── Reading Detail View ─────────────────────────────────────────────────────
class ReadingDetailView extends StatefulWidget {
  final int readingId;

  const ReadingDetailView({super.key, required this.readingId});

  @override
  State<ReadingDetailView> createState() => _ReadingDetailViewState();
}

class _ReadingDetailViewState extends State<ReadingDetailView> {
  final _authService = AuthService();

  bool _isLoading = true;
  String _errorMessage = '';
  ReadingDetail? _reading;

  @override
  void initState() {
    super.initState();
    _fetchDetail();
  }

  Future<void> _fetchDetail() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });
    try {
      final result = await _authService.getReadingDetail(widget.readingId);
      setState(() {
        _reading = result.reading;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          const Positioned.fill(child: _DecorativeBackground()),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(child: _buildBody()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: _icBackBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _activeColor),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: _darkText, size: 18),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                _reading?.readingType ?? 'Reading',
                style: const TextStyle(
                  color: _darkText,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 42),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) return _buildShimmer();
    if (_errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFF383C).withOpacity(0.07),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: const Color(0xFFFF383C).withOpacity(0.25)),
              ),
              child: const Icon(Icons.error_outline,
                  color: Color(0xFFFF383C), size: 32),
            ),
            const SizedBox(height: 16),
            const Text('Failed to load reading',
                style: TextStyle(
                    color: _darkText,
                    fontSize: 16,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _fetchDetail,
              child: const Text('Retry',
                  style: TextStyle(color: _primary)),
            ),
          ],
        ),
      );
    }
    if (_reading == null) return const SizedBox.shrink();

    return RefreshIndicator(
      color: _primary,
      onRefresh: _fetchDetail,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroIcon(),
            const SizedBox(height: 20),
            _buildQuestionCard(),
            const SizedBox(height: 16),
            _buildResultCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroIcon() {
    final emoji = _emojiForType(_reading!.readingType);
    return Center(
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 86,
                height: 86,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _primary.withOpacity(0.1),
                ),
              ),
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [_primary, _purple],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _primary.withOpacity(0.35),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(emoji,
                      style: const TextStyle(fontSize: 32)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _reading!.readingType,
            style: const TextStyle(
              color: _darkText,
              fontSize: 20,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _formatDate(_reading!.createdAt),
            style: TextStyle(color: _grey, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _primary.withOpacity(0.07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _primary.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.help_outline_rounded,
                color: _primary, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Your Question',
                    style: TextStyle(
                        color: _primary,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5)),
                const SizedBox(height: 4),
                Text(
                  _reading!.question,
                  style: const TextStyle(
                      color: _darkText,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard() {
    final text = _reading!.result;
    final wc = text.trim().split(RegExp(r'\s+')).length;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: _cardBg,
        border: Border.all(color: _borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
              color: _primary.withOpacity(0.1),
              blurRadius: 30,
              offset: const Offset(0, 10)),
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card header
          Container(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(23),
                topRight: Radius.circular(23),
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  _primary.withOpacity(0.08),
                  _purple.withOpacity(0.05)
                ],
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.auto_awesome,
                      color: _primary, size: 18),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text('Your Reading',
                      style: TextStyle(
                          color: _darkText,
                          fontSize: 15,
                          fontWeight: FontWeight.w700)),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: _primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border:
                        Border.all(color: _primary.withOpacity(0.25)),
                  ),
                  child: Text('$wc words',
                      style: const TextStyle(
                          color: _primary,
                          fontSize: 11,
                          fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),

          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
                Colors.transparent,
                _primary.withOpacity(0.3),
                Colors.transparent,
              ]),
            ),
          ),

          // Formatted result text
          Padding(
            padding: const EdgeInsets.all(20),
            child: _buildFormattedText(text),
          ),
        ],
      ),
    );
  }

  Widget _buildFormattedText(String text) {
    final cleaned = text.replaceAllMapped(
      RegExp(r'\*\*(.+?)\*\*'),
      (m) => m.group(1) ?? '',
    );
    final paragraphs =
        cleaned.split('\n\n').where((p) => p.trim().isNotEmpty).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: paragraphs.asMap().entries.map((entry) {
        final paragraph = entry.value.trim();
        final isHeading = paragraph.length < 60 &&
            !paragraph.contains('.') &&
            entry.key > 0;

        if (isHeading) {
          return Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 6),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: _primary.withOpacity(0.15)),
              ),
              child: Text(paragraph,
                  style: const TextStyle(
                    color: _primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  )),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Text(
            paragraph,
            style: TextStyle(
              color: entry.key == 0
                  ? _darkText
                  : _darkText.withOpacity(0.75),
              fontSize: entry.key == 0 ? 15.5 : 14.5,
              height: 1.7,
              fontWeight: entry.key == 0 ? FontWeight.w500 : FontWeight.w400,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildShimmer() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Column(
          children: [
            Container(
              height: 160,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20)),
            ),
            const SizedBox(height: 16),
            Container(
              height: 80,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16)),
            ),
            const SizedBox(height: 16),
            Container(
              height: 400,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24)),
            ),
          ],
        ),
      ),
    );
  }

  String _emojiForType(String type) {
    final t = type.toLowerCase();
    if (t.contains('tarot')) return '🔮';
    if (t.contains('coffee')) return '☕';
    if (t.contains('katina') || t.contains('crystal')) return '🌀';
    if (t.contains('dream')) return '🌙';
    return '✨';
  }

  String _formatDate(String iso) {
    try {
      final dt = DateTime.parse(iso);
      const months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ];
      final h = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
      final period = dt.hour >= 12 ? 'PM' : 'AM';
      final min = dt.minute.toString().padLeft(2, '0');
      return '${months[dt.month - 1]} ${dt.day}, ${dt.year}  $h:$min $period';
    } catch (_) {
      return iso;
    }
  }
}

// ─── Decorative animated background (matches DreamsView) ─────────────────────
class _DecorativeBackground extends StatelessWidget {
  const _DecorativeBackground();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _BgPainter());
  }
}

class _BgPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    paint.color = const Color(0xFFBD00DA).withOpacity(0.04);
    canvas.drawCircle(Offset(size.width * 0.85, size.height * 0.12),
        size.width * 0.35, paint);
    paint.color = const Color(0xFF9810FA).withOpacity(0.03);
    canvas.drawCircle(Offset(size.width * 0.1, size.height * 0.6),
        size.width * 0.45, paint);
    paint.color = const Color(0xFFBD00DA).withOpacity(0.025);
    canvas.drawCircle(Offset(size.width * 0.7, size.height * 0.85),
        size.width * 0.28, paint);

    final starPaint = Paint()..color = const Color(0xFFBD00DA).withOpacity(0.12);
    final stars = [
      [0.15 * size.width, 0.08 * size.height, 3.0],
      [0.9 * size.width, 0.3 * size.height, 2.5],
      [0.05 * size.width, 0.45 * size.height, 2.0],
      [0.8 * size.width, 0.7 * size.height, 3.5],
      [0.3 * size.width, 0.9 * size.height, 2.0],
    ];
    for (final s in stars) {
      canvas.drawCircle(Offset(s[0], s[1]), s[2], starPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
