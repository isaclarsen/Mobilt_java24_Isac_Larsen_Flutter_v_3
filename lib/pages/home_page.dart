import 'package:flutter/material.dart';

import 'details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _textController = TextEditingController();
  bool _isSwitched = false;
  double _sliderValue = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hem')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Bild från assets
                Image.asset(
                  'lib/assets/images/logo.png',
                  height: 120,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 24),

                // Textfält
                TextFormField(
                  controller: _textController,
                  decoration: const InputDecoration(
                    labelText: 'Skriv ditt namn',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 24),

                // Switch
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Gillar du Android?"),
                    Switch(
                      value: _isSwitched,
                      onChanged: (val) {
                        setState(() {
                          _isSwitched = val;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Slider
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Välj nivå"),
                    Slider(
                      value: _sliderValue,
                      min: 0,
                      max: 1,
                      divisions: 10,
                      onChanged: (val) {
                        setState(() {
                          _sliderValue = val;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Navigerings-knapp
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailsPage(
                          name: _textController.text,
                          isSwitched: _isSwitched,
                          sliderValue: _sliderValue,
                        ),
                      ),
                    );
                  },
                  child: const Text("Gå till nästa sida"),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
