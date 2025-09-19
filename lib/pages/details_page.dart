import 'package:flutter/material.dart';

class DetailsPage extends StatelessWidget {
  final String name;
  final bool isSwitched;
  final double sliderValue;

  const DetailsPage({
    super.key,
    required this.name,
    required this.isSwitched,
    required this.sliderValue,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detaljer')),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                //bild
                Image.asset(
                  'lib/assets/images/logo.png',
                  height: 120,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 24),

                // Visa namn
                Text(
                  'Hej $name!',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                // Visa switch-status
                Text(isSwitched ? "Du gillar Android!" : "Du gillar inte Android!"),
                const SizedBox(height: 16),

                // Visa slider-värdet
                Text("Vald nivå: ${(sliderValue * 100).round()}%"),
                const SizedBox(height: 24),

                // Tillbaka-knapp
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Tillbaka till start'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
