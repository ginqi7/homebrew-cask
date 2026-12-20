# homebrew-cask

个人 Homebrew Cask tap，收录官方 homebrew-cask 里没有的 macOS 应用。

## 安装 tap

```bash
brew tap ginqi7/cask
```

或直接使用本地路径：

```bash
brew tap ginqi7/cask /path/to/homebrew-cask
```

## 安装应用

```bash
brew install --cask ginqi7/cask/qview
```

已安装的 cask 更新：

```bash
brew update
brew upgrade --cask
```

## 收录的 Cask

| Cask | 应用 | 说明 |
| --- | --- | --- |
| `fcitx5-rime` | Fcitx5 Rime macOS | fcitx5 macOS 安装器（Rime 输入法） |
| `font-tsanger-jinkai04-w04` | 仓耳今楷04-W04 | 中文字体 |
| `hhkb-studio-keymap-tool` | HHKB Studio Keymap Tool | HHKB Studio 键盘改键工具（pkg 安装） |
| `hopiris` | Hopiris | sing-box 菜单栏伴侣工具 |
| `ikey-mouse` | iKeyMouse | 键鼠辅助工具 |
| `qview` | qView | 轻量极简图片浏览器 |
| `recontrol` | Recontrol | 用游戏手柄控制 macOS |
| `revpdf` | RevPDF | 注重隐私的 PDF 编辑器 |
| `rex` | Rex | 基于 libghostty 的终端，支持跨设备持久会话 |
| `sideloadly` | Sideloadly | iOS 应用侧载工具 |
| `smartmediacutter` | Smart Media Cutter | 快速精确的视频剪切工具 |
| `tinykoe` | TinyKoe | 极简 macOS 按住说话听写工具（missuo 出品） |
| `supercharge-trial` | Supercharge Trial | Supercharge 试用版 |
| `wechat@3.8.10` | WeChat 3.8.10 | 微信指定历史版本 |

> 部分 cask 未提供 `livecheck`，`brew upgrade` 时可能不会自动发现新版本，需手动修改 `version` / `sha256`。

## 新增 cask

1. 在 `Casks/` 下创建 `应用名.rb`，文件名用 kebab-case（如 `my-app.rb`）：

   ```ruby
   cask "my-app" do
     version "1.0.0"
     sha256 "下载文件的 SHA256"

     url "https://example.com/MyApp-#{version}.dmg"
     name "My App"
     desc "一句话描述"
     homepage "https://example.com/"

     app "My App.app"
   end
   ```

2. 计算校验和：

   ```bash
   shasum -a 256 ~/Downloads/MyApp-1.0.0.dmg
   ```

3. 校验语法并试装：

   ```bash
   brew style Casks/my-app.rb
   brew audit --cask --new Casks/my-app.rb
   brew install --cask ./Casks/my-app.rb
   ```

## 目录结构

```
.
└── Casks/          # 所有 cask 定义（*.rb）
```
