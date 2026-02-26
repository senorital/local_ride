class Promo {
  final String title;
  final String code;
  final String subtitle;

  const Promo({
    required this.title,
    required this.code,
    required this.subtitle,
  });

  // ✅ ADD THIS
  static const Promo empty = Promo(
    title: '',
    code: '',
    subtitle: '',
  );
}
