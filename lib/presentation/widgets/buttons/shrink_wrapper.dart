import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// Кнопка с визульным эффектом нажания (отдаления/возвращения)
class ShrinkWrapper extends HookWidget {
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Widget child;

  const ShrinkWrapper({super.key, this.onTap, this.onLongPress, required this.child});

  @override
  Widget build(BuildContext context) {
    const defaultScale = 1.0;
    const pressedScale = 0.95;
    const duration = Duration(milliseconds: 150);
    const delay = Duration(milliseconds: 50);

    final controller = useAnimationController(duration: duration, keys: [duration]);
    final scaleAnimation = useMemoized(
      () => Tween<double>(begin: defaultScale, end: pressedScale).animate(
        CurvedAnimation(
          parent: controller,
          curve: Curves.easeOutBack,
          reverseCurve: Curves.easeInBack,
        ),
      ),
      [pressedScale],
    );

    final onReverse = useCallback(() {
      Future.delayed(delay).then((value) => controller.reverse());
    }, [delay]);

    return GestureDetector(
      onTapDown: (_) => controller.forward(),
      onTapUp: (_) => onReverse(),
      onTapCancel: onReverse,
      onTap: onTap,
      onLongPress: onLongPress,
      child: ScaleTransition(scale: scaleAnimation, child: child),
    );
  }
}
