import 'package:flutter/material.dart'; 
 
class MyApp extends StatelessWidget { 
  const MyApp({super.key}); 
 
  @override 
  Widget build(BuildContext context) { 
    return MaterialApp( 
      title: 'Praktikum Lanjut Flutter', 
      theme: ThemeData( 
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue), 
        useMaterial3: true, 
      ), 
      home: const HomePage(), 
    ); 
  } 
} 
 
class HomePage extends StatefulWidget { 
  const HomePage({super.key}); 
 
  @override 
  State<HomePage> createState() => _HomePageState(); 
} 
 
class _HomePageState extends State<HomePage> { 
  int counter = 0; 
  String nama = ''; 
  final TextEditingController controller = TextEditingController(); 
 
  void tambah() { 
    setState(() { 
      counter++; 
    }); 
  } 
 
  void kurang() { 
    setState(() { 
      counter--; 
    }); 
  } 
 
  void reset() { 
    setState(() { 
      counter = 0; 
    }); 
  } 
 
  void simpanNama() { 
    setState(() { 
      nama = controller.text; 
    }); 
  } 
 
  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 
      appBar: AppBar( 
        title: const Text("Praktikum Lanjut Flutter"), 
        centerTitle: true, 
      ), 
      body: Padding( 
        padding: const EdgeInsets.all(16), 
        child: Column( 
          children: [ 
            // INPUT NAMA 
            TextField( 
              controller: controller, 
              decoration: const InputDecoration( 
                labelText: "Masukkan Nama", 
                border: OutlineInputBorder(), 
              ), 
            ), 
            const SizedBox(height: 10), 
 
            ElevatedButton( 
              onPressed: simpanNama, 
              child: const Text("Simpan Nama"), 
            ), 
 
            const SizedBox(height: 20), 
 
            // CARD OUTPUT 
            Card( 
              elevation: 4, 
              child: Padding( 
                padding: const EdgeInsets.all(16), 
                child: Column( 
                  children: [ 
                    Text("Halo, $nama", style: const TextStyle(fontSize: 18)), 
                    const SizedBox(height: 10), 
                    Text( 
                      "Nilai Counter: $counter", 
                      style: const TextStyle( 
                        fontSize: 22, 
                        fontWeight: FontWeight.bold, 
                      ), 
                    ), 
                  ], 
                ), 
              ), 
            ), 
 
            const SizedBox(height: 30), 
 
            // TOMBOL 
            Row( 
              mainAxisAlignment: MainAxisAlignment.spaceEvenly, 
              children: [ 
                ElevatedButton(onPressed: tambah, child: const Text("+")), 
                ElevatedButton(onPressed: kurang, child: const Text("-")), 
                ElevatedButton(onPressed: reset, child: const Text("Reset")), 
              ], 
            ), 
          ], 
        ), 
      ), 
    ); 
  } 
} 
