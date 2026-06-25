# 创新实验第 14 周 - Flutter Hello World 个性化修改

## 项目简介

本项目是创新实验第 14 周的 Flutter 入门任务，完成了一个个性化的 Hello World 应用。

## 修改内容

1. **AppBar 标题**：修改为"张三的创新实验 Flutter 首页"
2. **主题颜色**：使用深紫色 (deepPurple) 作为主题色
3. **页面提示语**：添加个性化问候语
4. **个人信息卡片**：显示姓名、学号后四位和小组编号
5. **按钮文案**：修改为"完成一次打卡"
6. **计数含义**：显示"今日已完成任务次数"

## 运行方式

```bash
flutter pub get
flutter run
```

## 项目结构

```
.
├── lib/
│   └── main.dart          # 主应用入口
├── test/
│   └── widget_test.dart   # 测试文件
├── web/
│   ├── index.html         # Web 入口
│   └── manifest.json      # PWA 配置
├── pubspec.yaml           # 依赖配置
├── analysis_options.yaml  # 代码分析配置
└── README.md              # 项目说明
```

## 功能特点

- ✅ 个性化标题和主题色
- ✅ 显示个人信息（姓名、学号、小组）
- ✅ 打卡计数器功能
- ✅ 响应式页面布局
- ✅ Material Design 3 风格
