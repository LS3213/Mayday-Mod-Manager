# 发布约定

正式版管理器使用 `manager-v<版本>`，功能模组使用 `<包ID>-v<版本>`，各自独立更新。

| 当前发布 | 标签 | 附件 |
| --- | --- | --- |
| 正式版管理器 | `manager-v2.1.0` | `Mayday-MOD-Manager-Full-2.1.0.zip` 与 `SHA256SUMS.txt` |

## 准备附件

在 PowerShell 7 中，用下列命令验证构建 ZIP 并准备原样分发的附件及 SHA-256。

```powershell
pwsh ./scripts/Prepare-Release.ps1 -ManagerZip '<构建 ZIP 的绝对路径>'
```

输出位于 `dist/manager-v2.1.0/`。发布说明应包含 Windows、Unity 运行时、已验证的游戏 Build、安装方式及测试范围。发布后核对在线附件的 SHA-256，并同步 `catalog.json`、首页和其他语言页面的下载链接。二进制附件放在 Releases。

历史存档包的准备仍可使用 `-SaveOnly -SavePackage '<路径>'`。历史包留在自己的标签下，供查阅。
