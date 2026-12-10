enum AppFontSize {
  tiny(10),
  caption(12),
  body(14),
  subtitle(16),
  title(18),
  headline(20),
  displaySmall(24),
  displayMedium(32),
  displayLarge(36),
  displayExtraLarge(72);

  final double value;
  const AppFontSize(this.value);
}