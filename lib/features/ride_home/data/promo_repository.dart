import '../domain/promo.dart';

abstract class PromoRepository {
  Future<Promo> fetchPromo();
}

class PromoRepositoryImpl implements PromoRepository {
  @override
  Future<Promo> fetchPromo() async {
    // In production: call API/cache.
    await Future.delayed(const Duration(milliseconds: 150));
    return const Promo(
      title: "15% OFF: New User Promotion",
      code: "NUP15K",
      subtitle: "Min. spend \$8.00  •  Valid till 12/28/2024",
    );
  }
}