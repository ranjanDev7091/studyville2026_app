import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constant/rs_c.dart';
import '../../constant/rs_im.dart';
import '../../utils/rs_s_s.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import 'ai_advisor_controller.dart';
import 'ai_advisor_model.dart';

class AiChatView extends GetView<AiAdvisorController> {
  const AiChatView({super.key});

  static const List<_QuickPrompt> _quickPrompts = [
    _QuickPrompt(
      emoji: "📖",
      label: "Chapter Summary",
      prompt: "Give me an easy and short summary of this chapter.",
      color: Color(0xff1A5BB8),
      dark: Color(0xff00386A),
    ),
    _QuickPrompt(
      emoji: "💡",
      label: "Explain Simply",
      prompt: "Explain this chapter in very simple words for a school student.",
      color: Color(0xff08C5A0),
      dark: Color(0xff059477),
    ),
    _QuickPrompt(
      emoji: "❓",
      label: "Important Q&A",
      prompt: "Give me 5 important questions and answers from this chapter.",
      color: Color(0xffE6A827),
      dark: Color(0xffA37412),
    ),
    _QuickPrompt(
      emoji: "🎯",
      label: "Fun Quiz",
      prompt: "Ask me 3 fun multiple-choice quiz questions from this chapter.",
      color: Color(0xffF53B95),
      dark: Color(0xffC41D6E),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isWeb = ReoSparkSize.getWeb();

    return Scaffold(
      backgroundColor: const Color(0xffF5F1E8),
      drawer: isWeb
          ? null
          : Drawer(
        backgroundColor: const Color(0xff002547),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(
            right: Radius.circular(28),
          ),
        ),
        child: _buildSidebar(isDrawer: true),
      ),
      body: SafeArea(
        child: Row(
          children: [
            if (isWeb)
              SizedBox(width: 270, child: _buildSidebar(isDrawer: false)),
            Expanded(
              child: Column(
                children: [
                  _build3DTopBar(isWeb),
                  Expanded(child: _buildChatBody()),
                  _buildCompactQuickBar(),
                  _build3DInputDock(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 3D Royal-Navy Sidebar matching StudyVille Brand Theme
  Widget _buildSidebar({required bool isDrawer}) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xff0B3D6E),
            Color(0xff002242),
          ],
        ),
      ),
      child: SafeArea(
        top: isDrawer,
        bottom: isDrawer,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 22, 18, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _build3DMascotOrb(size: 44),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RSText(
                          "AI Study Buddy",
                          style: TStyle.f16_B.styleWith(
                            color: RSColor.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: RSColor.primary.withOpacity(.28),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: RSText(
                            "CHAPTER CHAT ✨",
                            style: TStyle.f8_B.styleWith(
                              color: const Color(0xffFFD93D),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isDrawer)
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        padding: const EdgeInsets.only(bottom: 2.5),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(.35),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: RSColor.white.withOpacity(.12),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            Icons.close_rounded,
                            color: RSColor.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 18),
              Divider(color: RSColor.white.withOpacity(.12), height: 1),
              const SizedBox(height: 18),

              /// 3D Tactile Golden New Chat Button
              GestureDetector(
                onTap: () {
                  controller.startNewChat();
                  if (isDrawer) Get.back();
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(bottom: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xff8E630D),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: RSColor.primary.withOpacity(.35),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xffF2BA3E), Color(0xffD69A1E)],
                      ),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: RSColor.white.withOpacity(.32),
                        width: 1.2,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add_circle_rounded,
                          color: RSColor.white,
                          size: 19,
                        ),
                        const SizedBox(width: 8),
                        RSText(
                          "New Chat",
                          style: TStyle.f14_B.styleWith(
                            color: RSColor.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              RSText(
                "RECENT CHATS",
                style: TStyle.f10_B.styleWith(
                  color: Colors.white54,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Obx(
                      () => ListView.builder(
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: controller.recentSessions.length,
                    itemBuilder: (_, index) {
                      final session = controller.recentSessions[index];
                      final bool isSelected =
                          controller.activeSessionId.value == session.id;

                      return GestureDetector(
                        onTap: () {
                          controller.selectSession(session);
                          if (isDrawer) Get.back();
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 9),
                          padding: EdgeInsets.only(bottom: isSelected ? 3 : 0),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xff8E630D)
                                : RSColor.transparent,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? RSColor.primary.withOpacity(.30)
                                  : RSColor.white.withOpacity(.06),
                              borderRadius: BorderRadius.circular(13),
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xffF3C972).withOpacity(.68)
                                    : RSColor.white.withOpacity(.08),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.chat_bubble_rounded,
                                  color: isSelected
                                      ? const Color(0xffFFD93D)
                                      : Colors.white60,
                                  size: 16,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: RSText(
                                    session.title,
                                    maxLine: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TStyle.f12_B.styleWith(
                                      color: RSColor.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                if (session.messages.isNotEmpty)
                                  InkWell(
                                    onTap: () =>
                                        controller.deleteSession(session),
                                    child: const Padding(
                                      padding: EdgeInsets.only(left: 8),
                                      child: Icon(
                                        Icons.delete_outline_rounded,
                                        color: Colors.white54,
                                        size: 17,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 3D Curved Top Bar matching StudyVille Golden Theme
  Widget _build3DTopBar(bool isWeb) {
    return Container(
      padding: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        color: const Color(0xff9E6F10),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(26),
          bottomRight: Radius.circular(26),
        ),
        boxShadow: [
          BoxShadow(
            color: RSColor.primary.withOpacity(.24),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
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
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
        ),
        child: Row(
          children: [
            if (!isWeb)
              Builder(
                builder: (ctx) => GestureDetector(
                  onTap: () => Scaffold.of(ctx).openDrawer(),
                  child: Container(
                    padding: const EdgeInsets.only(bottom: 2.5),
                    decoration: BoxDecoration(
                      color: const Color(0xff8E630D),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: RSColor.white.withOpacity(.24),
                        borderRadius: BorderRadius.circular(13),
                        border: Border.all(
                          color: RSColor.white.withOpacity(.36),
                        ),
                      ),
                      child: Icon(
                        Icons.menu_rounded,
                        color: RSColor.white,
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ),
            if (!isWeb) const SizedBox(width: 10),

            /// 3D Mascot Avatar with Online Glow Dot
            Stack(
              clipBehavior: Clip.none,
              children: [
                _build3DMascotOrb(size: 40),
                Positioned(
                  right: -1,
                  bottom: -1,
                  child: Container(
                    height: 12,
                    width: 12,
                    decoration: BoxDecoration(
                      color: const Color(0xff2EE59D),
                      shape: BoxShape.circle,
                      border: Border.all(color: RSColor.white, width: 2),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 10),

            Expanded(
              child: Obx(
                    () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RSText(
                      controller.activeChatTitle.value,
                      maxLine: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TStyle.f14_B.styleWith(
                        color: RSColor.white,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    RSText(
                      controller.selectedChapter.value?.prTitle ??
                          "Ready to help ✨",
                      maxLine: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TStyle.f10_B.styleWith(
                        color: const Color(0xffFFF4CC),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),

            /// 3D Exit Button
            GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                padding: const EdgeInsets.only(bottom: 2.5),
                decoration: BoxDecoration(
                  color: const Color(0xffC4364B),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xffFF5E74),
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(
                      color: RSColor.white.withOpacity(.28),
                    ),
                  ),
                  child: RSText(
                    "Exit",
                    style: TStyle.f12_B.styleWith(
                      color: RSColor.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatBody() {
    return Obx(() {
      /// First time (empty chat): Hello Explorer + 2x2 3D grid as-is
      if (controller.messages.isEmpty) {
        return ListView(
          controller: controller.chatScrollController,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
          children: [
            _build3DWelcomeCard(),
            _build3DQuickPromptGrid(),
          ],
        );
      }

      /// Active chat: Welcome card hidden, clean chat bubbles only
      final int extraThinking = controller.isSendingMessage.value ? 1 : 0;
      final int totalCount = controller.messages.length + extraThinking;

      return ListView.builder(
        controller: controller.chatScrollController,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        itemCount: totalCount,
        itemBuilder: (_, index) {
          if (index == controller.messages.length) {
            return _build3DThinkingRow();
          }

          final AiChatMessage msg = controller.messages[index];
          return msg.isUser
              ? _build3DUserBubble(text: msg.text)
              : _build3DAiBubble(text: msg.text);
        },
      );
    });
  }

  /// Pinned Compact 3D Quick-Prompt Strip (always visible during active chat)
  Widget _buildCompactQuickBar() {
    return Obx(() {
      if (controller.messages.isEmpty) {
        return const SizedBox.shrink();
      }

      final bool disabled = controller.isSendingMessage.value;

      return Container(
        width: double.infinity,
        color: const Color(0xffF5F1E8),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(14, 6, 14, 8),
          child: Row(
            children: List.generate(_quickPrompts.length, (index) {
              final item = _quickPrompts[index];
              return Padding(
                padding: EdgeInsets.only(
                  right: index == _quickPrompts.length - 1 ? 0 : 8,
                ),
                child: GestureDetector(
                  onTap: disabled
                      ? null
                      : () {
                    controller.messageController.text = item.prompt;
                    controller.sendMessage();
                  },
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: disabled ? 0.55 : 1.0,
                    child: Container(
                      padding: const EdgeInsets.only(bottom: 3),
                      decoration: BoxDecoration(
                        color: item.dark,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: item.color.withOpacity(.18),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: RSColor.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: item.color.withOpacity(.65),
                            width: 1.3,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              item.emoji,
                              style: const TextStyle(fontSize: 13),
                            ),
                            const SizedBox(width: 6),
                            RSText(
                              item.label,
                              style: TStyle.f10_B.styleWith(
                                color: RSColor.cbtBlack,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      );
    });
  }

  Widget _build3DWelcomeCard() {
    final chapterTitle = controller.selectedChapter.value?.prTitle ?? "";

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        color: const Color(0xffE6CFA0),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: RSColor.primary.withOpacity(.12),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xffFFFFFF), Color(0xffFAF6EE)],
          ),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: RSColor.white, width: 2),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _build3DMascotOrb(size: 52),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RSText(
                    "Hello Explorer! 👋",
                    style: TStyle.f16_B.styleWith(
                      color: RSColor.cbtBlack,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  RSText(
                    "I'm ready to help you master this chapter. Ask any question below!",
                    maxLine: 3,
                    style: TStyle.f12_B.styleWith(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (chapterTitle.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffFFF4D6),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: RSColor.primary.withOpacity(.38),
                        ),
                      ),
                      child: RSText(
                        "📘 $chapterTitle",
                        maxLine: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TStyle.f10_B.styleWith(
                          color: RSColor.primarySoft,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 3D Quick-Tap Educational Prompt Cards for Students
  Widget _build3DQuickPromptGrid() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 10),
            child: RSText(
              "TRY ASKING ✨",
              style: TStyle.f10_B.styleWith(
                color: RSColor.primarySoft,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _quickPrompts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 2.35,
            ),
            itemBuilder: (_, index) {
              final item = _quickPrompts[index];
              return GestureDetector(
                onTap: () {
                  controller.messageController.text = item.prompt;
                  controller.sendMessage();
                },
                child: Container(
                  padding: const EdgeInsets.only(bottom: 4),
                  decoration: BoxDecoration(
                    color: item.dark,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: item.color.withOpacity(.22),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: RSColor.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: item.color.withOpacity(.65),
                        width: 1.6,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 32,
                          width: 32,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: item.color.withOpacity(.14),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            item.emoji,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: RSText(
                            item.label,
                            maxLine: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TStyle.f12_B.styleWith(
                              color: RSColor.cbtBlack,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _build3DAiBubble({required String text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _build3DMascotOrb(size: 34),
          const SizedBox(width: 10),
          Flexible(
            child: Container(
              padding: const EdgeInsets.only(bottom: 4),
              decoration: BoxDecoration(
                color: const Color(0xffE8D5AD),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: RSColor.primary.withOpacity(.09),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: RSColor.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(6),
                    topRight: Radius.circular(18),
                    bottomLeft: Radius.circular(18),
                    bottomRight: Radius.circular(18),
                  ),
                  border: Border.all(
                    color: const Color(0xffF3E5C8),
                    width: 1.2,
                  ),
                ),
                child: SelectableText(
                  text,
                  style: TStyle.f14_B.styleWith(
                    color: RSColor.cbtBlack,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _build3DUserBubble({required String text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Flexible(
            child: Container(
              padding: const EdgeInsets.only(bottom: 4),
              decoration: BoxDecoration(
                color: const Color(0xff96690F),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(6),
                ),
                boxShadow: [
                  BoxShadow(
                    color: RSColor.primary.withOpacity(.24),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 11,
                ),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xffEBB134), Color(0xffC98D16)],
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(18),
                    bottomLeft: Radius.circular(18),
                    bottomRight: Radius.circular(4),
                  ),
                ),
                child: SelectableText(
                  text,
                  style: TStyle.f14_B.styleWith(
                    color: RSColor.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          _build3DStudentOrb(),
        ],
      ),
    );
  }

  Widget _build3DThinkingRow() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _build3DMascotOrb(size: 34),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.only(bottom: 3.5),
            decoration: BoxDecoration(
              color: const Color(0xffE8D5AD),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                color: RSColor.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xffF3E5C8)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 15,
                    width: 15,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      color: RSColor.primary,
                    ),
                  ),
                  const SizedBox(width: 9),
                  RSText(
                    "AI Buddy is thinking ✨",
                    style: TStyle.f12_B.styleWith(
                      color: RSColor.primarySoft,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _build3DInputDock() {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
      decoration: BoxDecoration(
        color: RSColor.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
        boxShadow: [
          BoxShadow(
            color: RSColor.primary.withOpacity(.12),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(bottom: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xffE8D5AD),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xffFAF6EE),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: const Color(0xffEFE0BE),
                        width: 1.2,
                      ),
                    ),
                    child: TextField(
                      controller: controller.messageController,
                      minLines: 1,
                      maxLines: 10,
                      keyboardType: TextInputType.multiline,
                      textInputAction: TextInputAction.newline,
                      style: TStyle.f14_B.styleWith(
                        color: RSColor.cbtBlack,
                        fontWeight: FontWeight.w600,
                      ),
                      decoration: const InputDecoration(
                        hintText: "Ask your doubt here...",
                        hintStyle: TextStyle(
                          color: Colors.black45,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),

              /// 3D Tactile Golden Send Button
              Obx(() {
                final bool disabled = controller.isSendingMessage.value;
                return GestureDetector(
                  onTap: disabled ? null : () => controller.sendMessage(),
                  child: Container(
                    padding: const EdgeInsets.only(bottom: 4),
                    decoration: BoxDecoration(
                      color: disabled
                          ? Colors.grey.shade500
                          : const Color(0xff96690F),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: (disabled ? Colors.grey : RSColor.primary)
                              .withOpacity(.34),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Container(
                      height: 46,
                      width: 46,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          center: const Alignment(-0.35, -0.35),
                          radius: 0.9,
                          colors: disabled
                              ? [Colors.grey.shade300, Colors.grey.shade400]
                              : const [
                            Color(0xffF6CA5E),
                            Color(0xffE6A827),
                            Color(0xffB88010),
                          ],
                        ),
                      ),
                      child: Icon(
                        Icons.send_rounded,
                        color: RSColor.white,
                        size: 20,
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
          const SizedBox(height: 6),
          RSText(
            "AI can make mistakes. Always verify important answers from your book.",
            textAlign: TextAlign.center,
            style: TStyle.f8_B.styleWith(
              color: Colors.black45,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _build3DMascotOrb({double size = 40}) {
    return Container(
      height: size,
      width: size,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xffFFFFFF), Color(0xffF8DF9F)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff8E630D).withOpacity(.28),
            blurRadius: 8,
            offset: const Offset(0, 3),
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
              size: size * 0.54,
            ),
          ),
        ),
      ),
    );
  }

  Widget _build3DStudentOrb() {
    return Container(
      height: 34,
      width: 34,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          center: Alignment(-0.35, -0.35),
          radius: 0.9,
          colors: [
            Color(0xff5FA4FF),
            Color(0xff0C418C),
            Color(0xff00386A),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff0C418C).withOpacity(.34),
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Icon(
        Icons.person_rounded,
        color: RSColor.white,
        size: 16,
      ),
    );
  }
}

class _QuickPrompt {
  final String emoji;
  final String label;
  final String prompt;
  final Color color;
  final Color dark;

  const _QuickPrompt({
    required this.emoji,
    required this.label,
    required this.prompt,
    required this.color,
    required this.dark,
  });
}
