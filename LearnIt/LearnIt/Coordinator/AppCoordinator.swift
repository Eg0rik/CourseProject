import SwiftUI

class AppCoordinator: ObservableObject {
    
    @Published var rootScreen: Screen = .home
    @Published var path: NavigationPath = NavigationPath()
    @Published var sheet: Screen?
    @Published var fullScreenCover: Screen?
    
    private let storage = MyUserDefaults()
    
    init() {
//        if storage.isOnBoardingCompleted {
//            rootScreen = .home
//        } else {
//            rootScreen = .onBoardingScreen
//        }
        rootScreen = .tabContainerView
    }
    
    func getRootView() -> some View {
        build(rootScreen)
    }
    
    func push(_ screen: Screen) {
        path.append(screen)
    }
    
    func presentSheet(_ sheet: Screen) {
        self.sheet = sheet
    }
    
    func setRoot(_ screen: Screen) {
        rootScreen = screen
        path.removeLast(path.count)
    }
    
    func presentFullScreenCover(_ fullScreenCover: Screen) {
        self.fullScreenCover = fullScreenCover
    }
    
    func pop() {
        path.removeLast()
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
    
    func dismissSheet() {
        self.sheet = nil
    }
    
    @ViewBuilder
    func build(_ route: Screen) -> some View {
        getScreen(route)
            .environmentObject(self)
            .navigationBarBackButtonHidden()
    }
}

private extension AppCoordinator {
    @ViewBuilder
    func getScreen(_ route: Screen) -> some View {
        switch route {
            case .signUp: SignUpScreen()
            case .onBoardingScreen: Text("settings")
            case .tabContainerView: TabContainerView()
            default: Text("No such screen")
        }
    }
}

#Preview {
    CoordinatorView()
}
