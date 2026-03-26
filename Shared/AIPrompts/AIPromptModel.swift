import Foundation

// MARK: - Prompt Category
enum PromptCategory: String, CaseIterable, Identifiable {
    case layout = "Layout"
    case interaction = "Interaction"
    case dataLoading = "Data & Loading"
    case forms = "Forms & Validation"
    case navigation = "Navigation"
    case animation = "Animation"
    case accessibility = "Accessibility"
    case theming = "Theming"
    case combining = "Combining Prompts"

    var id: String { rawValue }
    var systemImage: String {
        switch self {
        case .layout: return "rectangle.3.group"
        case .interaction: return "hand.tap"
        case .dataLoading: return "arrow.down.circle"
        case .forms: return "checkmark.rectangle"
        case .navigation: return "arrow.right.circle"
        case .animation: return "sparkles"
        case .accessibility: return "accessibility"
        case .theming: return "paintpalette"
        case .combining: return "link.circle"
        }
    }
}

// MARK: - AI Prompt Model
struct AIPrompt: Identifiable, Hashable {
    /// Unique identifier for this prompt
    let id: String
    /// Short display title shown in the list
    let title: String
    /// One-sentence summary shown in cards
    let summary: String
    /// The full, ready-to-paste AI prompt text, already contextualized to the template + theme
    let promptText: String
    /// Template this prompt belongs to. `nil` = cross-cutting / all templates
    let templateID: String?
    /// Theme IDs this prompt is specifically tailored for (empty = works with any theme)
    let themeIDs: [String]
    /// Functional category
    let category: PromptCategory
    /// Searchable tags
    let tags: [String]
    /// IDs of prompts that combine well with this one
    let relatedPromptIDs: [String]

    // MARK: Hashable
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
    static func == (lhs: AIPrompt, rhs: AIPrompt) -> Bool { lhs.id == rhs.id }
}

// MARK: - Prompt Filter
struct PromptFilter: Equatable {
    var templateID: String?
    var category: PromptCategory?
    var searchText: String = ""

    var isActive: Bool { templateID != nil || category != nil || !searchText.isEmpty }
}

// MARK: - Combined Prompt
/// Represents two or more prompts merged into a single composite prompt
struct CombinedPrompt: Identifiable {
    let id: String
    let title: String
    let prompts: [AIPrompt]

    /// Merges the selected prompts into one coherent composite prompt ready to paste
    var mergedText: String {
        let intro = """
        You are an expert iOS/SwiftUI developer. Implement the following features together \
        in a single, cohesive SwiftUI view. Combine them naturally so the result feels \
        integrated, not bolted on. Requirements:

        """
        let sections = prompts.enumerated().map { idx, p in
            "## Requirement \(idx + 1): \(p.title)\n\(p.promptText)"
        }.joined(separator: "\n\n")
        return intro + sections
    }
}
