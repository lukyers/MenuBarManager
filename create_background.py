#!/usr/bin/env python3

import sys
from PIL import Image, ImageDraw, ImageFont
import math

def create_dmg_background():
    """
    创建现代化、美观的 DMG 背景图片
    采用 macOS 设计语言和最佳实践
    """
    # 设置画布尺寸
    width, height = 600, 400
    
    # 创建高质量的渐变背景
    image = Image.new('RGB', (width, height), (255, 255, 255))
    draw = ImageDraw.Draw(image)
    
    # 创建现代化的径向渐变背景
    center_x, center_y = width // 2, height // 2
    max_radius = math.sqrt(center_x**2 + center_y**2)
    
    for y in range(height):
        for x in range(width):
            # 计算到中心的距离
            distance = math.sqrt((x - center_x)**2 + (y - center_y)**2)
            # 计算渐变比例
            ratio = distance / max_radius
            
            # 创建从中心白色到边缘浅灰的径向渐变
            r = int(255 - ratio * 25)
            g = int(255 - ratio * 25) 
            b = int(255 - ratio * 25)
            
            # 确保颜色值在有效范围内
            r = max(230, min(255, r))
            g = max(230, min(255, g))
            b = max(230, min(255, b))
            
            image.putpixel((x, y), (r, g, b))
    
    # 重新获取 draw 对象
    draw = ImageDraw.Draw(image)
    
    # 添加顶部品牌色彩条 - macOS 蓝色
    brand_color = (0, 122, 255)
    draw.rectangle([0, 0, width, 4], fill=brand_color)
    
    # 添加底部微妙的阴影效果
    shadow_color = (220, 220, 220)
    draw.rectangle([0, height-2, width, height], fill=shadow_color)
    
    # 尝试加载现代系统字体
    try:
        # macOS San Francisco 字体
        title_font = ImageFont.truetype("/System/Library/Fonts/SF-Pro-Display-Bold.otf", 36)
        subtitle_font = ImageFont.truetype("/System/Library/Fonts/SF-Pro-Text-Regular.otf", 20)
        instruction_font = ImageFont.truetype("/System/Library/Fonts/SF-Pro-Text-Regular.otf", 16)
    except:
        try:
            # 备用现代字体
            title_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 36)
            subtitle_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 20)
            instruction_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 16)
        except:
            # 默认字体
            title_font = ImageFont.load_default()
            subtitle_font = ImageFont.load_default()
            instruction_font = ImageFont.load_default()
    
    # 添加应用标题 - 使用品牌色
    title = "MenuBarManager"
    title_bbox = draw.textbbox((0, 0), title, font=title_font)
    title_width = title_bbox[2] - title_bbox[0]
    title_x = (width - title_width) // 2
    draw.text((title_x, 45), title, fill=brand_color, font=title_font)
    
    # 添加副标题
    subtitle = "菜单栏管理器"
    subtitle_bbox = draw.textbbox((0, 0), subtitle, font=subtitle_font)
    subtitle_width = subtitle_bbox[2] - subtitle_bbox[0]
    subtitle_x = (width - subtitle_width) // 2
    draw.text((subtitle_x, 85), subtitle, fill=(120, 120, 120), font=subtitle_font)
    
    # 添加安装说明 - 更好的视觉层次
    instruction1 = "拖拽到 Applications 文件夹以安装"
    instruction1_bbox = draw.textbbox((0, 0), instruction1, font=instruction_font)
    instruction1_width = instruction1_bbox[2] - instruction1_bbox[0]
    instruction1_x = (width - instruction1_width) // 2
    draw.text((instruction1_x, 320), instruction1, fill=(80, 80, 80), font=instruction_font)
    
    # 英文说明
    instruction2 = "Drag to Applications folder to install"
    instruction2_bbox = draw.textbbox((0, 0), instruction2, font=instruction_font)
    instruction2_width = instruction2_bbox[2] - instruction2_bbox[0]
    instruction2_x = (width - instruction2_width) // 2
    draw.text((instruction2_x, 345), instruction2, fill=(140, 140, 140), font=instruction_font)
    
    # 绘制现代化的拖拽箭头
    arrow_color = (100, 150, 255)  # 浅蓝色箭头
    arrow_y = 200
    
    # 绘制流畅的曲线箭头
    # 箭头起点和终点
    start_x, end_x = 180, 420
    
    # 绘制箭头主体 - 使用更粗的线条
    draw.line([(start_x, arrow_y), (end_x - 15, arrow_y)], fill=arrow_color, width=3)
    
    # 绘制箭头头部 - 更大更明显
    arrow_points = [
        (end_x, arrow_y),
        (end_x - 20, arrow_y - 10),
        (end_x - 20, arrow_y + 10)
    ]
    draw.polygon(arrow_points, fill=arrow_color)
    
    # 在箭头上方添加"拖拽"提示
    drag_text = "拖拽 →"
    drag_bbox = draw.textbbox((0, 0), drag_text, font=instruction_font)
    drag_width = drag_bbox[2] - drag_bbox[0]
    drag_x = (start_x + end_x - drag_width) // 2
    draw.text((drag_x, arrow_y - 35), drag_text, fill=arrow_color, font=instruction_font)
    
    # 添加现代化的图标占位符提示
    # 应用程序图标区域
    app_icon_x, app_icon_y = 100, 200
    icon_size = 64
    
    # 绘制圆角矩形作为图标占位符
    corner_radius = 12
    app_rect = [
        app_icon_x - icon_size//2, app_icon_y - icon_size//2,
        app_icon_x + icon_size//2, app_icon_y + icon_size//2
    ]
    
    # 绘制带圆角的占位符
    draw.rounded_rectangle(app_rect, radius=corner_radius, outline=(180, 180, 180), width=2)
    draw.rounded_rectangle(
        [app_rect[0]+2, app_rect[1]+2, app_rect[2]-2, app_rect[3]-2], 
        radius=corner_radius-2, fill=(245, 245, 245)
    )
    
    # Applications 文件夹图标区域
    apps_icon_x, apps_icon_y = 500, 200
    apps_rect = [
        apps_icon_x - icon_size//2, apps_icon_y - icon_size//2,
        apps_icon_x + icon_size//2, apps_icon_y + icon_size//2
    ]
    
    # 绘制 Applications 文件夹样式
    draw.rounded_rectangle(apps_rect, radius=corner_radius, outline=(180, 180, 180), width=2)
    draw.rounded_rectangle(
        [apps_rect[0]+2, apps_rect[1]+2, apps_rect[2]-2, apps_rect[3]-2], 
        radius=corner_radius-2, fill=(240, 248, 255)
    )
    
    # 在图标区域添加文字标识
    try:
        icon_font = ImageFont.truetype("/System/Library/Fonts/SF-Pro-Text-Medium.otf", 14)
    except:
        icon_font = instruction_font
    
    # 应用程序标签
    app_label = "应用程序"
    app_label_bbox = draw.textbbox((0, 0), app_label, font=icon_font)
    app_label_width = app_label_bbox[2] - app_label_bbox[0]
    app_label_x = app_icon_x - app_label_width // 2
    draw.text((app_label_x, app_icon_y + 45), app_label, fill=(100, 100, 100), font=icon_font)
    
    # Applications 标签
    apps_label = "Applications"
    apps_label_bbox = draw.textbbox((0, 0), apps_label, font=icon_font)
    apps_label_width = apps_label_bbox[2] - apps_label_bbox[0]
    apps_label_x = apps_icon_x - apps_label_width // 2
    draw.text((apps_label_x, apps_icon_y + 45), apps_label, fill=(100, 100, 100), font=icon_font)
    
    # 保存高质量图片
    image.save("background.png", "PNG", dpi=(72, 72), optimize=True)
    print("✅ 现代化 DMG 背景图片创建成功!")
    print(f"   尺寸: {width}x{height} 像素")
    print("   特性: 径向渐变背景、品牌色彩、现代字体、流畅箭头")

def main():
    """主函数"""
    try:
        create_dmg_background()
    except ImportError:
        print("❌ 错误: 需要安装 Pillow 库")
        print("请运行: pip3 install Pillow")
        sys.exit(1)
    except Exception as e:
        print(f"❌ 创建背景图片时出错: {e}")
        sys.exit(1)

if __name__ == "__main__":
    main()
