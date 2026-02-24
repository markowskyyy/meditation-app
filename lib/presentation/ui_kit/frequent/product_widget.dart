import 'package:flutter/material.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/apphud_entities.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class ProductWidget extends StatelessWidget {
  final AppHudProduct product;
  final AppHudProduct? selectedProduct;
  final Function(AppHudProduct) onProductSelected;

  const ProductWidget({
    super.key,
    required this.product,
    required this.selectedProduct,
    required this.onProductSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onProductSelected(product);
      },
      child: Container(
        margin:  const EdgeInsets.only(bottom: 8),
        padding:  const EdgeInsets.only(top: 12, bottom: 12, right: 16),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: Colors.white
        ),
        width: double.infinity,
        child: Row(
          children: [
            Container(
              height: 56,
              width: 5,
              decoration: BoxDecoration(
                color: product.name == "Weekly" ? Colors.blue : Color(0xFF8E2DE2),

                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  bottomLeft: Radius.circular(24),
                ),
              ),


            ),
            const Gap(16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    product.name,
                    style: AppTextStyles.body
                ),
                Text(
                    '${product.price} ${product.currencyCode} / ${product.name == "Weekly" ? 'week' : 'month'}',
                    style: AppTextStyles.subtitle
                ),
              ],
            ),
            Spacer(),
            Radio<AppHudProduct>(
              value: product,
              groupValue: selectedProduct,
              onChanged: (value) {},
            ),
          ],
        ),
      ),
    );
  }
}