import SwiftUI

struct SettingsView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("菜单栏管理器设置")
                .font(.headline)
            
            Text("使用说明：\n按住 Command (⌘) 键将图标拖动到\n分隔符 (|) 的左侧以隐藏它们。")
                .multilineTextAlignment(.center)
                .padding()
            
            Button("退出应用") {
                NSApp.terminate(nil)
            }
            .keyboardShortcut("q")
        }
        .padding()
        .frame(width: 300, height: 200)
    }
}
