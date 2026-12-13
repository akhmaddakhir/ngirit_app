import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../models/spending_category.dart';
import '../../../theme/theme.dart';

class HomeController extends GetxController {
  final userName = 'Pengguna'.obs;
  final remainingAmount = 'Rp 210.000'.obs;
  final usedAmount = 'Rp 290.000'.obs;
  final periodUntil = '14 Des'.obs;
  final usageProgress = 0.58.obs;
  final isBalanceHidden = false.obs;

  void toggleBalanceVisibility() {
    isBalanceHidden.value = !isBalanceHidden.value;
  }

  final spendingCategories = <SpendingCategory>[
    const SpendingCategory(
      name: 'Makanan',
      amountLabel: 'Rp 122rb',
      icon: IconsaxPlusBold.reserve,
      percentage: 42,
      color: AppColors.categoryFood,
      softColor: AppColors.categoryFoodSoft,
    ),
    const SpendingCategory(
      name: 'Transport',
      amountLabel: 'Rp 70rb',
      icon: IconsaxPlusBold.car,
      percentage: 24,
      color: AppColors.categoryTransport,
      softColor: AppColors.categoryTransportSoft,
    ),
    const SpendingCategory(
      name: 'Belanja',
      amountLabel: 'Rp 58rb',
      icon: IconsaxPlusBold.bag_2,
      percentage: 20,
      color: AppColors.categoryShopping,
      softColor: AppColors.categoryShoppingSoft,
    ),
    const SpendingCategory(
      name: 'Tagihan',
      amountLabel: 'Rp 40rb',
      icon: IconsaxPlusBold.receipt_2,
      percentage: 14,
      color: AppColors.categoryBills,
      softColor: AppColors.categoryBillsSoft,
    ),
  ].obs;

  String get greeting {
    final hour = DateTime.now().hour;
    if (hour >= 4 && hour < 12) {
      return 'Good Morning!';
    }
    if (hour >= 12 && hour < 16) {
      return 'Good Afternoon!';
    }
    if (hour >= 16 && hour < 18) {
      return 'Good Evening!';
    }
    return 'Good Night!';
  }
}
