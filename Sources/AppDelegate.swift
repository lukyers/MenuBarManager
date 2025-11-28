import Cocoa

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusBarManager: StatusBarManager?

    func applicationDidFinishLaunching(_ notification: Notification) {
        // 隐藏 Dock 图标 (如果 Info.plist 未生效，可以通过代码尝试，但通常需要 Info.plist)
        NSApp.setActivationPolicy(.accessory)
        
        statusBarManager = StatusBarManager()
    }
}
