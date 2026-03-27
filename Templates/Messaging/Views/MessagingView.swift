import SwiftUI

struct MessagingView: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @StateObject private var viewModel = MessagingViewModel()

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var typography: ThemeTypography { theme.typography }
    private var layout: ThemeLayout { theme.layout }

    var body: some View {
        NavigationStack {
            if let thread = viewModel.activeThread {
                chatView(for: thread)
                    .navigationTitle(thread.participantName)
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            HStack(spacing: 4) {
                                Circle()
                                    .fill(thread.isOnline ? colors.success : colors.textMuted)
                                    .frame(width: 8, height: 8)
                                Text(thread.isOnline ? "Online" : "Offline")
                                    .font(typography.captionFont)
                                    .foregroundColor(thread.isOnline ? colors.success : colors.textMuted)
                            }
                        }
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("Chats") { viewModel.activeThread = nil }
                                .foregroundColor(colors.primary)
                        }
                    }
            } else {
                threadListView
                    .navigationTitle("Messages")
            }
        }
    }

    private var threadListView: some View {
        List(viewModel.threads) { thread in
            Button { viewModel.selectThread(thread) } label: {
                HStack(spacing: 12) {
                    ZStack(alignment: .bottomTrailing) {
                        Text(thread.participantInitials)
                            .font(typography.labelFont)
                            .foregroundColor(.white)
                            .frame(width: 44, height: 44)
                            .background(colors.primary)
                            .clipShape(Circle())
                        if thread.isOnline {
                            Circle().fill(colors.success).frame(width: 10, height: 10)
                                .overlay(Circle().stroke(colors.background, lineWidth: 2))
                        }
                    }
                    VStack(alignment: .leading, spacing: 2) {
                        Text(thread.participantName)
                            .font(typography.bodyFont)
                            .foregroundColor(colors.textPrimary)
                        if let last = thread.messages.last {
                            Text(last.content)
                                .font(typography.captionFont)
                                .foregroundColor(colors.textMuted)
                                .lineLimit(1)
                        }
                    }
                    Spacer()
                    if let last = thread.messages.last {
                        Text(last.timestamp.shortTimeString)
                            .font(typography.captionFont)
                            .foregroundColor(colors.textMuted)
                    }
                }
                .padding(.vertical, 4)
            }
            .buttonStyle(.plain)
            .listRowBackground(colors.surface)
        }
        .background(colors.background.ignoresSafeArea())
        .scrollContentBackground(.hidden)
    }

    private func chatView(for thread: MessageThread) -> some View {
        VStack(spacing: 0) {
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: layout.spacingSM) {
                        ForEach(viewModel.sortedMessages) { message in
                            MessageBubble(message: message)
                                .id(message.id)
                        }
                        if viewModel.typingIndicator.isTyping {
                            HStack {
                                TypingIndicatorView()
                                    .padding(.leading, layout.spacingMD)
                                Spacer()
                            }
                        }
                    }
                    .padding(layout.spacingMD)
                }
                .onChange(of: viewModel.sortedMessages.count) { _, _ in
                    if let last = viewModel.sortedMessages.last {
                        withAnimation { proxy.scrollTo(last.id, anchor: .bottom) }
                    }
                }
                .onChange(of: viewModel.typingIndicator.isTyping) { _, _ in
                    if let last = viewModel.sortedMessages.last {
                        withAnimation { proxy.scrollTo(last.id, anchor: .bottom) }
                    }
                }
            }

            // Input bar
            HStack(spacing: layout.spacingSM) {
                ThemedTextField("Message…", text: $viewModel.draftMessage)
                    .frame(minHeight: 44)

                Button(action: viewModel.sendMessage) {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 32))
                        .foregroundColor(viewModel.draftMessage.trimmingCharacters(in: .whitespaces).isEmpty ? colors.textMuted : colors.primary)
                }
                .disabled(viewModel.draftMessage.trimmingCharacters(in: .whitespaces).isEmpty)
                .buttonStyle(.plain)
            }
            .padding(layout.spacingMD)
            .background(colors.surface)
            .overlay(Rectangle().frame(height: 1).foregroundColor(colors.border), alignment: .top)
        }
        .background(colors.background.ignoresSafeArea())
    }
}

private struct MessageBubble: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    let message: ChatMessage

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }
    private var typography: ThemeTypography { theme.typography }
    private var layout: ThemeLayout { theme.layout }

    var body: some View {
        HStack {
            if message.isFromCurrentUser { Spacer(minLength: 60) }
            VStack(alignment: message.isFromCurrentUser ? .trailing : .leading, spacing: 2) {
                Text(message.content)
                    .font(typography.bodyFont)
                    .foregroundColor(message.isFromCurrentUser ? .white : colors.textPrimary)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(message.isFromCurrentUser ? colors.primary : colors.surface)
                    .cornerRadius(18)
                    .overlay(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(message.isFromCurrentUser ? Color.clear : colors.border, lineWidth: 1)
                    )
                Text(message.timestamp.shortTimeString)
                    .font(typography.captionFont)
                    .foregroundColor(colors.textMuted)
                    .padding(.horizontal, 4)
            }
            if !message.isFromCurrentUser { Spacer(minLength: 60) }
        }
    }
}

private struct TypingIndicatorView: View {
    @Environment(\.appTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @State private var animate = false

    private var colors: ThemeColors { theme.effectiveColors(for: colorScheme) }

    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<3, id: \.self) { i in
                Circle()
                    .fill(colors.textMuted)
                    .frame(width: 8, height: 8)
                    .scaleEffect(animate ? 1.2 : 0.8)
                    .animation(.easeInOut(duration: 0.5).repeatForever().delay(Double(i) * 0.15), value: animate)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(colors.surface)
        .cornerRadius(18)
        .onAppear { animate = true }
    }
}
