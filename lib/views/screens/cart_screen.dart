import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_routes.dart';
import '../../constants/app_text_styles.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/custom_button.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CartViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('My Cart', style: AppTextStyles.heading3),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: Navigator.canPop(context)
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios, size: 18),
                onPressed: () => Navigator.pop(context),
              )
            : const SizedBox(),
        actions: [
          if (!vm.isEmpty)
            TextButton(
              onPressed: vm.clear,
              child: Text('Clear',
                  style: AppTextStyles.bodySmall
                      .copyWith(color: AppColors.error)),
            ),
        ],
      ),
      body: vm.isEmpty
          ? _emptyState(context)
          : Column(
              children: [
                // ── Cart Items ──
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(24),
                    itemCount: vm.items.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: 16),
                    itemBuilder: (context, i) {
                      final item = vm.items[i];
                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          border:
                              Border.all(color: AppColors.border, width: 0.5),
                        ),
                        child: Row(
                          children: [
                            // Product Image
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                item.product.imageUrl,
                                width: 80,
                                height: 90,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  color: AppColors.accentLight,
                                  width: 80,
                                  height: 90,
                                  child: const Icon(Icons.image_not_supported_outlined,
                                      color: AppColors.textHint),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),

                            // Product Info
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.product.name,
                                      style: AppTextStyles.body.copyWith(
                                          fontWeight: FontWeight.w600),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      _tag('Size: ${item.selectedSize}'),
                                      const SizedBox(width: 6),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'LKR ${item.totalPrice.toStringAsFixed(2)}',
                                        style: AppTextStyles.price,
                                      ),
                                      // Quantity Controls
                                      Row(
                                        children: [
                                          _qtyButton(
                                            icon: Icons.remove,
                                            onTap: () =>
                                                context
                                                    .read<CartViewModel>()
                                                    .decrement(i),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12),
                                            child: Text('${item.quantity}',
                                                style: AppTextStyles.body
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.w600)),
                                          ),
                                          _qtyButton(
                                            icon: Icons.add,
                                            onTap: () =>
                                                context
                                                    .read<CartViewModel>()
                                                    .increment(i),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // Remove
                            GestureDetector(
                              onTap: () =>
                                  context.read<CartViewModel>().removeItem(i),
                              child: const Padding(
                                padding: EdgeInsets.all(4),
                                child: Icon(Icons.close,
                                    size: 18, color: AppColors.textSecondary),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                // ── Order Summary ──
                Container(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(24)),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x0F000000),
                        blurRadius: 12,
                        offset: Offset(0, -4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _summaryRow('Subtotal',
                          'LKR ${vm.subtotal.toStringAsFixed(2)}'),
                      const SizedBox(height: 8),
                      _summaryRow('Delivery fee',
                          'LKR ${vm.deliveryFee.toStringAsFixed(2)}'),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Divider(color: AppColors.border, height: 1),
                      ),
                      _summaryRow(
                          'Total', 'LKR ${vm.total.toStringAsFixed(2)}',
                          bold: true),
                      const SizedBox(height: 20),
                      CustomButton(
                        label: 'Proceed to Checkout',
                        onPressed: () => Navigator.pushNamed(
                            context, AppRoutes.checkout),
                      ),
                    ],
                  ),
                ),
              ],
            ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 2),
    );
  }

  Widget _emptyState(BuildContext context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.shopping_bag_outlined,
                size: 72, color: AppColors.textHint),
            const SizedBox(height: 16),
            Text('Your cart is empty',
                style: AppTextStyles.heading3
                    .copyWith(color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            Text('Start adding some items',
                style: AppTextStyles.bodySmall),
            const SizedBox(height: 24),
            CustomButton(
              label: 'Shop Now',
              width: 160,
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.productList),
            ),
          ],
        ),
      );

  Widget _tag(String label) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: AppColors.accentLight,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(label, style: AppTextStyles.caption),
      );

  Widget _qtyButton({required IconData icon, required VoidCallback onTap}) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, size: 14, color: AppColors.primary),
        ),
      );

  Widget _summaryRow(String label, String value, {bool bold = false}) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: bold
                  ? AppTextStyles.body.copyWith(fontWeight: FontWeight.w600)
                  : AppTextStyles.body
                      .copyWith(color: AppColors.textSecondary)),
          Text(value,
              style: bold
                  ? AppTextStyles.price
                  : AppTextStyles.body),
        ],
      );
}
