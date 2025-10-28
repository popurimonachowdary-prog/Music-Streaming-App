import 'package:flutter/material.dart';

class EqualizerScreen extends StatefulWidget {
  const EqualizerScreen({super.key});

  @override
  State<EqualizerScreen> createState() => _EqualizerScreenState();
}

class _EqualizerScreenState extends State<EqualizerScreen> {
  final List<double> _bands = [0, 0, 0, 0, 0];

  @override
  Widget build(BuildContext context) {
    const labels = ["60Hz", "250Hz", "1kHz", "4kHz", "16kHz"];
    return Scaffold(
      appBar: AppBar(title: const Text("Equalizer")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(
            _bands.length,
            (i) => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(labels[i]),
                RotatedBox(
                  quarterTurns: -1,
                  child: Slider(
                    value: _bands[i],
                    min: -12,
                    max: 12,
                    onChanged: (v) => setState(() => _bands[i] = v),
                  ),
                ),
                Text("${_bands[i].toStringAsFixed(1)} dB"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
