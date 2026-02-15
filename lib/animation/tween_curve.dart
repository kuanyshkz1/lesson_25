import 'package:flutter/material.dart';

class TweenCurve extends StatefulWidget {
  const TweenCurve({super.key});

  @override
  State<TweenCurve> createState() => _TweenCurveState();
}

class _TweenCurveState extends State<TweenCurve>
    with SingleTickerProviderStateMixin {
  
  late AnimationController _controller;
  late Animation<double> _sizeAnimation;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    // Добавляем "пружину"
    final curvedAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.bounceOut, 
    );

    // Настраиваем изменение размера
    _sizeAnimation = Tween<double>(begin: 100, end: 250).animate(curvedAnimation);

    // Настраиваем изменение цвета
    _colorAnimation = ColorTween(begin: Colors.blue, end: Colors.orange).animate(curvedAnimation);

    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tween & Curve")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: _sizeAnimation.value,
              height: _sizeAnimation.value,
              decoration: BoxDecoration(
                color: _colorAnimation.value,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(child: Icon(Icons.star, color: Colors.white, size: 50)),
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () {
                if (_controller.isCompleted) {
                  _controller.reverse();
                } else {
                  _controller.forward();
                }
              },
              child: const Text("Запустить 🚀"),
            ),
          ],
        ),
      ),
    );
  }
}