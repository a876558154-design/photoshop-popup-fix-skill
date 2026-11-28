---
name: photoshop-popup-fix
description: 在用户明确选择 CCXProcess 本地组件方法时，协助处理 Windows Photoshop 反复弹窗，提供原件备份、处理、验证和恢复，不修改网络配置。
license: MIT
metadata:
  version: "1.0.0"
---
# Photoshop 弹窗处理

## 目标与适用范围

针对用户明确选择的 **CCXProcess 本地组件方法**处理 Photoshop 反复弹窗。核心做法：备份目标 `CCXProcess.exe`，用同名空文件使该组件无法启动，重启 Photoshop 后观察效果；出现副作用时恢复原件。

这是具体环境下由用户反馈有效的变通方法；公开版本不包含个人测试日期或原始对话。没有证据证明适用所有版本、永久有效或修复软件授权。可能影响 Creative Cloud 相关功能，软件更新可能恢复该组件。

用户若只有“弹窗”二字，先确认弹窗内容和目标版本，不能自动假设所有弹窗都由 CCXProcess 引起。若涉及有效订阅失效或官方安装损坏，应先核对账户与官方安装来源，不把停用组件当作授权修复。

## 处理原则

- 用户已明确要求执行本方法时，检查后直接推进；用户只要求解释或生成技能时，不改电脑。
- 只处理确认属于 Adobe Creative Cloud Experience 的 `CCXProcess.exe`，不删除整个 Adobe 目录，不替换 Photoshop.exe，不封禁共享 WebView。
- 不修改 hosts、代理、混合配置、防火墙、服务启动项和注册表。
- 原文件备份不可覆盖；不要用下载来的不明 exe 替代原件。
- 用户必须先保存工作并完全退出 Photoshop。不要强杀 Photoshop 或其他正在编辑的应用。

## 具体步骤

### 1. 定位文件

Windows 中先检查以下候选路径，它们是候选，不保证全部存在：

```text
C:\Program Files (x86)\Adobe\Adobe Creative Cloud Experience\CCXProcess.exe
C:\Program Files\Adobe\Adobe Creative Cloud Experience\CCXProcess.exe
C:\Program Files (x86)\Common Files\Adobe\Adobe Creative Cloud Experience\CCXProcess.exe
C:\Program Files\Common Files\Adobe\Adobe Creative Cloud Experience\CCXProcess.exe
```

路径不存在时，从正在运行的 CCXProcess 读取实际可执行路径，或在用户指定的 Adobe 安装目录内查找。不要无限扫描整机。存在多个版本时，结合实际运行路径确认目标，不能批量替换所有版本。

检查目标完整路径、文件大小与签名信息。目标已经是空文件时，不再重复备份或覆盖；先确认是否由用户之前执行过该方法。用户反馈已稳定时保持现状，不再次处理。

### 2. 保存工作并检查

确认用户已保存并退出 PS。使用附带脚本检查目标：

```powershell
& "<技能目录>\scripts\ccx-popup-workaround.ps1" -Action Check -Path "<已确认的 CCXProcess.exe 完整路径>"
```

脚本不会主动停止 CCXProcess。它仍在运行时，先让用户退出对应 Adobe 后台组件，再检查。不要因为文件占用而自动结束全部 Adobe 进程。

### 3. 备份并处理

仅在用户授权执行且 PS、CCXProcess 均已退出后，通过宿主批准的文件写入机制运行：

```powershell
& "<技能目录>\scripts\ccx-popup-workaround.ps1" -Action Apply -Path "<已确认的 CCXProcess.exe 完整路径>"
```

该操作需要目标目录写入权限；权限不足时使用宿主正常审批机制，不修改目录权限、不关闭安全软件。

脚本会：

1. 将原文件备份到同目录的 `CCXProcess.exe.popup-fix-backup`，记录 SHA-256。
2. 校验备份与原文件一致。
3. 将目标改为同名零字节文件。
4. 验证目标确实为零字节，返回备份和恢复信息。

已有备份或记录时停止，避免把空文件覆盖为“原件备份”。人工恢复或版本更新后也须重新核对，不盲目重跑。

### 4. 重启并验收

让用户按平时方式打开 Photoshop，覆盖原先弹窗触发时长与操作，检查打开文档、保存、导出和用户依赖的 Creative Cloud 功能。

必须分别报告：

- 文件处理是否完成、备份在哪里；
- 用户是否实际重启并观察；
- 是否仍有弹窗及是否有功能异常。

文件变成零字节只能证明组件处理完成，不能报告“永久解决”。用户确认一段时间未再弹窗后，才记录为该用户的使用结果。

## 恢复方法

如 Creative Cloud 功能异常、弹窗仍然出现，或用户要求撤销，保存工作并退出 PS 及 CCXProcess 后运行：

```powershell
& "<技能目录>\scripts\ccx-popup-workaround.ps1" -Action Restore -Path "<同一个 CCXProcess.exe 完整路径>"
```

脚本仅在备份校验通过、目标仍为本方法的空文件时恢复，不覆盖软件更新生成的新版本。保留备份及记录供复核。没有备份时，不从网络随意下载可执行文件，使用用户原始安装包或官方修复流程。

## 无效或出现不同问题时

如果 CCXProcess 不存在、路径无法确认，或执行后仍弹窗，停止此方法并恢复；收集弹窗原文、版本与安装来源，再决定后续处理。不要在这个技能中追加 hosts 大列表、全局防火墙、换代理客户端或移动共享目录等无关试验。

## 输出

简短说明处理结果、备份位置、验证情况和恢复入口。公开分享结果时不包含账户、订阅地址、密钥或原始日志。
