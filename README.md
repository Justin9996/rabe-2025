# 拉贝日记

> 一款以约翰·拉贝（John Rabe）视角展开的叙事游戏。玩家在 1937 年南京的安全区内做出选择，见证一段不能被遗忘的历史。
>
> **南京大学 2025 EL 程序设计大赛 交互组 三等奖**

<!-- 演示 GIF 尚未生成。生成后取消下一行注释并把文件放到 assets/demo.gif -->
<!-- ![demo](assets/demo.gif) -->

## 背景与问题

1937 年冬，约翰·拉贝与留守南京的二十余位外国人建立了“南京安全区国际委员会”，在城内庇护了约 25 万中国平民。

这段历史在教科书里往往只有几行字。我想用一个可以**亲手操作**的形式，让人站到拉贝的位置上——不是旁观一段历史，而是在有限的时间与资源里做取舍。

## 项目概况与我的分工

本作品为**小组参赛作品**（南京大学 2025 EL 程序设计大赛 交互组）。团队使用 Godot 4 完成，全工程共 58 个 GDScript 脚本、37 个场景、11 张地图。

**本人主要负责游戏的地图建模与美术设计**：搭建游戏内的全部地图场景，并负责整体的美术呈现。

> 说明：剧本创作、对话系统集成、系统架构与着色器效果由团队成员共同完成。本仓库是整个团队作品的源码存档，用于展示该作品。

## 技术栈

`Godot 4` `GDScript` `Dialogic` `Shader` `地图与关卡设计` `美术设计`

## 结果

- **南京大学 2025 EL 程序设计大赛 交互组 三等奖**（小组作品）
- 完整作品含 11 张地图场景；全工程 58 个 GDScript 脚本、37 个场景文件、4 个自定义 shader

## 游戏效果展示

可前往[B站视频](https://www.bilibili.com/video/BV1dT7tzAENU/?spm_id_from=333.1387.favlist.content.click&vd_source=77b856e2538881522b02b7d625ac2e46)查看我们的效果呈现

## 参考与致谢

- [Dialogic](https://github.com/dialogic-godot/dialogic) — 对话系统插件
- 约翰·拉贝《拉贝日记》— 史料来源

## 如何运行

运行环境：**Godot 4.4**（`project.godot` 使用 Forward Plus 渲染）+ 第三方对话插件 **Dialogic 2**（Godot 4 版）。

> ⚠️ `.gitignore` 排除了 `addons/`，所以**仓库里没有附带 Dialogic 插件**；而 `project.godot` 的 autoload 引用了 `res://addons/dialogic/Core/DialogicGameHandler.gd`。没有插件时打开工程会报该 autoload 缺失。

步骤：

1. 从 Dialogic 官方发布页或 Godot AssetLib 下载兼容 Godot 4.4 的 Dialogic 2，放到工程的 `addons/dialogic/` 下。
2. 用 Godot 4.4 打开本目录（首次导入会生成 `.godot/` 缓存）。
3. 确认插件启用后按 F5 运行；主场景是 `res://main.tscn`。

不想装环境也可以直接看 [B 站演示视频](https://www.bilibili.com/video/BV1dT7tzAENU/)。
