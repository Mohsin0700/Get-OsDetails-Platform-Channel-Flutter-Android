import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Get your phone details',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Get your phone details'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  static const platform = MethodChannel('com.example.osdetails/osd');
  Map<String, dynamic> osDetails = {'title': 'Loading OS details...'};

  Future<Map<String, dynamic>> getOsDetails() async {
    try {
      final Map<String, dynamic> result =
          await platform.invokeMapMethod('getOsDetails') ?? {};
      osDetails = result;
      print(result);
      return result;
    } on PlatformException catch (e) {
      print("Failed to get OS details: '${e.message}'.");
      return {"error": e.message, 'title': 'Failed to get OS details'};
    }
  }

  @override
  void initState() {
    super.initState();
    getOsDetails();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            for (var entry in osDetails.entries)
              ListTile(
                leading: Text(
                  '${entry.key}:',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                title: Text('${entry.value}'),
              ),
          ],
        ),
      ),
    );
  }
}
