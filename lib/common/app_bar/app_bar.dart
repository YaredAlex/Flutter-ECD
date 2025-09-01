import 'package:ecd/utils/device/colors.dart';
import 'package:ecd/utils/device/size.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CAppBar extends StatelessWidget implements PreferredSizeWidget {
  CAppBar(
      {super.key,
      this.leading,
      this.title,
      this.centerWidget,
      this.actions,
      this.showLeading = false,
      this.isLoading = false,
      this.showGreeting = false,
      this.backgroundColor,
      this.height = 0,
      this.actionsIconTheme,
      this.systemOverlayStyle,
      this.iconTheme,
      this.titleTextStyle});

  final Widget? leading;
  final String? title;
  final Widget? centerWidget;
  final List<Widget>? actions;
  final double height;
  final bool showLeading;
  final bool isLoading;
  final bool showGreeting;
  final Color? backgroundColor;
  final IconThemeData? actionsIconTheme;
  final SystemUiOverlayStyle? systemOverlayStyle;
  final IconThemeData? iconTheme;
  final TextStyle? titleTextStyle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: preferredSize.height,
      child: AppBar(
        titleTextStyle: titleTextStyle,
        backgroundColor: backgroundColor ?? Colors.transparent,
        iconTheme: iconTheme ?? const IconThemeData(color: CColors.primary),
        elevation: 0,
        automaticallyImplyLeading: showLeading,
        toolbarHeight: kToolbarHeight + height,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: CSizes.paddingMD),
          child: Row(
            children: [
              if (_buildLeading(context) != null) ...[
                _buildLeading(context)!,
                const SizedBox(width: 8),
              ],
              Expanded(
                child: centerWidget != null
                    ? Align(
                        alignment: Alignment.center,
                        child: SizedBox(
                          height: kToolbarHeight * 0.72,
                          child: centerWidget,
                        ),
                      )
                    : _buildTitleWidget(context),
              ),
            ],
          ),
        ),
        actions: actions,
        actionsIconTheme: actionsIconTheme,
        systemOverlayStyle: systemOverlayStyle,
      ),
    );
  }

  Widget _buildTitleWidget(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title ?? '',
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget? _buildLeading(BuildContext context) {
    if (leading != null) {
      return leading;
    }
    return null;
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + height);
}
