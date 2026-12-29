
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:studyville/constant/rs_c.dart';

import '../app_route/app_pages.dart';
import '../db/cache/preference_handler.dart';
import '../widget/rs_t_i_b.dart';
import '../widget/styles/rs_style.dart';

class studyvilleAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool showAccount;
  final bool showBack;
  final String title;
  final String subtitle;
  final String logoPath;
  final VoidCallback? onBack;
  final double height;

  const studyvilleAppBar({
    super.key,
    this.showAccount = true,
    this.showBack = false,
    this.title = 'StudyVille',
    this.subtitle = '',
    this.logoPath = 'assets/images/web-studyville-logo.png',
    this.onBack,
    this.height = 110,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  String _avatarText() {
    final name = prefHandler.getMobile().toString();
    if (name.isEmpty) return 'A';
    return name.substring(0, 1).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: SafeArea(
        bottom: false,
        child: Container(
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                RSColor.primary,
                const Color(0xffE8A500),
              ],
            ),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      bottomRight: Radius.circular(24),
                      bottomLeft: Radius.circular(24),
                    ),
                    border: Border.all(
                      color: Colors.white.withOpacity(.50),
                      width: 3,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    if (showBack)
                      InkWell(
                        onTap: onBack ?? Get.back,
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          height: 48,
                          width: 48,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(.18),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                        ),
                      )
                    else
                      PremiumBorderEffect(
                        child: Container(
                          height: 55,
                          width: 55,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.white.withOpacity(.7),
                              width: 3,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withOpacity(.25),
                                Colors.white.withOpacity(.10),
                              ],
                            ),
                          ),
                          child: Image.asset(
                            logoPath,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RSText(
                            title,
                            maxLine: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TStyle.f24_R.styleWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          if (subtitle.isNotEmpty) ...[
                            const SizedBox(height: 3),
                            RSText(
                              subtitle,
                              maxLine: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TStyle.f12_B.styleWith(
                                color: Colors.white.withOpacity(.82),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    if (showAccount) _accountMenu(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _accountMenu() {
    return PopupMenuButton<String>(
      color: Colors.white,
      elevation: 12,
      offset: const Offset(0, 60),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      onSelected: (value) async {
        if (value == 'privacy') {
          Get.snackbar('Privacy', 'Privacy policy page open');
        } else if (value == 'terms') {
          Get.snackbar('Terms', 'Terms page open');
        } else if (value == 'help') {
          Get.snackbar('Help', 'Help page open');
        } else if (value == 'logout') {
          _showLogoutDialog();
        }
      },
      child: CircleAvatar(
        radius: 24,
        backgroundColor: Colors.white,
        child: RSText(
          _avatarText(),
          style: TStyle.f20_B.styleWith(
            color: RSColor.primary,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
      itemBuilder: (context) => [
        premiumItem('privacy', Icons.privacy_tip, 'Privacy'),
        premiumItem('terms', Icons.description, 'Terms'),
        premiumItem('help', Icons.help_outline, 'Help'),
        const PopupMenuDivider(),
        premiumItem('logout', Icons.logout, 'Logout', isLogout: true),
      ],
    );
  }

  void _showLogoutDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        child: Container(
          width: 280,
          decoration: BoxDecoration(
            color: const Color(0xffFFF8E8),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: const Color(0xffEFD48A),
              width: 2,
            ),
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: const Color(0xffFFF4D6),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.logout_rounded, color: Colors.red),
              ),
              const SizedBox(height: 10),
              RSText(
                'Logout',
                style: TStyle.f18_B.styleWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 5),
               RSText(
                'Are you sure you want to exit?',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        prefHandler.logout();
                        Get.offAllNamed(Routes.LOGIN);
                      },
                      child: const Text('Yes'),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

PopupMenuItem<String> premiumItem(
  String value,
  IconData icon,
  String text, {
  bool isLogout = false,
}) {
  return PopupMenuItem(
    value: value,

    child: Row(
      children: [
        CircleAvatar(
          radius: 16,

          backgroundColor: isLogout
              ? Colors.red.withOpacity(.1)
              : const Color(0xffFFF4D6),

          child: Icon(
            icon,

            size: 18,

            color: isLogout ? Colors.red :  RSColor.primary,
          ),
        ),

        const SizedBox(width: 12),

        Text(
          text,

          style: TextStyle(
            fontWeight: FontWeight.w600,

            color: isLogout ? Colors.red : Colors.black,
          ),
        ),
      ],
    ),
  );
}

class PremiumBorderEffect extends StatefulWidget {
  final Widget child;

  const PremiumBorderEffect({super.key, required this.child});

  @override
  State<PremiumBorderEffect> createState() => _PremiumBorderEffectState();
}

class _PremiumBorderEffectState extends State<PremiumBorderEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        double opacity = 0.6 + (0.4 * (1 - _controller.value));

        return Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: Colors.white.withOpacity(opacity),
              width: 2,
            ),
          ),
          child: Stack(
            children: [
              child!,
              Positioned.fill(
                child: IgnorePointer(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Transform.translate(
                      offset: Offset((_controller.value * 100) - 100, 0),
                      child: Container(
                        width: 50,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.white.withOpacity(0.4),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
