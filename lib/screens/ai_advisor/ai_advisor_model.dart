class AiChapterModel {
  final int prId;
  final String prTitle;

  AiChapterModel({
    required this.prId,
    required this.prTitle,
  });

  factory AiChapterModel.fromJson(Map<String, dynamic> json) {
    return AiChapterModel(
      prId: int.tryParse((json["PR_ID"] ?? "0").toString()) ?? 0,
      prTitle: (json["PR_TITLE"] ?? "").toString(),
    );
  }
}

class AiKeyModel {
  final bool prAiIsActive;
  final String prAiKey;

  AiKeyModel({
    required this.prAiIsActive,
    required this.prAiKey,
  });

  factory AiKeyModel.fromJson(Map<String, dynamic> json) {
    return AiKeyModel(
      prAiIsActive: json["PR_AI_IS_ACTIVE"] == true,
      prAiKey: (json["PR_AI_KEY"] ?? "").toString(),
    );
  }
}

class AiChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  AiChatMessage({
    required this.text,
    required this.isUser,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  factory AiChatMessage.fromJson(Map<String, dynamic> json) {
    return AiChatMessage(
      text: (json["text"] ?? "").toString(),
      isUser: json["isUser"] == true,
      timestamp: DateTime.tryParse((json["timestamp"] ?? "").toString()) ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    "text": text,
    "isUser": isUser,
    "timestamp": timestamp.toIso8601String(),
  };
}

class AiChatSession {
  final String id;
  final String title;
  final List<AiChatMessage> messages;

  AiChatSession({
    required this.id,
    required this.title,
    required this.messages,
  });

  factory AiChatSession.fromJson(Map<String, dynamic> json) {
    final rawMsgs = json["messages"];
    final List<AiChatMessage> parsedMsgs = [];
    if (rawMsgs is List) {
      for (final item in rawMsgs) {
        if (item is Map) {
          parsedMsgs.add(
            AiChatMessage.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return AiChatSession(
      id: (json["id"] ?? "").toString(),
      title: (json["title"] ?? "New Chat").toString(),
      messages: parsedMsgs,
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "messages": messages.map((m) => m.toJson()).toList(),
  };
}
