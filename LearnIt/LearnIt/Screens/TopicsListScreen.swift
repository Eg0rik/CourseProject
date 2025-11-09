import SwiftUI



struct TopicsListScreen: View {
    
    @State private var dataSource = [Topic]()
    
    var body: some View {
        ScrollView {
            topicCells
        }
    }
}

private extension TopicsListScreen {
    var topicCells: some View {
        VStack(spacing: 12) {
//            topicCells
        }
    }
}

#Preview {
    CoordinatorView()
}
