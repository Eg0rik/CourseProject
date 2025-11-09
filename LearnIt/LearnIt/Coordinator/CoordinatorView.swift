import SwiftUI

struct CoordinatorView: View {
    @StateObject var coordinator = AppCoordinator()
    
   // private let coreDataProvider = CoreDataProvider.shared

    var body: some View {
        ZStack {
            NavigationStack(path: $coordinator.path) {
                coordinator.getRootView()
                    .navigationDestination(for: Screen.self) { screen in
                        coordinator.build(screen)
                    }
                    .sheet(item: $coordinator.sheet) { sheet in
                        coordinator.build(sheet)
                    }
            }
        }
        //.environment(\.managedObjectContext, coreDataProvider.viewContext)
    }
}

#Preview {
    CoordinatorView()
}

