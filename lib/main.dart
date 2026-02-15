import 'package:flutter/material.dart';

// Импортируем твои файлы из папки animation
import 'animation/controller_demo.dart';
import 'animation/tween_curve.dart';
import 'animation/builder_demo.dart';
import 'animation/final_animation_screen.dart'; // <--- Наша финалка

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,

    // 👇 Я раскомментировал последнюю строчку, чтобы запустить ракету:
    
    // home: ControllerDemo(),  // 1. Пример с цифрами
    // home: TweenCurve(),      // 2. Пример с цветом
    // home: BuilderDemo(),     // 3. Пример с оптимизацией
    home: FinalAnimationScreen(), // 4. ФИНАЛКА (Запуск ракеты) 🚀
  ));
}