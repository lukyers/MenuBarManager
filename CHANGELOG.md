# Changelog

All notable changes to MenuBarManager will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-11-28

### Added
- 🎯 **Initial Release** - MenuBarManager macOS 应用首次发布
- 🔄 **菜单栏图标管理** - 通过拖拽隐藏/显示菜单栏图标
- ⚡ **一键切换功能** - 点击管理器图标快速展开/折叠菜单栏
- ⚙️ **设置界面** - 简洁直观的首选项设置
- 🎨 **原生 macOS 设计** - 完美融入系统设计语言
- 💾 **状态持久化** - 自动保存用户的折叠/展开状态
- 🖱️ **右键菜单** - 快速访问设置和退出选项
- 📦 **DMG 安装包** - 提供简洁的拖拽安装体验

### Technical Details
- **Swift 6.2** - 使用最新 Swift 语言特性
- **SwiftUI + AppKit** - 现代化 UI 框架结合传统 macOS API
- **macOS 11.0+** - 支持 Big Sur 及更高版本
- **Universal Binary** - 同时支持 Intel 和 Apple Silicon Mac
- **LSUIElement** - 作为后台应用运行，不显示 Dock 图标
- **UserDefaults** - 使用系统偏好设置存储用户配置

### Features
- **状态栏管理器** - 核心功能模块，处理菜单栏图标的显示/隐藏
- **动态间距调整** - 智能调整菜单栏间距以隐藏图标
- **视觉反馈** - 清晰的 `>` / `<` 图标指示当前状态
- **分隔符显示** - `|` 分隔符帮助用户理解拖拽区域
- **键盘快捷键支持** - Command+拖拽重新排列图标

### Installation
- 提供 DMG 安装包，支持拖拽安装
- 干净简洁的 DMG 界面设计
- 自动化打包脚本 `package.sh`

---

## 版本规范说明

- **Major (主版本号)**: 不兼容的 API 修改
- **Minor (次版本号)**: 向下兼容的功能性新增  
- **Patch (修订号)**: 向下兼容的问题修正

### 更新类型说明

- `Added` - 新增功能
- `Changed` - 功能变更
- `Deprecated` - 即将废弃的功能
- `Removed` - 移除的功能
- `Fixed` - 问题修复
- `Security` - 安全性修复
