import 'package:flutter/material.dart';

class BuilderDemo extends StatefulWidget {
  const BuilderDemo({super.key});

  @override
  State<BuilderDemo> createState() => _BuilderDemoState();
}

class _BuilderDemoState extends State<BuilderDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(); // Вечное вращение
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Builder Optimization")),
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          // СТАТИЧНАЯ ЧАСТЬ (Child)
          child: Container(
            width: 200,
            height: 200,
            color: Colors.green,
            child: const Center(
              child: Text("Я не перерисовываюсь!", style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
          ),
          // ДИНАМИЧЕСКАЯ ЧАСТЬ (Builder)
          builder: (context, child) {
            return Transform.rotate(
              angle: _controller.value * 2.0 * 3.14159,
              child: child,
            );
          },
        ),
      ),
    );
  }
}