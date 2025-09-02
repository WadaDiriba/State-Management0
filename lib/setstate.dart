import 'package:flutter/material.dart';

class Setstate extends StatelessWidget {
  const Setstate({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
         home: Scaffold(
             body: CounterPage(),

         ),

    );

    
  }


}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return   MaterialApp(
      
       home: Scaffold(
         backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.cyan,
          title: const Text('Counter App'),
          centerTitle: true,
        ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Text('Count: $_count'),
            ElevatedButton(
              
              onPressed: () {
                setState(() {
                  _count++;
                });
              },
              child: Center(
                
                child: Text('Add',
                
                
                ),
                
              ),
            ),
          ],
        ),
      ),
      floatingActionButton:FloatingActionButton(
        
        backgroundColor: Colors.blueGrey,

        onPressed: () {

          setState(() {
            _count++;

          });
        },
        child: const Icon(Icons.add),
      ),
      ),
    );
  }
}

