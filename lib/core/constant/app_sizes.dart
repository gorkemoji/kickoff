enum AppSizes {
  tiny(10),
  caption(12),
  body(14),
  subtitle(16),
  title(18),
  headline(20),
  displaySmall(24),
  displayMedium(32),
  displayLarge(36),
  displayExtraLarge(72),
  displayMaximum(100);

  final double value;
  const AppSizes(this.value);
}