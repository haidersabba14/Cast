import SwiftUI
import ReplayKit

struct DashboardView: View {
    @State private var showHelp = false
    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.04, blue: 0.055).ignoresSafeArea()
            VStack(spacing: 24) {
                Image(systemName: "airplayvideo")
                    .font(.system(size: 54, weight: .light))
                    .foregroundStyle(.white)
                Text("HAIDER SCREEN CAST")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .tracking(2).foregroundStyle(.white)
                Text("Mirror your iPhone or iPad screen")
                    .foregroundStyle(.white.opacity(0.65))
                ReplayBroadcastPicker().frame(height: 52)
                Button { showHelp = true } label: {
                    Label("How to connect", systemImage: "info.circle")
                        .foregroundStyle(.white.opacity(0.8))
                }
                .alert("Start a broadcast", isPresented: $showHelp) {
                    Button("Got it", role: .cancel) { }
                } message: {
                    Text("Open the broadcast button, select HAIDER CAST, then open the receiver page on a compatible TV browser. The receiver transport is not yet connected in this starter build.")
                }
                Spacer()
                Text("A compatible receiver and network connection are required.")
                    .font(.footnote).multilineTextAlignment(.center)
                    .foregroundStyle(.white.opacity(0.45))
            }
            .padding(28)
        }
        .preferredColorScheme(.dark)
    }
}

struct ReplayBroadcastPicker: UIViewRepresentable {
    func makeUIView(context: Context) -> RPSystemBroadcastPickerView {
        let picker = RPSystemBroadcastPickerView(frame: .zero)
        picker.preferredExtension = "com.haidersabba.screencast.broadcast"
        picker.showsMicrophoneButton = true
        return picker
    }
    func updateUIView(_ uiView: RPSystemBroadcastPickerView, context: Context) { }
}
