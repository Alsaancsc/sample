import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'shadows.dart';

class ShadowCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final Color color;

  const ShadowCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: color,
        borderRadius: borderRadiusLarge(),
        boxShadow: AppShadows.bigCard,
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

class PillButton extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;
  final VoidCallback? onPressed;
  final EdgeInsetsGeometry padding;

  const PillButton({
    super.key,
    required this.label,
    this.color = const Color(0xFFE7F8C6),
    this.textColor = const Color(0xFF1E1E1E),
    this.onPressed,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: borderRadiusPill(),
          boxShadow: AppShadows.pill,
        ),
        padding: padding,
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}

class TickChip extends StatelessWidget {
  final String label;
  final bool dotted;
  final EdgeInsetsGeometry padding;

  const TickChip({
    super.key,
    required this.label,
    this.dotted = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
  });

  @override
  Widget build(BuildContext context) {
    final Widget chip = Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: borderRadiusPill(),
        boxShadow: AppShadows.smallCard,
      ),
      padding: padding,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check, size: 16, color: Colors.black87),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );

    if (!dotted) return chip;

    return DottedBorder(
      borderType: BorderType.RRect,
      radius: const Radius.circular(24),
      dashPattern: const [6, 4],
      color: const Color(0xFFB5B5B5),
      padding: const EdgeInsets.all(0),
      child: chip,
    );
  }
}

class InfoPill extends StatelessWidget {
  final String title;
  final String value;
  const InfoPill({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: borderRadiusMedium(),
        boxShadow: AppShadows.smallCard,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
