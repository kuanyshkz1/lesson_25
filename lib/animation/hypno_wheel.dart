import 'package:flutter/material.dart';

class HypnoWheel extends StatefulWidget {
  const HypnoWheel({super.key});

  @override
  State<HypnoWheel> createState() => _HypnoWheelState();
}

// 1. ВАЖНО: Добавляем "Батарейку" (Mixin)
// SingleTickerProviderStateMixin дает анимации доступ к часам телефона,
// чтобы она знала, когда обновлять кадр (60 раз в секунду).
class _HypnoWheelState extends State<HypnoWheel> with SingleTickerProviderStateMixin {
  
  // 2. ПУЛЬТ УПРАВЛЕНИЯ (Controller)
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // Вставляем батарейки в пульт
    _controller = AnimationController(
      vsync: this, // Подключаем к экрану
      duration: const Duration(seconds: 2), // Один полный оборот за 2 секунды
    );
  }

  @override
  void dispose() {
    // 3. ОЧЕНЬ ВАЖНО: Выключаем пульт!
    // Если этого не сделать, анимация будет работать в фоне и "жрать" батарею телефона,
    // даже когда ты закроешь этот экран.
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Явный Контроль 🎮')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // RotationTransition - это виджет, который слушает Пульт
            RotationTransition(
              turns: _controller, // Подключаем контроллер
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.purple, Colors.orange, Colors.blue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(blurRadius: 20, color: Colors.black26)],
                ),
                child: const Center(
                  child: Icon(Icons.emergency, size: 80, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 50),
            
            // КНОПКИ УПРАВЛЕНИЯ
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _controller.repeat(), // Бесконечно
                  child: const Text("Старт 🚀"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _controller.stop(), // Пауза
                  child: const Text("Стоп ⏸️"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _controller.reverse(), // Назад
                  child: const Text("Назад ⏪"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}