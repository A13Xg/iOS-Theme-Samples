import Foundation

enum MessageStatus {
    case sending, sent, delivered, read, failed
}

struct ConversationParticipant: Identifiable {
    let id = UUID()
    let name: String
    let initials: String
    var isOnline: Bool
    var lastSeen: Date?
}

struct TypingIndicator {
    var isTyping: Bool = false
    var participantName: String = ""
}
