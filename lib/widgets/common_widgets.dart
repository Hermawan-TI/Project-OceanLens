import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/theme_service.dart';

// OceanLens Logo
class OceanLensLogo extends StatelessWidget {
  final double fontSize;
  const OceanLensLogo({super.key, this.fontSize = 20});

  @override
  Widget build(BuildContext context) {
    // Listen to the theme so "Ocean" recolors (black ↔ white) instantly even
    // when this widget is used as a `const` instance in an AppBar title.
    return ValueListenableBuilder<bool>(
      valueListenable: ThemeController.isDark,
      builder: (context, _, __) => RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: 'Ocean',
              style: TextStyle(
                color: AppColors.black,
                fontWeight: FontWeight.bold,
                fontSize: fontSize,
              ),
            ),
            TextSpan(
              text: 'Lens',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: fontSize,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Checkered placeholder image
class CheckeredImage extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const CheckeredImage({
    super.key,
    this.width = double.infinity,
    this.height = 120,
    this.borderRadius = 8,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: width,
        height: height,
        color: Colors.grey[300],
        child: CustomPaint(
          painter: CheckeredPainter(),
        ),
      ),
    );
  }
}

class CheckeredPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    const squareSize = 16.0;
    for (double y = 0; y < size.height; y += squareSize) {
      for (double x = 0; x < size.width; x += squareSize) {
        final isEven = ((x / squareSize).floor() + (y / squareSize).floor()) % 2 == 0;
        paint.color = isEven ? Colors.grey[300]! : Colors.grey[400]!;
        canvas.drawRect(Rect.fromLTWH(x, y, squareSize, squareSize), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Static placeholder shown while a network image is loading or fails
class ImagePlaceholder extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;
  final bool loading;

  const ImagePlaceholder({
    super.key,
    this.width = double.infinity,
    this.height = 120,
    this.borderRadius = 8,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: width,
        height: height,
        color: Colors.grey[300],
        child: loading
            ? Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.grey[500],
            ),
          ),
        )
            : null,
      ),
    );
  }
}

// Sentiment bar
class SentimentBar extends StatelessWidget {
  final double positive;
  final double neutral;
  final double negative;
  final double height;

  const SentimentBar({
    super.key,
    required this.positive,
    required this.neutral,
    required this.negative,
    this.height = 8,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: Row(
        children: [
          Expanded(
            flex: (positive * 100).round(),
            child: Container(height: height, color: AppColors.positive),
          ),
          Expanded(
            flex: (neutral * 100).round(),
            child: Container(height: height, color: AppColors.neutral),
          ),
          Expanded(
            flex: (negative * 100).round(),
            child: Container(height: height, color: AppColors.negative),
          ),
        ],
      ),
    );
  }
}

// Tag chip
class TagChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final Color? bgColor;
  final Color? textColor;

  const TagChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
    this.bgColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: bgColor ?? (selected ? AppColors.black : AppColors.white),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.lightGrey),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: textColor ?? (selected ? AppColors.white : AppColors.black),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

// Bottom nav bar
class OceanBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const OceanBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.grey,
      type: BottomNavigationBarType.fixed,
      selectedFontSize: 11,
      unselectedFontSize: 11,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Beranda'),
        BottomNavigationBarItem(icon: Icon(Icons.article_outlined), label: 'Berita'),
        BottomNavigationBarItem(icon: Icon(Icons.grid_view_outlined), label: 'Topik'),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined), label: 'Analisis'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
      ],
    );
  }
}

// App bar with logo
Widget buildAppBar({List<Widget>? actions}) {
  return AppBar(
    backgroundColor: AppColors.white,
    elevation: 0,
    title: const OceanLensLogo(),
    actions: actions ??
        [
          IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        ],
  );
}
