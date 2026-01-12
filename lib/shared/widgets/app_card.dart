import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';

/// 基本カード
class AppCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final BorderSide? border;

  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.backgroundColor,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        border: border != null
            ? Border.fromBorderSide(border!)
            : Border.all(color: AppColors.accent),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppConstants.cardRadius),
          child: Padding(
            padding: padding ??
                const EdgeInsets.all(AppConstants.cardPadding),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// セクションカード（背景色付き）
class AppSectionCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;

  const AppSectionCard({
    super.key,
    required this.child,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ??
          const EdgeInsets.all(AppConstants.sectionPadding),
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(AppConstants.sectionRadius),
      ),
      child: child,
    );
  }
}

/// 破線ボーダーカード（空の状態用）
class AppDashedCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;

  const AppDashedCard({
    super.key,
    required this.child,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ??
          const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.sectionRadius),
        border: Border.all(
          color: AppColors.secondary,
          width: 2,
          style: BorderStyle.solid, // Flutterはdashed未対応なのでsolid
        ),
      ),
      child: child,
    );
  }
}

/// 完了状態カード（緑ボーダー）
class AppCompletedCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets? padding;

  const AppCompletedCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: padding,
      border: const BorderSide(color: AppColors.success, width: 2),
      child: child,
    );
  }
}
