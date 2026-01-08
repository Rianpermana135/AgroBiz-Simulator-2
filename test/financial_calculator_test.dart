import 'package:flutter_test/flutter_test.dart';
import 'package:agrobiz_simulator/models/simulation_data.dart';
import 'package:agrobiz_simulator/utils/financial_calculator.dart';

void main() {
  group('FinancialCalculator Tests', () {
    final testData = SimulationData(
      machinePrice: 50000000, // 50 Juta
      renovationCost: 10000000, // 10 Juta
      licensingCost: 5000000, // 5 Juta
      // Total CAPEX = 65 Juta
      
      rawMaterialPricePerKg: 50000, // 50rb
      packagingCostPerUnit: 2000, // 2rb
      // Variable Cost = 52rb
      
      laborCost: 3000000, // 3 Juta
      energyCost: 1000000, // 1 Juta
      // Fixed Cost = 4 Juta
      
      targetProduction: 100, // 100 kg
      sellingPricePerKg: 100000, // 100rb
    );

    test('Calculate Total CAPEX', () {
      expect(FinancialCalculator.calculateTotalCapex(testData), 65000000);
    });

    test('Calculate Variable Cost Per Unit', () {
      expect(FinancialCalculator.calculateVariableCostPerUnit(testData), 52000);
    });

    test('Calculate Total OPEX Per Month', () {
      // Variable: 52rb * 100 = 5.2jt
      // Fixed: 4jt
      // Total: 9.2jt
      expect(FinancialCalculator.calculateTotalOpexPerMonth(testData), 9200000);
    });

    test('Calculate Net Profit Per Month', () {
      // Revenue: 100rb * 100 = 10jt
      // OPEX: 9.2jt
      // Profit: 800rb
      expect(FinancialCalculator.calculateNetProfitPerMonth(testData), 800000);
    });

    test('Calculate BEP in Units', () {
      // Fixed Cost: 4jt
      // Contribution Margin: 100rb - 52rb = 48rb
      // BEP: 4,000,000 / 48,000 = 83.333...
      final bep = FinancialCalculator.calculateBEPInUnits(testData);
      expect(bep, closeTo(83.33, 0.01));
    });

    test('Calculate ROI', () {
      // Annual Profit: 800rb * 12 = 9.6jt
      // CAPEX: 65jt
      // ROI: (9.6 / 65) * 100 = 14.769...
      final roi = FinancialCalculator.calculateROI(testData);
      expect(roi, closeTo(14.77, 0.01));
    });
  });
}
