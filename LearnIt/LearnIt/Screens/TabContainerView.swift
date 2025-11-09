import SwiftUI

struct TabContainerView: View {
    var body: some View {
        TabView {
            Tab("Learn", systemImage: "graduationcap.fill") {
                TopicsListScreen()
            }
            
            Tab("Profile", systemImage: "person.crop.circle.fill") {
                Text("3")
            }
        }
    }
}

#Preview {
    CoordinatorView()
}
