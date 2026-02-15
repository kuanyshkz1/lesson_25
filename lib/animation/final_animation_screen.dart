import 'package:flutter/material.dart';

class FinalAnimationScreen extends StatefulWidget {
  const FinalAnimationScreen({super.key});

  @override
  State<FinalAnimationScreen> createState() => _FinalAnimationScreenState();
}

class _FinalAnimationScreenState extends State<FinalAnimationScreen>
    with SingleTickerProviderStateMixin {
  
  late AnimationController _controller;

  late Animation<double> _scaleAnimation;
  late Animation<double> _moveAnimation;  

  @override
  void initState() {
    super.initState();


    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    
    final curve = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutBack, 
    );


    _scaleAnimation = Tween<double>(begin: 1.0, end: 3.0).animate(curve);

   
    _moveAnimation = Tween<double>(begin: 0, end: -200).animate(curve);
  }

  @override
  void dispose() {
    _controller.dispose(); // Не забываем выключать!
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[50], // Небо
      appBar: AppBar(title: const Text("Финалка: Запуск Ракеты 🚀")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
  
          Expanded(
            child: Center(
            
              child: AnimatedBuilder(
                animation: _controller,
                
             
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Colors.orange.withOpacity(0.5), blurRadius: 20, spreadRadius: 5)
                    ],
                  ),
                  child: const Icon(Icons.rocket_launch, size: 50, color: Colors.white),
                ),

                
                builder: (context, child) {
                  return Transform.translate(
                
                    offset: Offset(0, _moveAnimation.value), 
                    child: Transform.scale(
                   
                      scale: _scaleAnimation.value,
                      child: child, 
                    ),
                  );
                },
              ),
            ),
          ),

      
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
              
                ElevatedButton.icon(
                  onPressed: () => _controller.forward(),
                  icon: const Icon(Icons.flight_takeoff),
                  label: const Text("Пуск"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                ),
                
        
                ElevatedButton.icon(
                  onPressed: () => _controller.reverse(),
                  icon: const Icon(Icons.flight_land),
                  label: const Text("Назад"),
                ),

                
                IconButton(
                  onPressed: () => _controller.stop(),
                  icon: const Icon(Icons.pause_circle_filled, size: 40, color: Colors.red),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}