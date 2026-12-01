
import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            QuizView()
                .tabItem { Label("Quiz", systemImage: "flag.checkered") }
            
            ExploreView()
                .tabItem { Label("Explore", systemImage: "globe")
                }
        }.tint(.fqAccent) }
}
#Preview {
    ContentView()
}
