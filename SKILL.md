---
name: zcode-provider-sync
description: 打开一次性「获取模型列表」选单窗口，勾选后写入 ZCode。用户要 CCS 那种下拉/勾选、不要常驻、不要手填模型 ID 时使用。
disable-model-invocation: true
---

# 获取模型列表

官方设置页没有获取按钮。本技能打开一个一次性窗口：选模型用列表，关掉窗口进程就退出，不占后台。

项目已放在（Linux 版）：

`~/.zcode/workspace/default/zcode-provider-sync`

## 打开

应用菜单/桌面「获取模型列表」，或终端：

```bash
~/.zcode/workspace/default/zcode-provider-sync/获取模型列表.sh
```

或直接：

```bash
python3 ~/.zcode/workspace/default/zcode-provider-sync/app.py
```

不要后台起 HTTP 服务，不要托盘。

## 窗口里

1. 左边点已有供应商，或「新建」。
2. 确认名称、API 格式、端点、Key。
3. 点「获取模型列表」。
4. 搜索，从下拉选择模型；选中后会自动实测图片、音频、视频输入能力并按真实结果勾选。
5. 去 ZCode 设置页刷新。关掉本窗口即结束。

## 完成标准

窗口里能看到拉到的模型并写入；关窗后 `pgrep -af "python3 app.py"` 没有残留进程。
