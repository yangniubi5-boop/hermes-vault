---
title: 鸿蒙Obsidian同步设置（Obsidian Git插件）

# 鸿蒙系统 Obsidian 同步

目标：手机Obsidian自动从Gitee拉取最新笔记，打开就是最新的。

## 前置条件

Hermes每天5点自动推送笔记到 Gitee `cucumber0604/hermes-vault`，你只需要手机端拉取。

## 操作步骤

### 1. 装Obsidian

华为应用市场搜 **Obsidian** 装上

如果搜不到就去官网 https://obsidian.md/download 下APK手动装

### 2. 装Termux（用于首次clone）

华为应用市场搜 **Termux**，装不上就去酷安或官网下APK

这是Android/HarmonyOS上的终端模拟器 只用来跑一次git clone

### 3. Termux里clone仓库

打开Termux，依次执行：
```
pkg update && pkg install git -y
git clone https://cucumber0604@Gitee.com/cucumber0604/hermes-vault.git /storage/emulated/0/Documents/hermes-vault
```
输Gitee密码（或者用personal access token）

clone完Termux就可以关了，不差空间的话留着也行

### 4. Obsidian里打开仓库

打开Obsidian → 左下角齿轮 → 管理仓库 → 打开文件夹为仓库 → 选 `Documents/hermes-vault`

### 5. 装Obsidian Git插件

Obsidian设置 → 第三方插件 → 关闭安全模式 → 浏览社区插件 → 搜 **Obsidian Git** → 安装并启用

### 6. 配置自动pull

Obsidian设置 → Obsidian Git插件设置 → 找到以下选项并勾选：

- `Pull updates on startup` ✓
- `Auto pull interval (minutes)` 填 `60`

这样每次打开Obsidian自动拉取最新，运行每隔60分钟也会自动拉一次

### 7. 验证

Obsidian打开后看看 `99-tools/mobile-sync-setup.md` 有没有这篇笔记，能看见说明同步成功

## 以后怎么用

- 打开Obsidian就能看到最新内容，后台每60分钟自动pull
- 嫌间隔久就设成15分钟
- Obsidian Git插件默认只拉不推，放心用

## 如果换手机

重新走一遍123456就行
