
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app_route/app_pages.dart';
import '../../rs_controller/rs_controller.dart';
import '../../utils/rs_l_t_s_am.dart';
import 'ai_advisor_model.dart';
import 'ai_advisor_repo.dart';

class AiAdvisorController extends RsController {
  final String bookId;
  final String bookName;

  AiAdvisorController({required this.bookId, required this.bookName});

  final RxBool isLoadingChapters = true.obs;
  final RxBool isOpeningChat = false.obs;
  final RxBool isSendingMessage = false.obs;

  final RxList<AiChapterModel> chapterList = <AiChapterModel>[].obs;
  final RxInt expandedIndex = (-1).obs;

  final Rx<AiChapterModel?> selectedChapter = Rx<AiChapterModel?>(null);
  final RxString openAiKey = "".obs;
  final RxString currentPdfKey = "".obs;

  final RxList<AiChatMessage> messages = <AiChatMessage>[].obs;
  final RxList<AiChatSession> recentSessions = <AiChatSession>[].obs;
  final RxString activeSessionId = "".obs;
  final RxString activeChatTitle = "New Chat".obs;

  final TextEditingController messageController = TextEditingController();
  final ScrollController chatScrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    loadChapters();
    fetchOpenAiKey();
  }

  @override
  void onClose() {
    messageController.dispose();
    chatScrollController.dispose();
    super.onClose();
  }

  Future<void> loadChapters() async {
    isLoadingChapters.value = true;
    try {
      AiAdvisorRepo().callChapterListApi(
        reqData: {"PR_BOOK_ID": bookId},
        beforeSend: () {},
        onSuccess: (data) {
          if (data.isSuccess && data.resObject != null) {
            chapterList.assignAll(data.resObject!);
          } else if (data.errorCause.isNotEmpty) {
            RSLTSAM.showSnack(message: data.errorCause);
          }
          isLoadingChapters.value = false;
        },
        onError: (error) {
          isLoadingChapters.value = false;
          RSLTSAM.showSnack(message: "Unable to load chapters");
        },
      );
    } catch (e) {
      isLoadingChapters.value = false;
    }
  }

  Future<void> fetchOpenAiKey({VoidCallback? onLoaded}) async {
    try {
      AiAdvisorRepo().callOpenAiKeyApi(
        reqData: {"PR_BOOK_ID": bookId},
        beforeSend: () {},
        onSuccess: (data) {
          if (data.isSuccess && data.resObject != null) {
            openAiKey.value = data.resObject!.prAiKey;
            onLoaded?.call();
          }
        },
        onError: (error) {},
      );
    } catch (e) {}
  }

  void toggleChapter(int index) {
    expandedIndex.value = expandedIndex.value == index ? -1 : index;
  }

  Future<void> openChatWithBook(AiChapterModel chapter) async {
    if (isOpeningChat.value) return;

    selectedChapter.value = chapter;
    isOpeningChat.value = true;

    if (openAiKey.value.isEmpty) {
      fetchOpenAiKey();
    }

    try {
      AiAdvisorRepo().callChapterPdfKeyApi(
        reqData: {"PR_BOOK": bookId, "PR_CHAPTER_ID": chapter.prId.toString()},
        beforeSend: () {},
        onSuccess: (data) async {
          isOpeningChat.value = false;
          if (data.isSuccess && (data.resObject ?? "").isNotEmpty) {
            currentPdfKey.value = data.resObject!;

            /// Load locally saved chats for this chapter first
            final savedSessions = await AiAdvisorRepo().loadLocalChatHistory(
              bookId: bookId,
              chapterId: chapter.prId,
            );
            recentSessions.assignAll(savedSessions);

            startNewChat();
            Get.toNamed(Routes.AI_CHAT);
          } else {
            RSLTSAM.showSnack(
              message: data!.errorCause.isNotEmpty
                  ? data.errorCause
                  : "Chapter AI data not available",
            );
          }
        },
        onError: (error) {
          isOpeningChat.value = false;
          RSLTSAM.showSnack(message: "Unable to load chapter PDF data");
        },
      );
    } catch (e) {
      isOpeningChat.value = false;
    }
  }

  void startNewChat() {
    /// Avoid stacking multiple empty "New Chat" entries in sidebar
    if (recentSessions.isNotEmpty &&
        recentSessions.first.messages.isEmpty &&
        recentSessions.first.title == "New Chat") {
      activeSessionId.value = recentSessions.first.id;
      activeChatTitle.value = "New Chat";
      messages.clear();
      return;
    }

    final newId = DateTime.now().millisecondsSinceEpoch.toString();
    activeSessionId.value = newId;
    activeChatTitle.value = "New Chat";
    messages.clear();

    recentSessions.insert(
      0,
      AiChatSession(id: newId, title: "New Chat", messages: []),
    );
  }

  void selectSession(AiChatSession session) {
    activeSessionId.value = session.id;
    activeChatTitle.value = session.title;
    messages.assignAll(session.messages);
    _scrollToBottom();
  }

  Future<void> deleteSession(AiChatSession session) async {
    recentSessions.removeWhere((s) => s.id == session.id);
    if (activeSessionId.value == session.id) {
      if (recentSessions.isNotEmpty) {
        selectSession(recentSessions.first);
      } else {
        startNewChat();
      }
    }
    await _persistSessions();
  }

  Future<void> sendMessage() async {
    final text = messageController.text.trim();
    if (text.isEmpty || isSendingMessage.value) return;

    if (openAiKey.value.isEmpty) {
      RSLTSAM.showSnack(message: "Loading AI key, please wait...");
      await fetchOpenAiKey();
      return;
    }

    messageController.clear();
    final historySnapshot = List<AiChatMessage>.from(messages);

    messages.add(AiChatMessage(text: text, isUser: true));
    await _syncCurrentSession(firstPrompt: text);
    _scrollToBottom();

    isSendingMessage.value = true;

    final List inputMessages = [
      {
        "role": "system",
        "content":
            "You are a helpful school AI Advisor. Answer clearly based strictly on the attached chapter PDF (${selectedChapter.value?.prTitle ?? bookName}). Keep answers concise and student-friendly.",
      },
      for (final msg in historySnapshot.take(10))
        {"role": msg.isUser ? "user" : "assistant", "content": msg.text},
      {
        "role": "user",
        "content": [
          if (currentPdfKey.value.isNotEmpty)
            {"type": "input_file", "file_id": currentPdfKey.value},
          {"type": "input_text", "text": text},
        ],
      },
    ];

    try {
      AiAdvisorRepo().callAskOpenAiApi(
        apiKey: openAiKey.value,
        reqData: {"model": "gpt-4.1-mini", "input": inputMessages},
        beforeSend: () {},
        onSuccess: (data) async {
          isSendingMessage.value = false;
          messages.add(
            AiChatMessage(
              text: data.isSuccess && (data.resObject ?? "").isNotEmpty
                  ? data.resObject!
                  : "Sorry, I couldn't generate an answer. Please try again.",
              isUser: false,
            ),
          );
          await _syncCurrentSession();
          _scrollToBottom();
        },
        onError: (error) async {
          isSendingMessage.value = false;
          messages.add(
            AiChatMessage(
              text:
                  "Something went wrong while contacting AI. Please try again.",
              isUser: false,
            ),
          );
          await _syncCurrentSession();
          _scrollToBottom();
        },
      );
    } catch (e) {
      isSendingMessage.value = false;
    }
  }

  Future<void> _syncCurrentSession({String? firstPrompt}) async {
    final idx = recentSessions.indexWhere((s) => s.id == activeSessionId.value);
    if (idx == -1) return;

    final existing = recentSessions[idx];
    final updatedTitle =
        existing.title == "New Chat" && (firstPrompt ?? "").isNotEmpty
        ? firstPrompt!
        : existing.title;

    activeChatTitle.value = updatedTitle;
    recentSessions[idx] = AiChatSession(
      id: existing.id,
      title: updatedTitle,
      messages: List<AiChatMessage>.from(messages),
    );
    recentSessions.refresh();
    await _persistSessions();
  }

  Future<void> _persistSessions() async {
    final chapterId = selectedChapter.value?.prId ?? 0;
    if (chapterId == 0) return;

    await AiAdvisorRepo().saveLocalChatHistory(
      bookId: bookId,
      chapterId: chapterId,
      sessions: recentSessions.toList(),
    );
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (chatScrollController.hasClients) {
        chatScrollController.animateTo(
          chatScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }
}
