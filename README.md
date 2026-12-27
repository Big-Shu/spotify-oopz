# Spotify × OOPZ 桌面启动器

在 Windows 上启动已安装的 Spotify 桌面版，再从 OOPZ 语音频道选择播放器作为伴奏音源。单个 CMD 文件，带中文窗口和系统托盘菜单。

**[下载启动器](https://github.com/Big-Shu/spotify-oopz/raw/refs/heads/main/Spotify-Desktop-OOPZ.cmd)** · [查看脚本源码](./Spotify-Desktop-OOPZ.cmd) · [反馈问题](https://github.com/Big-Shu/spotify-oopz/issues)

## 第一次使用

已在 Windows 11 上试用。需要 Windows PowerShell、OOPZ 电脑客户端和安装在 `%APPDATA%\Spotify\Spotify.exe` 的 Spotify 桌面版。其他安装路径和 Microsoft Store 版尚未适配。

1. 下载上面的脚本，确认文件后缀为 `.cmd`。也可以点仓库的 **Code → Download ZIP**，解压后使用。
2. 如果 Spotify 已经打开，从任务栏托盘右键退出。只关播放器窗口可能会让后台进程继续运行。
3. 双击 `Spotify-Desktop-OOPZ.cmd`，等待「桌面音乐」打开 Spotify。如果看到「已退出，启动桌面版」，确认 Spotify 已退出再点它。
4. **先暂停播放，保持 Spotify 窗口可见。** 在 OOPZ 进入语音频道，打开 **伴奏 → 更多音源**，选择 **Spotify Premium** 或对应的 Spotify 窗口。
5. 回到 Spotify 播放，调节 OOPZ 的伴奏音量，请频道里的朋友确认能否听到。确认后可以把启动器收起到托盘。

> 如果只想分享音乐，请避免选「全部音源」，以免把游戏声和通知声一起传出去。

启动时 CMD 黑窗口可能短暂闪现，随后会自动关闭。启动器会继续运行。

## 托盘操作

| 操作 | 结果 |
| --- | --- |
| 点击「桌面音乐」右上角的 × | 启动器隐藏到系统托盘 |
| 双击托盘里的「桌面音乐」图标 | 恢复窗口 |
| 右键图标 → 退出启动器 | 关闭启动器，保留 Spotify |

托盘图标可能和 Spotify 相同。将鼠标悬停在图标上，找提示为「桌面音乐」的那个。要停止分享，请在 OOPZ 里关闭伴奏。

## 常见问题

**音源列表没有 Spotify？** 播放时窗口名可能变成歌名。尝试暂停，恢复 Spotify 窗口，再关闭并重新打开「更多音源」。在测试环境中，暂停后曾出现 Spotify Premium。不同客户端版本的识别结果可能不同。

**启动器找不到播放器？** 在文件资源管理器地址栏输入 `%APPDATA%\Spotify`，确认存在 `Spotify.exe`。脚本不会安装或下载播放器。

**频道里的声音和本机不一样？** 脚本只启动播放器、管理窗口和托盘，不录音、不转码，也不控制 OOPZ 的传输音质。可先调低伴奏音量，检查频道音质设置。

## 工作方式与反馈

脚本用系统自带的 Windows PowerShell 和 Windows Forms 显示界面，以当前用户身份启动 Spotify。它不修改播放器、不读取登录凭据，也不主动发送网络请求。无需管理员权限。要移除启动器，退出后删除 CMD 文件即可。

这是社区工具，与 Spotify 和 OOPZ 无官方关联。请遵守所在平台的使用规则，仅分享你有权分享的内容。

反馈问题时请附上 Windows、Spotify 和 OOPZ 版本、复现步骤，以及暂停时音源列表显示的名称。截图请先遮挡账号、频道和聊天信息。
