import 'package:flutter/material.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:supercharged/supercharged.dart';

class FadeAnimation extends StatelessWidget {
  final double delay;
  final Widget child;
  final String translate;

  const FadeAnimation({
    super.key,
    required this.delay,
    required this.child,
    this.translate = "translateY",
  });

  // final tween = MoveTween()..tween("opacity" , 0.0.tweenTo(1.0) , duration: 500.milliseconds )..
  // tween("translateX" , 120.tweenTo(0.0) , duration : 500.milliSeconds )

  @override
  Widget build(BuildContext context) {
    final tween = MovieTween()
      ..tween('opacity', 0.0.tweenTo(1.0), duration: 500.milliseconds)
      ..tween(translate, 120.0.tweenTo(0.0),
          duration: 500.milliseconds, curve: Curves.easeOut);

    return PlayAnimationBuilder<Movie>(
      delay: Duration(milliseconds: (500 * delay).round()),
      duration: tween.duration,
      tween: tween,
      builder: (context, animation, child) {
        return Opacity(
          opacity: animation.get('opacity'),
          child: Transform.translate(
            offset: translate == "translateX"
                ? Offset(animation.get(translate), 0)
                : Offset(0, animation.get(translate)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

