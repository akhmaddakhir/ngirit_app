import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../theme/theme.dart';
import '../../../widgets/confirm_popup.dart';
import '../controllers/profile_controller.dart';

class SettingsView extends GetView<ProfileController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: Get.back,
                    child: const SizedBox(
                      width: 36,
                      height: 44,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 20,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      'Pengaturan',
                      style: AppTypography.titleLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Jatah',
                style: AppTypography.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              _SettingsSectionCard(
                children: [
                  _SettingsRow(
                    icon: IconsaxPlusLinear.warning_2,
                    title: 'Batas Peringatan',
                    trailing: Container(
                      width: 72,
                      height: 36,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusSm,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: controller.warningThresholdController,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.right,
                              onChanged: controller.onWarningThresholdChanged,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(2),
                              ],
                              style: AppTypography.bodyMedium.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                                fontFeatures: AppTypography.tabularNumbers,
                              ),
                              decoration: const InputDecoration(
                                filled: false,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                              ),
                            ),
                          ),
                          const SizedBox(width: 2),
                          Text(
                            '%',
                            style: AppTypography.bodyMedium.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 64, right: AppSpacing.md),
                    child: Divider(),
                  ),
                  Obx(
                    () => _SettingsRow(
                      icon: IconsaxPlusLinear.refresh_2,
                      title: 'Otomatis Lanjut Periode',
                      trailing: _SettingsSwitch(
                        value: controller.autoRenewPeriod.value,
                        onChanged: (value) =>
                            controller.autoRenewPeriod.value = value,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 64, right: AppSpacing.md),
                    child: Divider(),
                  ),
                  Obx(
                    () => _SettingsRow(
                      icon: IconsaxPlusLinear.eye_slash,
                      title: 'Sembunyikan Nominal',
                      trailing: _SettingsSwitch(
                        value: controller.hideBalance.value,
                        onChanged: (value) =>
                            controller.hideBalance.value = value,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'Aplikasi',
                style: AppTypography.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              _SettingsSectionCard(
                children: [
                  Obx(
                    () => _SettingsRow(
                      icon: IconsaxPlusLinear.notification,
                      title: 'Notifikasi',
                      trailing: _SettingsSwitch(
                        value: controller.notificationsEnabled.value,
                        onChanged: (value) =>
                            controller.notificationsEnabled.value = value,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 64, right: AppSpacing.md),
                    child: Divider(),
                  ),
                  Obx(
                    () => _SettingsRow(
                      icon: IconsaxPlusLinear.moon,
                      title: 'Mode Gelap',
                      trailing: _SettingsSwitch(
                        value: controller.darkMode.value,
                        onChanged: (value) =>
                            controller.darkMode.value = value,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 64, right: AppSpacing.md),
                    child: Divider(),
                  ),
                  Obx(
                    () => _LanguageSettingRow(
                      selectedLanguage: controller.selectedLanguage.value,
                      onSelect: (value) =>
                          controller.selectedLanguage.value = value,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 64, right: AppSpacing.md),
                    child: Divider(),
                  ),
                  Obx(
                    () => _SettingsRow(
                      icon: IconsaxPlusLinear.trash,
                      title: 'Bersihkan Cache',
                      onTap: controller.cacheSizeLabel.value == '0 MB'
                          ? null
                          : () async {
                              final confirmed = await ConfirmPopup.show(
                                context,
                                icon: IconsaxPlusLinear.trash,
                                title: 'Bersihkan cache?',
                                message:
                                    'File sementara (${controller.cacheSizeLabel.value}) akan dihapus tanpa memengaruhi data akunmu.',
                                confirmLabel: 'Bersihkan',
                              );
                              if (confirmed) {
                                controller.clearCache();
                              }
                            },
                      trailing: Text(
                        controller.cacheSizeLabel.value,
                        style: AppTypography.bodyMedium.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppColors.textSecondary,
                          fontFeatures: AppTypography.tabularNumbers,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsSectionCard extends StatelessWidget {
  const _SettingsSectionCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(AppSpacing.radiusLg + 4);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: borderRadius,
        boxShadow: AppSpacing.floatingShadow,
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Material(
          type: MaterialType.transparency,
          child: Column(children: children),
        ),
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final Widget trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashFactory: NoSplash.splashFactory,
      highlightColor: AppColors.background.withValues(alpha: 0.7),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: Center(
                child: Icon(
                  icon,
                  size: 19,
                  color: AppColors.textPrimary,
                  shadows: AppSpacing.boldIconStroke(AppColors.textPrimary),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                title,
                style: AppTypography.bodyLarge.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            trailing,
          ],
        ),
      ),
    );
  }
}

class _SettingsSwitch extends StatelessWidget {
  const _SettingsSwitch({
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        width: 46,
        height: 26,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: value ? AppColors.primary : AppColors.border,
          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 20,
            height: 20,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: Color(0x22000000),
                  blurRadius: 4,
                  offset: Offset(0, 1.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageSettingRow extends StatefulWidget {
  const _LanguageSettingRow({
    required this.selectedLanguage,
    required this.onSelect,
  });

  final String selectedLanguage;
  final ValueChanged<String> onSelect;

  @override
  State<_LanguageSettingRow> createState() => _LanguageSettingRowState();
}

class _LanguageSettingRowState extends State<_LanguageSettingRow> {
  static const _languages = ['Indonesia', 'English'];
  final _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;

  bool get _isExpanded => _overlayEntry != null;

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  void _toggleDropdown() {
    if (_isExpanded) {
      _removeOverlay();
    } else {
      _showOverlay();
    }
    setState(() {});
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _select(String language) {
    widget.onSelect(language);
    _removeOverlay();
    setState(() {});
  }

  void _showOverlay() {
    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: _toggleDropdown,
            ),
          ),
          CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            targetAnchor: Alignment.bottomRight,
            followerAnchor: Alignment.topRight,
            offset: const Offset(0, 8),
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: 176,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: Border.all(color: AppColors.border, width: 0.8),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x18000000),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < _languages.length; i++) ...[
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => _select(_languages[i]),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _languages[i],
                                  style: AppTypography.bodyMedium.copyWith(
                                    fontSize: 14,
                                    fontWeight:
                                        widget.selectedLanguage == _languages[i]
                                            ? FontWeight.w600
                                            : FontWeight.w500,
                                    color:
                                        widget.selectedLanguage == _languages[i]
                                            ? AppColors.textPrimary
                                            : AppColors.textSecondary,
                                  ),
                                ),
                              ),
                              if (widget.selectedLanguage == _languages[i])
                                const Icon(
                                  IconsaxPlusBold.tick_circle,
                                  size: 18,
                                  color: AppColors.primary,
                                ),
                            ],
                          ),
                        ),
                      ),
                      if (i < _languages.length - 1)
                        const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                          ),
                          child: Divider(),
                        ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
    Overlay.of(context).insert(_overlayEntry!);
  }

  @override
  Widget build(BuildContext context) {
    return _SettingsRow(
      icon: IconsaxPlusLinear.global,
      title: 'Bahasa',
      onTap: _toggleDropdown,
      trailing: CompositedTransformTarget(
        link: _layerLink,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.selectedLanguage,
              style: AppTypography.bodyMedium.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(width: 4),
            AnimatedRotation(
              turns: _isExpanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              child: const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 20,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
