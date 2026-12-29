import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constant/rs_c.dart';
import '../../constant/rs_im.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import 'ai_advisor_controller.dart';
import 'ai_advisor_model.dart';

class AiChaptersView extends GetView<AiAdvisorController> {
  const AiChaptersView({super.key});

  static const List<_ChapterPalette> _palettes = [
    _ChapterPalette(
      primary: Color(0xffE6A827),
      dark: Color(0xffA37412),
      light: Color(0xffFFF8E6),
      highlight: Color(0xffF6CA5E),
    ),
    _ChapterPalette(
      primary: Color(0xff1A5BB8),
      dark: Color(0xff00386A),
      light: Color(0xffEEF4FF),
      highlight: Color(0xff6FA5F2),
    ),
    _ChapterPalette(
      primary: Color(0xff08C5A0),
      dark: Color(0xff059477),
      light: Color(0xffECFCF8),
      highlight: Color(0xff7AE8D2),
    ),
    _ChapterPalette(
      primary: Color(0xffFF6B6B),
      dark: Color(0xffD64545),
      light: Color(0xffFFF1F1),
      highlight: Color(0xffFFA8A8),
    ),
    _ChapterPalette(
      primary: Color(0xffFF9F1C),
      dark: Color(0xffD47A00),
      light: Color(0xffFFF7EB),
      highlight: Color(0xffFFD08A),
    ),
    _ChapterPalette(
      primary: Color(0xff2F93AF),
      dark: Color(0xff0E5367),
      light: Color(0xffEBF8FB),
      highlight: Color(0xff7ACBE0),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F1E8),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _build3DHeader(),
                Expanded(
                  child: Obx(() {
                    if (controller.isLoadingChapters.value) {
                      return Center(
                        child: _build3DLoaderCard("Loading Chapters..."),
                      );
                    }

                    if (controller.chapterList.isEmpty) {
                      return Center(
                        child: _buildEmptyState(),
                      );
                    }

                    return CustomScrollView(
                      physics: const BouncingScrollPhysics(),
                      slivers: [
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
                            child: _buildAiBuddyBanner(),
                          ),
                        ),
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
                            child: Row(
                              children: [
                                _build3DSphereIcon(
                                  icon: Icons.auto_stories_rounded,
                                  primary: RSColor.primary,
                                  dark: RSColor.primarySoft,
                                  highlight: const Color(0xffF6CA5E),
                                  size: 32,
                                  iconSize: 17,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: RSText(
                                    "Pick a Chapter 🚀",
                                    style: TStyle.f18_B.styleWith(
                                      color: RSColor.cbtBlack,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                                _build3DPillBadge(
                                  label:
                                  "${controller.chapterList.length} Chapters",
                                  bgColor: const Color(0xffFFD93D),
                                  lipColor: const Color(0xffDDA900),
                                  textColor: RSColor.cbtBlack,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(18, 2, 18, 28),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate(
                                  (_, index) {
                                final chapter = controller.chapterList[index];
                                final palette =
                                _palettes[index % _palettes.length];
                                return _build3DChapterCard(
                                  chapter: chapter,
                                  index: index,
                                  palette: palette,
                                );
                              },
                              childCount: controller.chapterList.length,
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ],
            ),

            /// 3D Loading Overlay when fetching chapter PDF key
            Obx(
                  () => controller.isOpeningChat.value
                  ? Container(
                color: const Color(0xff002547).withOpacity(.38),
                child: Center(
                  child: _build3DLoaderCard("Waking up AI Buddy ✨"),
                ),
              )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _build3DHeader() {
    return Container(
      padding: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: const Color(0xff9E6F10),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: RSColor.primary.withOpacity(.28),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xffF0B83A),
              Color(0xffE6A827),
              Color(0xffC98D16),
            ],
          ),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(28),
            bottomRight: Radius.circular(28),
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: 52,
              top: -18,
              child: Container(
                height: 68,
                width: 68,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: RSColor.white.withOpacity(.12),
                ),
              ),
            ),
            Row(
              children: [
                /// 3D Back Button
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    padding: const EdgeInsets.only(bottom: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xff8E630D),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Container(
                      height: 42,
                      width: 42,
                      decoration: BoxDecoration(
                        color: RSColor.white.withOpacity(.24),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: RSColor.white.withOpacity(.38),
                          width: 1.2,
                        ),
                      ),
                      child: Icon(
                        Icons.arrow_back_rounded,
                        color: RSColor.white,
                        size: 22,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          RSText(
                            "AI Study Buddy",
                            style: TStyle.f18_B.styleWith(
                              color: RSColor.white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: RSColor.cboPrimaryDark,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: RSText(
                              "AI",
                              style: TStyle.f10_B.styleWith(
                                color: const Color(0xffFFD93D),
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (controller.bookName.isNotEmpty) ...[
                        const SizedBox(height: 3),
                        RSText(
                          controller.bookName,
                          maxLine: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TStyle.f12_B.styleWith(
                            color: RSColor.white.withOpacity(.92),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 10),

                /// 3D Mascot Avatar Badge
                _build3DMascotOrb(size: 48),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAiBuddyBanner() {
    return Container(
      padding: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        color: const Color(0xffE6CFA0),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: RSColor.primary.withOpacity(.14),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xffFFFFFF),
              Color(0xffFAF6EE),
            ],
          ),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: RSColor.white, width: 2),
        ),
        child: Row(
          children: [
            _build3DMascotOrb(size: 54),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RSText(
                    "Need help with a lesson? ✨",
                    style: TStyle.f14_B.styleWith(
                      color: RSColor.cbtBlack,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 3),
                  RSText(
                    "Tap any chapter below and ask your AI teacher anything!",
                    maxLine: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TStyle.f12_B.styleWith(
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _build3DChapterCard({
    required AiChapterModel chapter,
    required int index,
    required _ChapterPalette palette,
  }) {
    return Obx(() {
      final bool isExpanded = controller.expandedIndex.value == index;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        margin: const EdgeInsets.only(bottom: 14),
        padding: EdgeInsets.only(bottom: isExpanded ? 6 : 5),
        decoration: BoxDecoration(
          color: isExpanded ? palette.dark : palette.primary.withOpacity(.32),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: palette.primary.withOpacity(isExpanded ? .24 : .12),
              blurRadius: isExpanded ? 16 : 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            color: RSColor.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: isExpanded
                  ? palette.primary
                  : palette.primary.withOpacity(.28),
              width: isExpanded ? 2.2 : 1.5,
            ),
          ),
          child: Column(
            children: [
              InkWell(
                onTap: () => controller.toggleChapter(index),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    gradient: isExpanded
                        ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [palette.light, RSColor.white],
                    )
                        : null,
                    borderRadius: BorderRadius.vertical(
                      top: const Radius.circular(20),
                      bottom: Radius.circular(isExpanded ? 0 : 20),
                    ),
                  ),
                  child: Row(
                    children: [
                      /// 3D Glossy Number Orb
                      _build3DNumberOrb(
                        number: index + 1,
                        palette: palette,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RSText(
                              "CHAPTER ${index + 1}",
                              style: TStyle.f10_B.styleWith(
                                color: palette.dark,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 2),
                            RSText(
                              chapter.prTitle,
                              maxLine: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TStyle.f14_B.styleWith(
                                color: RSColor.cbtBlack,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),

                      /// 3D Expand Toggle Button
                      Container(
                        padding: const EdgeInsets.only(bottom: 2.5),
                        decoration: BoxDecoration(
                          color: isExpanded
                              ? palette.dark
                              : palette.primary.withOpacity(.22),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                          height: 34,
                          width: 34,
                          decoration: BoxDecoration(
                            color: isExpanded ? palette.primary : palette.light,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: AnimatedRotation(
                            turns: isExpanded ? 0.5 : 0.0,
                            duration: const Duration(milliseconds: 220),
                            child: Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: isExpanded ? RSColor.white : palette.dark,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// Expanded 3D "Chat with Book" Hero Tool Card
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 220),
                crossFadeState: isExpanded
                    ? CrossFadeState.showFirst
                    : CrossFadeState.showSecond,
                secondChild: const SizedBox.shrink(),
                firstChild: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
                  decoration: BoxDecoration(
                    color: palette.light.withOpacity(.45),
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.auto_awesome_rounded,
                            size: 14,
                            color: palette.dark,
                          ),
                          const SizedBox(width: 5),
                          RSText(
                            "AI LEARNING TOOL",
                            style: TStyle.f10_B.styleWith(
                              color: palette.dark,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _build3DChatActionCard(
                        chapter: chapter,
                        palette: palette,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _build3DChatActionCard({
    required AiChapterModel chapter,
    required _ChapterPalette palette,
  }) {
    return GestureDetector(
      onTap: () => controller.openChatWithBook(chapter),
      child: Container(
        padding: const EdgeInsets.only(bottom: 5),
        decoration: BoxDecoration(
          color: palette.dark,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: palette.primary.withOpacity(.30),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                palette.highlight.withOpacity(.95),
                palette.primary,
              ],
              stops: const [0.0, 0.38],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: RSColor.white.withOpacity(.40),
              width: 1.3,
            ),
          ),
          child: Row(
            children: [
              /// 3D White Icon Cube
              Container(
                padding: const EdgeInsets.only(bottom: 3),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    color: RSColor.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.forum_rounded,
                    color: palette.dark,
                    size: 23,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RSText(
                      "Chat with Book",
                      style: TStyle.f16_B.styleWith(
                        color: RSColor.white,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    RSText(
                      "Ask doubts, get summaries & fun quizzes",
                      maxLine: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TStyle.f10_B.styleWith(
                        color: RSColor.white.withOpacity(.92),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),

              /// 3D Start Pill
              Container(
                padding: const EdgeInsets.only(bottom: 2.5),
                decoration: BoxDecoration(
                  color: const Color(0xff002547),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: RSColor.cboPrimaryDark,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      RSText(
                        "ASK",
                        style: TStyle.f10_B.styleWith(
                          color: const Color(0xffFFD93D),
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 2),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        size: 14,
                        color: Color(0xffFFD93D),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _build3DNumberOrb({
    required int number,
    required _ChapterPalette palette,
  }) {
    return Container(
      height: 46,
      width: 46,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          center: const Alignment(-0.35, -0.35),
          radius: 0.9,
          colors: [
            palette.highlight,
            palette.primary,
            palette.dark,
          ],
          stops: const [0.0, 0.55, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: palette.primary.withOpacity(.36),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 6,
            left: 10,
            child: Container(
              height: 8,
              width: 14,
              decoration: BoxDecoration(
                color: RSColor.white.withOpacity(.38),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          RSText(
            "$number",
            style: TStyle.f16_B.styleWith(
              color: RSColor.white,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  Widget _build3DSphereIcon({
    required IconData icon,
    required Color primary,
    required Color dark,
    required Color highlight,
    double size = 36,
    double iconSize = 18,
  }) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          center: const Alignment(-0.35, -0.35),
          radius: 0.9,
          colors: [highlight, primary, dark],
        ),
        boxShadow: [
          BoxShadow(
            color: primary.withOpacity(.34),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Icon(icon, color: RSColor.white, size: iconSize),
    );
  }

  Widget _build3DMascotOrb({double size = 48}) {
    return Container(
      height: size,
      width: size,
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xffFFFFFF), Color(0xffF8DF9F)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff8E630D).withOpacity(.30),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          RSIMethod.advisor_ai_logo,
          fit: BoxFit.cover,
          alignment: Alignment.center,
          errorBuilder: (_, __, ___) => Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [RSColor.cboPrimaryLight, RSColor.primary],
              ),
            ),
            child: Icon(
              Icons.smart_toy_rounded,
              color: RSColor.white,
              size: size * 0.52,
            ),
          ),
        ),
      ),
    );
  }

  Widget _build3DPillBadge({
    required String label,
    required Color bgColor,
    required Color lipColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        color: lipColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: RSText(
          label,
          style: TStyle.f10_B.styleWith(
            color: textColor,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }

  Widget _build3DLoaderCard(String label) {
    return Container(
      padding: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        color: const Color(0xffE6CFA0),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.16),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 22),
        decoration: BoxDecoration(
          color: RSColor.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _build3DMascotOrb(size: 56),
            const SizedBox(height: 14),
            SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: RSColor.primary,
              ),
            ),
            const SizedBox(height: 12),
            RSText(
              label,
              style: TStyle.f14_B.styleWith(
                color: RSColor.cbtBlack,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.all(28),
      child: Container(
        padding: const EdgeInsets.only(bottom: 5),
        decoration: BoxDecoration(
          color: const Color(0xffE6CFA0),
          borderRadius: BorderRadius.circular(28),
        ),
        child: Container(
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            color: RSColor.white,
            borderRadius: BorderRadius.circular(26),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _build3DMascotOrb(size: 68),
              const SizedBox(height: 14),
              RSText(
                "No Chapters Found",
                style: TStyle.f16_B.styleWith(
                  color: RSColor.cbtBlack,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              RSText(
                "AI chapters for this book will appear here soon!",
                textAlign: TextAlign.center,
                maxLine: 2,
                style: TStyle.f12_B.styleWith(
                  color: Colors.black54,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChapterPalette {
  final Color primary;
  final Color dark;
  final Color light;
  final Color highlight;

  const _ChapterPalette({
    required this.primary,
    required this.dark,
    required this.light,
    required this.highlight,
  });
}
