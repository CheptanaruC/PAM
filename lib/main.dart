import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const AngleConverterApp());
}

class AngleConverterApp extends StatelessWidget {
  const AngleConverterApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Convertor Unghiuri',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const AngleConverterScreen(),
    );
  }
}

class AngleConverterScreen extends StatefulWidget {
  const AngleConverterScreen({Key? key}) : super(key: key);

  @override
  State<AngleConverterScreen> createState() => _AngleConverterScreenState();
}

class _AngleConverterScreenState extends State<AngleConverterScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isDegreesToRadians = true; // true = Grade->Radiani, false = Radiani->Grade
  String _result = '';

  void _convertAngle() {
    final input = _controller.text.trim();

    if (input.isEmpty) {
      setState(() {
        _result = 'Introduceți o valoare!';
      });
      return;
    }

    final value = double.tryParse(input);

    if (value == null) {
      setState(() {
        _result = 'Valoare invalidă!';
      });
      return;
    }

    double converted;
    String unit;

    if (_isDegreesToRadians) {
      // Grade -> Radiani
      converted = value * pi / 180;
      unit = 'radiani';
    } else {
      // Radiani -> Grade
      converted = value * 180 / pi;
      unit = 'grade';
    }

    setState(() {
      _result = '${converted.toStringAsFixed(6)} $unit';
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Convertor Unghiuri'),
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Ilustrație decorativă
            Icon(
              Icons.architecture,
              size: 80,
              color: Colors.blue.shade300,
            ),
            const SizedBox(height: 32),

            // Input TextField
            TextField(
              controller: _controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Introduceți valoarea',
                hintText: _isDegreesToRadians ? 'ex: 90' : 'ex: 1.5708',
                prefixIcon: const Icon(Icons.edit),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
            ),
            const SizedBox(height: 24),

            // Card pentru alegerea tipului de conversie
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Tip conversie:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Switch pentru alegerea conversiei
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Grade → Radiani',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: _isDegreesToRadians
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: _isDegreesToRadians
                                ? Colors.blue
                                : Colors.grey,
                          ),
                        ),
                        Switch(
                          value: !_isDegreesToRadians,
                          onChanged: (value) {
                            setState(() {
                              _isDegreesToRadians = !value;
                              _result = '';
                            });
                          },
                        ),
                        Text(
                          'Radiani → Grade',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: !_isDegreesToRadians
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: !_isDegreesToRadians
                                ? Colors.blue
                                : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Buton conversie
            ElevatedButton(
              onPressed: _convertAngle,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 3,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.calculate),
                  SizedBox(width: 8),
                  Text(
                    'CONVERTEȘTE',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Rezultat
            if (_result.isNotEmpty)
              Card(
                elevation: 4,
                color: Colors.blue.shade50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const Text(
                        'Rezultat:',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _result,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 24),

            // Informații utile
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, size: 20, color: Colors.amber),
                      SizedBox(width: 8),
                      Text(
                        'Informații utile:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text('• π radiani = 180°', style: TextStyle(fontSize: 13)),
                  Text('• 1 radian ≈ 57.2958°', style: TextStyle(fontSize: 13)),
                  Text('• 1° ≈ 0.0174533 radiani', style: TextStyle(fontSize: 13)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}