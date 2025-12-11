import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Native & Camera Demo',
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
  static const platform = MethodChannel('com.example/native');
  String _nativeMessage = 'Waiting for native...';
  File? _image;

  Future<void> _getNativeMessage() async {
    try {
      final String result = await platform.invokeMethod('getMessage');
      setState(() {
        _nativeMessage = result;
      });
    } on PlatformException catch (e) {
      setState(() {
        _nativeMessage = "Failed: '${e.message}'.";
      });
    }
  }

  Future<void> _takePhoto() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Native & Camera Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: _getNativeMessage,
              child: const Text('Get Native Message'),
            ),
            const SizedBox(height: 10),
            Text(_nativeMessage, style: const TextStyle(fontSize: 18)),
            const Divider(height: 30),
            ElevatedButton(
              onPressed: _takePhoto,
              child: const Text('Take Photo'),
            ),
            const SizedBox(height: 10),
            _image != null
                ? Image.file(_image!, height: 300)
                : const Text('No image taken'),
          ],
        ),
      ),
    );
  }
}
