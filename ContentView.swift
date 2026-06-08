import SwiftUI
import SwiftData

struct ContentView: View {

    @State private var showSplash = true
    @Query var tasks: [Task]

    var body: some View{

        TabView{
            HomeView()
                .tabItem{
                    Label("Home", systemImage: "book")
                }

            SettingView()
                .tabItem{
                    Label("Setting", systemImage: "gear")
                }

        }
    }
}

#Preview {
    ContentView()
}
