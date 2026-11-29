import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() 
{
  //to visualize layout
  debugPaintSizeEnabled = true;
  runApp(const PracticeLayoutApp());
}

class PracticeLayoutApp extends StatelessWidget 
{
  const PracticeLayoutApp({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return MaterialApp(debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Layout Inspection #1')),
        body: Center(
          child: Container(
            width: 300,
            padding: const EdgeInsets.all(16),
            color: Colors.grey.shade200,
            child: Row(
              children: const [
               Icon(Icons.notifications, size: 32, color: Colors.blue),
                SizedBox(width: 12),
                //try removing expanded and debug the app
                Expanded(
                  child: Text(
                      'You have a new system update ready to install now.',
                      style: TextStyle(fontSize: 16),
                    ),
                ),
                
                Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
