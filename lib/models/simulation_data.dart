class SimulationData {
  // CAPEX
  double machinePrice;
  double renovationCost;
  double licensingCost;

  // OPEX (Variable Cost per Month or Unit)
  double rawMaterialPricePerKg;
  double laborCost; // Per Month or total
  double energyCost; // Per Month
  double packagingCostPerUnit;

  // Production Target
  double targetProduction; // kg per month
  double sellingPricePerKg;

  SimulationData({
    this.machinePrice = 0,
    this.renovationCost = 0,
    this.licensingCost = 0,
    this.rawMaterialPricePerKg = 0,
    this.laborCost = 0,
    this.energyCost = 0,
    this.packagingCostPerUnit = 0,
    this.targetProduction = 0,
    this.sellingPricePerKg = 0,
  });
}
