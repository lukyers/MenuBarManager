# MenuBarManager

一个简洁高效的 macOS 菜单栏管理工具，帮助您更好地组织和管理菜单栏图标。

## ✨ 特性

- 🎯 **菜单栏图标管理** - 通过拖拽轻松隐藏或显示菜单栏图标
- 🔄 **一键切换** - 点击管理器图标快速展开/折叠菜单栏
- ⚙️ **简洁设置** - 直观的设置界面，易于使用
- 🚀 **轻量级** - 占用系统资源极少，运行流畅
- 🎨 **原生设计** - 完美融入 macOS 系统设计语言

## 📥 安装

### 方法一：下载 DMG（推荐）

1. 从 [Releases](https://github.com/username/MenuBarManager/releases) 页面下载最新的 `MenuBarManager.dmg`
2. 双击打开 DMG 文件
3. 将 MenuBarManager 拖拽到 Applications 文件夹
4. 在 Applications 文件夹中双击启动应用

### 方法二：从源码构建

```bash
# 克隆仓库
git clone https://github.com/username/MenuBarManager.git
cd MenuBarManager

# 构建应用
swift build -c release

# 打包 DMG
./package.sh
```

## 🚀 使用方法

1. **启动应用** - 首次启动后，MenuBarManager 图标将出现在菜单栏右侧
2. **管理图标** - 按住 `⌘ Command` 键，拖拽菜单栏图标到分隔符 `|` 左侧以隐藏它们
3. **切换状态** - 点击 MenuBarManager 图标（`>` 或 `<`）来展开/折叠隐藏的图标
4. **访问设置** - 右键点击 MenuBarManager 图标选择"首选项"

### 快捷操作

- **左键点击** - 切换菜单栏展开/折叠状态
- **右键点击** - 打开上下文菜单（设置、退出）
- **⌘ + 拖拽** - 重新排列菜单栏图标

## ⚙️ 系统要求

- macOS 11.0 (Big Sur) 或更高版本
- 支持 Intel 和 Apple Silicon Mac

## 🛠 开发

### 技术栈

- **语言**: Swift 6.2
- **框架**: SwiftUI, AppKit
- **构建工具**: Swift Package Manager
- **最低版本**: macOS 11.0

### 项目结构

```
MenuBarManager/
├── Sources/
│   ├── main.swift          # 应用入口点
│   ├── AppDelegate.swift   # 应用委托
│   ├── StatusBarManager.swift  # 菜单栏管理核心
│   └── SettingsView.swift  # 设置界面
├── Info.plist             # 应用信息配置
├── Package.swift          # Swift 包配置
└── package.sh            # DMG 打包脚本
```

### 本地开发

```bash
# 克隆项目
git clone https://github.com/username/MenuBarManager.git
cd MenuBarManager

# 运行开发版本
swift run

# 构建 Release 版本
swift build -c release

# 创建 DMG 安装包
./package.sh
```

## 🤝 贡献

欢迎贡献代码！请遵循以下步骤：

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 创建 Pull Request

## 📝 更新日志

查看 [CHANGELOG.md](CHANGELOG.md) 了解详细的版本更新历史。

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 🙏 致谢

- 感谢 Apple 提供优秀的 macOS 开发框架
- 感谢开源社区的支持和贡献

## 📞 支持

如果您遇到问题或有功能建议，请：

- 查看 [Issues](https://github.com/username/MenuBarManager/issues) 页面
- 创建新的 Issue 描述问题或建议
- 参与 Discussions 讨论

---

**MenuBarManager** - 让您的 macOS 菜单栏更加整洁有序 ✨
