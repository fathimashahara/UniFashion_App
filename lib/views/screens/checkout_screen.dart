import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_routes.dart';
import '../../constants/app_text_styles.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../../viewmodels/checkout_viewmodel.dart';
import '../widgets/custom_button.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final checkoutVm = context.watch<CheckoutViewModel>();
    final cartVm     = context.watch<CartViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Checkout', style: AppTextStyles.heading3),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: checkoutVm.orderPlaced
          ? _successState(context, checkoutVm, cartVm)
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Delivery Details ──
                  Text('Delivery Details', style: AppTextStyles.heading3),
                  const SizedBox(height: 20),

                  _inputLabel('Full Name'),
                  const SizedBox(height: 8),
                  _textField(
                    hint: 'Your full name',
                    onChanged: checkoutVm.updateName,
                  ),
                  const SizedBox(height: 16),

                  _inputLabel('Phone Number'),
                  const SizedBox(height: 8),
                  _textField(
                    hint: '+94 77 000 0000',
                    keyboardType: TextInputType.phone,
                    onChanged: checkoutVm.updatePhone,
                  ),
                  const SizedBox(height: 16),

                  _inputLabel('Delivery Address'),
                  const SizedBox(height: 8),
                  _textField(
                    hint: 'Street, City, Country',
                    maxLines: 3,
                    onChanged: checkoutVm.updateAddress,
                  ),
                  const SizedBox(height: 28),

                  // ── Payment Method ──
                  Text('Payment Method', style: AppTextStyles.heading3),
                  const SizedBox(height: 14),

                  ...checkoutVm.paymentOptions.map((option) {
                    final selected = checkoutVm.paymentMethod == option;
                    return GestureDetector(
                      onTap: () => checkoutVm.updatePaymentMethod(option),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: selected
                                ? AppColors.primary
                                : AppColors.border,
                            width: selected ? 1.5 : 0.5,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              selected
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_unchecked,
                              size: 20,
                              color: selected
                                  ? AppColors.primary
                                  : AppColors.textHint,
                            ),
                            const SizedBox(width: 12),
                            Text(option, style: AppTextStyles.body),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 28),

                  // ── Order Summary ──
                  Text('Order Summary', style: AppTextStyles.heading3),
                  const SizedBox(height: 14),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: AppColors.border, width: 0.5),
                    ),
                    child: Column(
                      children: [
                        _summaryRow('Subtotal',
                            'LKR ${cartVm.subtotal.toStringAsFixed(2)}'),
                        const SizedBox(height: 8),
                        _summaryRow('Delivery',
                            'LKR ${cartVm.deliveryFee.toStringAsFixed(2)}'),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          child:
                              Divider(color: AppColors.border, height: 1),
                        ),
                        _summaryRow(
                            'Total', 'LKR ${cartVm.total.toStringAsFixed(2)}',
                            bold: true),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  CustomButton(
                    label: 'Place Order',
                    isLoading: checkoutVm.isLoading,
                    onPressed: checkoutVm.isFormValid
                        ? () async {
                            final ok =
                                await checkoutVm.placeOrder(cartVm.total);
                            if (ok) cartVm.clear();
                          }
                        : null,
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
    );
  }

  Widget _successState(
    BuildContext context,
    CheckoutViewModel vm,
    CartViewModel cartVm,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: AppColors.success,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check,
                  color: Colors.white, size: 44),
            ),
            const SizedBox(height: 24),
            Text('Order Placed!', style: AppTextStyles.heading2),
            const SizedBox(height: 8),
            Text(
              'Your order has been placed successfully.\nWe\'ll deliver it to you soon.',
              style: AppTextStyles.body
                  .copyWith(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 36),
            CustomButton(
              label: 'Continue Shopping',
              onPressed: () {
                vm.reset();
                Navigator.pushNamedAndRemoveUntil(
                    context, AppRoutes.home, (_) => false);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputLabel(String label) =>
      Text(label, style: AppTextStyles.label);

  Widget _textField({
    required String hint,
    required ValueChanged<String> onChanged,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      onChanged: onChanged,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: AppTextStyles.inputText,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
            AppTextStyles.inputText.copyWith(color: AppColors.textHint),
        filled: true,
        fillColor: AppColors.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool bold = false}) =>
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: bold
                  ? AppTextStyles.body.copyWith(fontWeight: FontWeight.w600)
                  : AppTextStyles.body
                      .copyWith(color: AppColors.textSecondary)),
          Text(value,
              style: bold ? AppTextStyles.price : AppTextStyles.body),
        ],
      );
}
