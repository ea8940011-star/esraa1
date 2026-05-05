import 'package:flutter/material.dart';
import 'package:investra/core/styles/colors.dart';

class BuildProfileCard extends StatelessWidget {
  // 1. تعريف المتغيرات التي سيستقبلها الـ Widget
  final String name;
  final String image;

  // 2. تحديث الـ Constructor لاستقبال هذه القيم
  const BuildProfileCard({super.key, required this.name, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bgColor, // تأكد أن bgColor معرف في AppColors
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  // 3. استخدام الرابط الممرر أو رابط افتراضي إذا كان فارغاً
                  image.isNotEmpty
                      ? image
                      : 'https://i.pinimg.com/736x/a4/be/2d/a4be2d9b169649eae96098785afad294.jpg',
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 80,
                    height: 80,
                    color: AppColors.gray2Color,
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.edit, color: Colors.white, size: 14),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name, // 4. عرض الاسم الممرر من صفحة الإعدادات
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const Text(
                  'programmer',
                  style: TextStyle(color: AppColors.gray2Color),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.submissionColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'ELITE FOUNDER',
                    style: TextStyle(
                      color: AppColors.darkGray,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
