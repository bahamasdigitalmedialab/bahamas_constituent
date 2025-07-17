import 'package:flutter/material.dart';

import '../small-widgets/app_colors.dart';
import 'bahamas_text_widget.dart';

class CommonAppbar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? actions;
  final String title;
  final bool? isCenter;
  final VoidCallback? onTap;

  const CommonAppbar({
    super.key,
    this.actions,
    required this.title,
    this.isCenter,
    this.onTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(90);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.4),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: isCenter ?? true,
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: onTap ?? () => Navigator.of(context).pop(),
          icon: const Icon(
            Icons.arrow_back_ios_rounded,
            color: AppColors.black,
          ),
        ),
        title: BahamasTextWidget(
          textAlign: TextAlign.start,
          text: title,
          fontSize: 16,
          fontWeight: FontWeight.w700,
          maxLines: 2,

        ),
        actions: [actions ?? const SizedBox.shrink()],
      ),
    );
  }
}
