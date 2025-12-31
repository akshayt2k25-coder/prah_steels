class ModelsalesoverviewFiltersalesandleadsummary {
  ModelsalesoverviewFiltersalesandleadsummary({
    this.totalLeadsGenerated,
  });

  final int? totalLeadsGenerated;

  factory ModelsalesoverviewFiltersalesandleadsummary.fromJson(
      Map<String, dynamic> json) {
    return ModelsalesoverviewFiltersalesandleadsummary(
      totalLeadsGenerated: json["total_leads_generated"] != null
          ? json["total_leads_generated"] as int
          : null,
    );
  }
}
