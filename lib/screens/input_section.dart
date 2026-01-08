import 'package:flutter/material.dart';
import '../models/simulation_data.dart';

class InputSection extends StatefulWidget {
  final Function(SimulationData) onDataChanged;

  const InputSection({super.key, required this.onDataChanged});

  @override
  State<InputSection> createState() => _InputSectionState();
}

class _InputSectionState extends State<InputSection> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers with Default Values for "Roastery Kopi"
  final _machinePriceController = TextEditingController(text: '25000000'); // Mesin Roasting 3kg + Grinder
  final _renovationCostController = TextEditingController(text: '10000000'); // Renovasi Area
  final _licensingCostController = TextEditingController(text: '2000000'); // PIRT/NIB
  
  final _rawMaterialController = TextEditingController(text: '60000'); // Green Bean (Avg)
  final _laborCostController = TextEditingController(text: '3500000'); // 1 Pegawai
  final _energyCostController = TextEditingController(text: '1000000'); // Gas & Listrik
  final _packagingCostController = TextEditingController(text: '3000'); // Pouch/Sticker
  
  final _targetProductionController = TextEditingController(text: '100'); // 100 kg/bulan
  final _sellingPriceController = TextEditingController(text: '120000'); // Jual Roastbean/Bubuk

  double _sliderProduction = 100;

  @override
  void initState() {
    super.initState();
    // Calculate initial state
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateSimulationData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildStyledCard(
            title: 'CAPEX (Investment)',
            icon: Icons.storefront,
            children: [
              _buildTextField(_machinePriceController, 'Mesin (Roaster & Grinder)'),
              _buildTextField(_renovationCostController, 'Renovasi & Interior'),
              _buildTextField(_licensingCostController, 'Legalitas & Izin'),
            ],
          ),
          
          _buildStyledCard(
            title: 'OPEX (Operational)',
            icon: Icons.settings_applications,
            children: [
              _buildTextField(_rawMaterialController, 'Green Bean / kg'),
              _buildTextField(_packagingCostController, 'Kemasan / pcs'),
              const Divider(height: 24, thickness: 1),
              _buildTextField(_laborCostController, 'Gaji Pegawai / Bulan'),
              _buildTextField(_energyCostController, 'Listrik & Gas / Bulan'),
            ],
          ),

          _buildStyledCard(
            title: 'Production Target',
            icon: Icons.trending_up,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Kapasitas Produksi', style: Theme.of(context).textTheme.bodyLarge),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_sliderProduction.round()} kg',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Slider(
                value: _sliderProduction,
                min: 0,
                max: 1000,
                divisions: 100,
                onChanged: (double value) {
                  setState(() {
                    _sliderProduction = value;
                    _targetProductionController.text = value.round().toString();
                  });
                  _updateSimulationData();
                },
              ),
              const SizedBox(height: 12),
              _buildTextField(_targetProductionController, 'Input Manual (kg)', onChanged: (val) {
                 if (val.isNotEmpty) {
                   double? parsed = double.tryParse(val);
                   if (parsed != null && parsed <= 1000) {
                     setState(() {
                       _sliderProduction = parsed;
                     });
                   }
                 }
              }),
              _buildTextField(_sellingPriceController, 'Harga Jual / kg'),
            ],
          ),

          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: _updateSimulationData,
            icon: const Icon(Icons.calculate),
            label: const Text('UPDATE SIMULATION'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.secondary,
              foregroundColor: Theme.of(context).colorScheme.primary, // Contrast text
              padding: const EdgeInsets.symmetric(vertical: 18),
              textStyle: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
              elevation: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStyledCard({required String title, required IconData icon, required List<Widget> children}) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).colorScheme.secondary),
                const SizedBox(width: 12),
                Text(
                  title.toUpperCase(),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, {Function(String)? onChanged}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        onChanged: (val) {
          if (onChanged != null) onChanged(val);
          _updateSimulationData();
        },
        style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          labelText: label,
          prefixText: 'Rp ',
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
      ),
    );
  }

  void _updateSimulationData() {
    final data = SimulationData(
      machinePrice: double.tryParse(_machinePriceController.text) ?? 0,
      renovationCost: double.tryParse(_renovationCostController.text) ?? 0,
      licensingCost: double.tryParse(_licensingCostController.text) ?? 0,
      rawMaterialPricePerKg: double.tryParse(_rawMaterialController.text) ?? 0,
      laborCost: double.tryParse(_laborCostController.text) ?? 0,
      energyCost: double.tryParse(_energyCostController.text) ?? 0,
      packagingCostPerUnit: double.tryParse(_packagingCostController.text) ?? 0,
      targetProduction: double.tryParse(_targetProductionController.text) ?? 0,
      sellingPricePerKg: double.tryParse(_sellingPriceController.text) ?? 0,
    );
    widget.onDataChanged(data);
  }
}
