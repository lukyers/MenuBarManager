import Cocoa

import SwiftUI

@MainActor
class StatusBarManager {
    private var mainItem: NSStatusItem
    private var separatorItem: NSStatusItem
    private var isCollapsed: Bool = true {
        didSet {
            UserDefaults.standard.set(isCollapsed, forKey: "isCollapsed")
        }
    }
    
    private var spacerItem: NSStatusItem
    private var menu: NSMenu!
    private var settingsWindow: NSWindow?

    init() {
        // Load state from UserDefaults
        isCollapsed = UserDefaults.standard.object(forKey: "isCollapsed") as? Bool ?? true
        
        // ... (existing init code)
        mainItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        // Set initial title based on loaded state
        mainItem.button?.title = isCollapsed ? ">" : "<"
        
        spacerItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        // Set initial length based on loaded state
        spacerItem.length = isCollapsed ? 10000 : 0
        
        separatorItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        separatorItem.button?.title = "|"
        
        setupActions()
    }
    
    private func setupActions() {
        mainItem.button?.target = self
        mainItem.button?.action = #selector(handleStatusItemClick)
        mainItem.button?.sendAction(on: [.leftMouseUp, .rightMouseUp])
        
        menu = NSMenu()
        let prefsItem = NSMenuItem(title: "首选项...", action: #selector(openSettings), keyEquivalent: ",")
        prefsItem.target = self
        menu.addItem(prefsItem)
        
        menu.addItem(NSMenuItem.separator())
        
        let quitItem = NSMenuItem(title: "退出", action: #selector(quitApp), keyEquivalent: "q")
        quitItem.target = self
        menu.addItem(quitItem)
    }
    
    @objc private func openSettings() {
        if settingsWindow == nil {
            let settingsView = SettingsView()
            settingsWindow = NSWindow(
                contentRect: NSRect(x: 0, y: 0, width: 300, height: 200),
                styleMask: [.titled, .closable, .miniaturizable],
                backing: .buffered, defer: false)
            settingsWindow?.center()
            settingsWindow?.title = "设置"
            settingsWindow?.contentView = NSHostingView(rootView: settingsView)
            settingsWindow?.isReleasedWhenClosed = false
        }
        
        settingsWindow?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
    
    @objc private func quitApp() {
        NSApp.terminate(nil)
    }
    
    @objc private func handleStatusItemClick() {
        let event = NSApp.currentEvent
        if event?.type == .rightMouseUp {
            menu.popUp(positioning: nil, at: NSEvent.mouseLocation, in: nil)
        } else {
            toggleState()
        }
    }
    
    private func toggleState() {
        isCollapsed.toggle()
        print("Toggle state changed. isCollapsed: \(isCollapsed)")
        
        if isCollapsed {
            // 折叠状态：隐藏图标
            // 意味着 Spacer 需要变宽，把左边的图标推走
            mainItem.button?.title = ">"
            animateSpacer(to: 10000) // 尝试一个大数值
            print("Collapsing: Spacer width set to 10000")
        } else {
            // 展开状态：显示图标
            // Spacer 宽度归零
            mainItem.button?.title = "<"
            animateSpacer(to: 0)
            print("Expanding: Spacer width set to 0")
        }
    }
    
    private func animateSpacer(to width: CGFloat) {
        // 简单的动画或直接设置
        // NSStatusItem 的 length 属性没有内置动画，但我们可以使用 Timer 模拟，或者直接设置
        spacerItem.length = width
    }
}
