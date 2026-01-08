import 'package:flutter/material.dart';
import '../models/simulation_data.dart';
import 'input_section.dart';
import 'result_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  SimulationData? _currentData;

  void _onDataChanged(SimulationData data) {
    setState(() {
      _currentData = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Roastery Feasibility Calculator'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                _currentData = null;
                // TODO: Reset inputs
              });
            },
          )
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 800) {
            // Web/Tablet Layout (Side by Side)
            return Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(right: BorderSide(color: Colors.grey.shade300)),
                    ),
                    child: InputSection(onDataChanged: _onDataChanged),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: ResultSection(data: _currentData),
                ),
              ],
            );
          } else {
            // Mobile Layout (Tabs or Scroll)
            return DefaultTabController(
              length: 2,
              child: Column(
                children: [
                  const TabBar(
                    tabs: [
                      Tab(icon: Icon(Icons.input), text: 'Input Data'),
                      Tab(icon: Icon(Icons.analytics), text: 'Hasil Analisis'),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        InputSection(onDataChanged: _onDataChanged),
                        ResultSection(data: _currentData),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
