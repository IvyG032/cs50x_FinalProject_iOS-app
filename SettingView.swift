import SwiftUI

struct SettingView: View {

    @State private var selectedFrequency = "daily"

    var body: some View {
        NavigationStack{
            GroupBox{
                VStack(spacing: 12) {

                    Toggle("Notification", isOn: .constant(true))

                    Divider()

                    HStack {
                        Text("Remind me")
                        Spacer()
                        Picker("Frequency", selection: $selectedFrequency) {
                            Text("Every day").tag("daily")
                            Text("Every week").tag("weekly")
                            Text("Every month").tag("monthly")
                        }
                        .pickerStyle(.menu)
                        .accentColor(.blue)
                    }
                }
            }
            .navigationTitle("Setting")
            .navigationBarTitleDisplayMode(.inline)
            .padding()
        }
    }
}

#Preview {
    SettingView()
}

