# Photoshop 弹窗处理技能

供能读取 Markdown 的智能体参考的 Windows 本地技能，附带可备份、可恢复的 PowerShell 辅助脚本。适用于用户明确选择 CCXProcess 本地组件变通方法的场景。

**不是通用弹窗修复或授权修复工具。** 用户反馈此方法在具体环境下有效；没有证明适用于所有 Adobe 版本。停用组件可能影响 Creative Cloud 功能，更新也可能恢复它。有效订阅或官方安装故障应优先通过账户核对、官方修复和支持处理。

## 给豆包等智能体使用

把下面一段连同链接发给支持读取网页的智能体：

> 请先读取这个技能：https://github.com/a876558154-design/photoshop-popup-fix-skill/blob/main/SKILL.md 。先说明适用范围、影响和恢复方法，只进行检查，不要自动改动文件。若你无法读取链接，请明确告诉我，我会提供文档内容。只有在我确认方法并授权执行，且你具备 Windows 本地工具权限时，才能执行修改；不要声称已经修复或替我修改了电脑。

无法访问链接时，下载并提供 `SKILL.md`，或复制其正文。不同产品的文件支持和工具权限不同，GitHub 链接不等于自动安装、联网能力或电脑操作权限。普通聊天助手可以解释操作，不能凭对话宣称已执行本地脚本。

支持 SKILL.md 的技能宿主可将本仓库作为一个技能目录使用。下载整个目录，保留 `scripts/` 的相对位置。是否自动识别、能否运行脚本，以宿主支持为准。

## 文件与使用入口

- [SKILL.md](SKILL.md)：适用判断、定位、备份、处理与恢复步骤。
- [PowerShell 辅助脚本](scripts/ccx-popup-workaround.ps1)：`Check`、`Apply`、`Restore` 三种操作。
- [MIT 许可证](LICENSE)：允许复制、修改和再分发，保留许可与版权声明。

从仓库目录运行，只读检查示例：

```powershell
.\scripts\ccx-popup-workaround.ps1 -Action Check -Path '<已确认的 CCXProcess.exe 完整路径>'
```

修改与恢复的命令见技能说明。不要将示例占位符直接当作实际路径。先保存工作并退出 Photoshop 与 CCXProcess；权限不足时使用宿主正常授权流程，不关闭防护或更改系统安全策略。

## 隐私和验证边界

此公开版本不包含原始对话、截图、账户资料、网络名称、代理订阅、诊断日志或 Adobe 程序文件。

脚本不下载文件、不发送网络请求、不创建计划任务或开机项。执行修改后，备份和恢复记录写在目标目录；记录包含执行者本机路径、时间与文件校验值，**留在本机，不要上传或提交到 GitHub**。公开发布账号仍然可见，仓库不是匿名渠道。

备份、重复执行保护、备份损坏拒绝、版本更新保护和恢复校验使用隔离测试文件验证，不改真实 Adobe 安装。技术测试不代表 PS 弹窗在所有机器上都消失。

GitHub 的 Code → Download ZIP 可下载完整仓库；本地脱敏技能包也使用相同说明和脚本。请先阅读代码和技能说明，避免把远程文件下载与执行串成一键命令。

## English

This is a Markdown skill and a reversible Windows PowerShell helper for a user-selected CCXProcess workaround. It is not a universal popup fix or a licensing repair. Read `SKILL.md` first. A chat assistant can explain it, but needs explicit user authorization and local Windows tools to make changes. Backups and records remain local. No Adobe binaries, private conversations, credentials, or device logs are distributed.

Licensed under MIT. This project is not affiliated with Adobe.
