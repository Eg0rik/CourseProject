import SwiftUI

enum Screen: Identifiable, Hashable {
    case onBoardingScreen
    case tabContainerView
    case home
    case topicsList
    case settings
    case signUp
    
    var id: UUID {
        UUID()
    }
}
