import 'package:flutter/material.dart';
import '../models/tax_item.dart';

class TaxItemWidget extends StatelessWidget {
  final TaxItem taxItem;
  final VoidCallback? onTap;

  const TaxItemWidget({
    super.key,
    required this.taxItem,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () {
        print('Tax item tapped: ${taxItem.title}');
      },
      child: Container(
        height: 77,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15.5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon/Progress Circle
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: taxItem.iconBgColor,
                shape: BoxShape.circle,
                border: taxItem.progress != null
                    ? Border.all(color: Colors.grey.shade300, width: 2)
                    : null,
              ),
              child: taxItem.progress != null
                  ? Stack(
                      children: [
                        Center(
                          child: SizedBox(
                            width: 42,
                            height: 42,
                            child: CircularProgressIndicator(
                              value: taxItem.progress! / 100,
                              strokeWidth: 3,
                              backgroundColor: Colors.grey.shade300,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Color(0xFF16A34A),
                              ),
                            ),
                          ),
                        ),
                        Center(
                          child: Text(
                            '${taxItem.progress}%',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF16A34A),
                            ),
                          ),
                        ),
                      ],
                    )
                  : taxItem.icon != null
                      ? Icon(taxItem.icon, color: taxItem.iconColor, size: 20)
                      : null,
            ),
            const SizedBox(width: 15),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    taxItem.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Text(
                        'Deadline : ',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          taxItem.deadline,
                          style: const TextStyle(
                            fontSize: 10,
                            color: Color(0xFF16A34A),
                            fontWeight: FontWeight.w400,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Arrow
            if (taxItem.showArrow)
              const SizedBox(
                width: 24,
                child: Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.grey,
                  size: 16,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
