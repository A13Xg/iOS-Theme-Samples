import Foundation

struct OnboardingState {
    var currentPageIndex: Int = 0
    var isCompleted: Bool = false

    var isLastPage: Bool = false // computed at use site based on pages count

    mutating func advance(pagesCount: Int) {
        if currentPageIndex < pagesCount - 1 {
            currentPageIndex += 1
        } else {
            isCompleted = true
        }
    }

    mutating func skip() {
        isCompleted = true
    }
}
