import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/simulation_data.dart';
import '../utils/financial_calculator.dart';

class ResultSection extends StatelessWidget {
  final SimulationData? data;

  const ResultSection({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    if (data == null) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.analytics_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('Masukkan data untuk melihat hasil simulasi', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    final currencyFormat = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    final numberFormat = NumberFormat.decimalPattern('id_ID');

    double netProfit = FinancialCalculator.calculateNetProfitPerMonth(data!);
    double bepUnit = FinancialCalculator.calculateBEPInUnits(data!);
    double roi = FinancialCalculator.calculateROI(data!);
    double payback = FinancialCalculator.calculatePaybackPeriod(data!);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildVintageCard(
          context,
          child: Column(
            children: [
              Text('ESTIMATED NET PROFIT', style: Theme.of(context).textTheme.labelLarge?.copyWith(letterSpacing: 2)),
              const SizedBox(height: 8),
              Text(
                currencyFormat.format(netProfit),
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: netProfit >= 0 ? const Color(0xFF2E7D32) : const Color(0xFFC62828),
                ),
              ),
              const Divider(height: 32, thickness: 1),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                   _buildMiniStat(context, 'Margin', '${FinancialCalculator.calculateProfitMargin(data!).toStringAsFixed(1)}%'),
                   _buildMiniStat(context, 'ROI/Year', '${roi.toStringAsFixed(1)}%'),
                   _buildMiniStat(context, 'Payback', payback.isInfinite ? '>5Yr' : '${payback.toStringAsFixed(1)} Mo'),
                ],
              )
            ],
          ),
        ),

        const SizedBox(height: 16),
        
        Row(
          children: [
             Expanded(
               child: _buildVintageCard(
                 context, 
                 color: Theme.of(context).colorScheme.secondary,
                 textColor: Theme.of(context).colorScheme.primary,
                 child: Column(
                   children: [
                     const Icon(Icons.scale, size: 28),
                     const SizedBox(height: 8),
                     const Text('BREAK EVEN (UNIT)'),
                     Text(
                       bepUnit.isInfinite ? '∞' : '${numberFormat.format(bepUnit)} kg', 
                       style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)
                     ),
                   ],
                 ),
               ),
             ),
             const SizedBox(width: 16),
             Expanded(
               child: _buildVintageCard(
                 context,
                 child: Column(
                   children: [
                     const Icon(Icons.attach_money, size: 28),
                     const SizedBox(height: 8),
                     const Text('BEP (RUPIAH)'),
                      FittedBox(
                        child: Text(
                         currencyFormat.format(FinancialCalculator.calculateBEPInRupiah(data!)), 
                         style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)
                        ),
                      ),
                   ],
                 ),
               ),
             ),
          ],
        ),

        const SizedBox(height: 24),
        Text('OPERATIONAL COST BREAKDOWN', 
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(letterSpacing: 1.5, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 250,
          child: _buildCostPieChart(data!),
        ),
      ],
    );
  }

  Widget _buildVintageCard(BuildContext context, {required Widget child, Color? color, Color? textColor}) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: color ?? Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0D5C1), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: DefaultTextStyle(
        style: TextStyle(color: textColor ?? Theme.of(context).primaryColor, fontFamily: 'Lato'),
        child: child,
      ),
    );
  }

  Widget _buildMiniStat(BuildContext context, String label, String value) {
    return Column(
      children: [
        Text(label.toUpperCase(), style: const TextStyle(fontSize: 10, letterSpacing: 1, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
      ],
    );
  }

  Widget _buildCostPieChart(SimulationData data) {
    double rawMaterialTotal = data.rawMaterialPricePerKg * data.targetProduction;
    double labor = data.laborCost;
    double energy = data.energyCost;
    double packagingTotal = data.packagingCostPerUnit * data.targetProduction;

    double total = rawMaterialTotal + labor + energy + packagingTotal;
    if (total == 0) return const Center(child: Text('Belum ada data biaya'));

    return PieChart(
      PieChartData(
        sections: [
          PieChartSectionData(
            value: rawMaterialTotal,
            title: '${(rawMaterialTotal / total * 100).toStringAsFixed(0)}%',
            color: Colors.brown,
            radius: 50,
            titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          PieChartSectionData(
            value: labor,
            title: '${(labor / total * 100).toStringAsFixed(0)}%',
            color: Colors.blue,
            radius: 50,
            titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          PieChartSectionData(
            value: energy,
            title: '${(energy / total * 100).toStringAsFixed(0)}%',
            color: Colors.orange,
            radius: 50,
            titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          PieChartSectionData(
            value: packagingTotal,
            title: '${(packagingTotal / total * 100).toStringAsFixed(0)}%',
            color: Colors.green,
            radius: 50,
            titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ],
        sectionsSpace: 2,
        centerSpaceRadius: 40,
      ),
    );
  }
}
