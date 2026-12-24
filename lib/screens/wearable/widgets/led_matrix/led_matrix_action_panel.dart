import 'package:flutter/material.dart';
import 'package:mobile_app/utils/app_colors.dart';
import 'package:mobile_app/widgets/labeled_icon_button.dart';

class LedMatrixActionPanel extends StatelessWidget {
  final int currentPage;
  final int maxPages;
  final VoidCallback onNextPage;
  final VoidCallback onLoadPattern;
  final VoidCallback onSavePattern;
  final VoidCallback onClear;
  final VoidCallback onSend;

  const LedMatrixActionPanel({
    super.key,
    required this.currentPage,
    required this.maxPages,
    required this.onNextPage,
    required this.onLoadPattern,
    required this.onSavePattern,
    required this.onClear,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4.0),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(width: 5),
          _buildPageButton(
            fraction: '${currentPage + 1}/$maxPages',
            label: 'Page',
            onTap: onNextPage,
            color: Colors.white70,
          ),
          const SizedBox(width: 5),
          LabeledIconButton(
            icon: Icons.folder_open_outlined,
            label: 'Load',
            onTap: onLoadPattern,
            iconSize: 23,
          ),
          const SizedBox(width: 5),
          LabeledIconButton(
            icon: Icons.save_outlined,
            label: 'Save',
            onTap: onSavePattern,
            iconSize: 23,
          ),
          const SizedBox(width: 5),
          LabeledIconButton(
            icon: Icons.cleaning_services_rounded,
            label: 'Clear',
            color: Colors.redAccent.shade100,
            onTap: onClear,
            iconSize: 23,
          ),
          const SizedBox(width: 5),
          LabeledIconButton(
            icon: Icons.send_rounded,
            label: 'Send',
            color: AppColors.sendButtonColor,
            onTap: onSend,
            iconSize: 23,
          ),
          const SizedBox(width: 5),
        ],
      ),
    );
  }

  Widget _buildPageButton({
    required String fraction,
    required String label,
    required VoidCallback onTap,
    Color color = Colors.white70,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 28,
              height: 28,
              child: Center(
                child: Text(
                  fraction,
                  style: TextStyle(
                    color: color,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}