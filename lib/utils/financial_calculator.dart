import '../models/simulation_data.dart';

class FinancialCalculator {
  static double calculateTotalCapex(SimulationData data) {
    return data.machinePrice + data.renovationCost + data.licensingCost;
  }

  static double calculateTotalFixedCostPerMonth(SimulationData data) {
    // Biaya Tetap: Upah Tenaga Kerja + Listrik/Energi
    // Asumsi: Listrik/Energi relatif tetap per bulan untuk operasional standar
    return data.laborCost + data.energyCost;
  }

  static double calculateVariableCostPerUnit(SimulationData data) {
    // Biaya Variabel per Kg: Bahan Baku + Kemasan
    return data.rawMaterialPricePerKg + data.packagingCostPerUnit;
  }

  static double calculateTotalOpexPerMonth(SimulationData data) {
    double totalVariableCost = calculateVariableCostPerUnit(data) * data.targetProduction;
    return calculateTotalFixedCostPerMonth(data) + totalVariableCost;
  }

  static double calculateRevenuePerMonth(SimulationData data) {
    return data.sellingPricePerKg * data.targetProduction;
  }

  static double calculateNetProfitPerMonth(SimulationData data) {
    return calculateRevenuePerMonth(data) - calculateTotalOpexPerMonth(data);
  }

  static double calculateBEPInUnits(SimulationData data) {
    double contributionMargin = data.sellingPricePerKg - calculateVariableCostPerUnit(data);
    if (contributionMargin <= 0) return double.infinity; // Rugi per unit
    return calculateTotalFixedCostPerMonth(data) / contributionMargin;
  }

  static double calculateBEPInRupiah(SimulationData data) {
    return calculateBEPInUnits(data) * data.sellingPricePerKg;
  }

  static double calculateROI(SimulationData data) {
    // ROI Annualized: (Profit Bulanan * 12) / CAPEX * 100
    double annualProfit = calculateNetProfitPerMonth(data) * 12;
    double capex = calculateTotalCapex(data);
    if (capex == 0) return 0;
    return (annualProfit / capex) * 100;
  }

  static double calculateProfitMargin(SimulationData data) {
    // Profit Margin = (Net Profit / Revenue) * 100
    double revenue = calculateRevenuePerMonth(data);
    if (revenue == 0) return 0;
    return (calculateNetProfitPerMonth(data) / revenue) * 100;
  }

  static double calculatePaybackPeriod(SimulationData data) {
    // Bulan untuk balik modal
    double monthlyProfit = calculateNetProfitPerMonth(data);
    if (monthlyProfit <= 0) return double.infinity;
    return calculateTotalCapex(data) / monthlyProfit;
  }
}
