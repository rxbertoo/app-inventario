import 'package:flutter/material.dart';

class AnimatedButton extends StatefulWidget {
  const AnimatedButton({
    super.key,
    this.colorDarken,
    required this.widget,
    required this.width,
    required this.height,
    required this.decoration,
    required this.onPressed,
  });

  final Function onPressed;
  final BoxDecoration decoration;
  final Widget widget;
  final double width;
  final double height;
  final bool? colorDarken;

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  double _scale = 0.0;

  @override
  Widget build(BuildContext context) {
    Color currentColor = widget.decoration.color!;
    if (_scale == 1.0 && widget.colorDarken! ?? false) {
      currentColor = currentColor.darken(0.08);
    }

    return GestureDetector(
      onTap: () => widget.onPressed(),
      onTapDown: (_) {
        setState(() {
          _scale = 1.0;
        });
      },
      onTapUp: (_) {
        setState(() {
          _scale = 0.0;
        });
      },
      onTapCancel: () {
        setState(() {
          _scale = 0.0;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        padding: EdgeInsets.all(_scale * 1),
        decoration: BoxDecoration(
          color: currentColor,
          borderRadius: widget.decoration.borderRadius,
          boxShadow: widget.decoration.boxShadow,
        ),
        child: SizedBox(
          width: widget.width,
          height: widget.height,
          child: Center(child: widget.widget),
        ),
      ),
    );
  }
}

extension ColorExtension on Color {
  Color darken([double amount = .1]) {
    assert(amount >= 0 && amount <= 1, 'El valor debe estar entre 0 y 1');
    final hsl = HSLColor.fromColor(this);
    final darkened =
        hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return darkened.toColor();
  }
}
