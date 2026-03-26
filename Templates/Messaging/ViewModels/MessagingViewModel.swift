import SwiftUI
import Combine

@MainActor
final class MessagingViewModel: ObservableObject {
    @Published var threads: [MessageThread] = MessageThread.sampleThreads
    @Published var activeThread: MessageThread?
    @Published var draftMessage: String = ""
    @Published var isTyping: Bool = false
    @Published var typingIndicator = TypingIndicator()
    @Published var isSending: Bool = false

    var sortedMessages: [ChatMessage] {
        activeThread?.messages.sorted { $0.timestamp < $1.timestamp } ?? []
    }

    func selectThread(_ thread: MessageThread) {
        activeThread = thread
    }

    func sendMessage() {
        let content = draftMessage.trimmingCharacters(in: .whitespaces)
        guard !content.isEmpty, var thread = activeThread else { return }

        let newMessage = ChatMessage(
            content: content,
            isFromCurrentUser: true,
            timestamp: Date()
        )
        thread.messages.append(newMessage)
        activeThread = thread

        if let idx = threads.firstIndex(where: { $0.id == thread.id }) {
            threads[idx] = thread
        }

        draftMessage = ""
        simulateReply(in: thread)
    }

    private func simulateReply(in thread: MessageThread) {
        typingIndicator = TypingIndicator(isTyping: true, participantName: thread.participantName)

        Task {
            try? await Task.sleep(nanoseconds: 1_500_000_000)
            typingIndicator = TypingIndicator()

            let replies = [
                "That's awesome! 🙌",
                "Totally agree with you on that.",
                "Let me check and get back to you!",
                "Sounds great, let's do it.",
                "I was thinking the same thing!"
            ]
            let replyContent = replies.randomElement() ?? "👍"
            let reply = ChatMessage(
                content: replyContent,
                isFromCurrentUser: false,
                timestamp: Date()
            )

            if var current = activeThread, current.id == thread.id {
                current.messages.append(reply)
                activeThread = current
                if let idx = threads.firstIndex(where: { $0.id == current.id }) {
                    threads[idx] = current
                }
            }
        }
    }
}
