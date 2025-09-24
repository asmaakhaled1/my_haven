import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class BurnAnimation extends StatefulWidget {
  const BurnAnimation({Key? key}) : super(key: key);

  @override
  _BurnAnimationState createState() => _BurnAnimationState();
}

class _BurnAnimationState extends State<BurnAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _scaleAnimation = Tween<double>(
      begin: 0.2,
      end: 3,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _controller.forward();
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Center(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            alignment: Alignment.center,
            child: SizedBox(
              height: size.height,
              width: size.width,
              child: Lottie.asset(
                'assets/animations/flamefire.json',
                height: size.height,
                width: size.width,
                fit: BoxFit.cover,
                repeat: false,
              ),
            ),
          );
        },
      ),
    );
  }
}
