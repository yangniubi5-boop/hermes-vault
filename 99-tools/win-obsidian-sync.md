# Win电脑 Obsidian 同步设置

目标：在你电脑上用Obsidian看Gitee仓库里的笔记，自动拉取最新。

## 操作步骤

### 1. 装Git

去 https://git-scm.com/download/win 下载安装包，一路下一步装完

装完打开CMD或PowerShell（Win+R → 输入cmd → 回车），输以下命令看装没装好：

```
git --version
```
有版本号出来就对了

### 2. 配置Git账号（仅首次）

CMD里依次输两行（换成你的Gitee用户名和邮箱）：

```
git config --global user.name "你的Gitee用户名"
git config --global user.email "你Gitee绑定的邮箱"
```

### 3. 克隆仓库

CMD里执行：

```
cd C:\
git clone https://cucumber0604@gitee.com/cucumber0604/hermes-vault.git
```

会让你输Gitee密码，输完回车，仓库就克隆到 `C:\hermes-vault` 了

### 4. 装Obsidian

去 https://obsidian.md/download 下载Windows版安装包，装好打开

### 5. Obsidian里打开仓库

打开Obsidian → 左下角齿轮图标 → 管理仓库 → 打开文件夹为仓库 → 选 `C:\hermes-vault`

### 6. 装Obsidian Git插件

Obsidian界面左侧点设置（齿轮图标）→ 第三方插件 → 关闭安全模式 → 浏览社区插件 → 搜索框打 `Obsidian Git` → 点进去点安装 → 启用

### 7. 配置自动拉取

Obsidian设置 → Obsidian Git插件设置 → 往下翻找到下面两项，全部打开：

- `Pull updates on startup` → 勾上 ✅
- `Auto pull interval (minutes)` → 填 `60`

### 8. 重启Obsidian

关掉重新打开，等几秒Obsidian Git自动拉取一次新内容

能看见这篇笔记就说明同步成功

## 以后

每次开Obsidian自动拉取最新笔记，后台每60分钟自动拉一遍，不需要手动操作

## 如果换电脑

重复上面12345678就行
