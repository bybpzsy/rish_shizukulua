# rish_shizukulua

一个在 **AndLua** 中调用 [Shizuku](https://shizuku.rikka.app/) 提供的 `rish` shell 的简单示例。

此脚本会查找包含 `rish_shizuku.dex` 的目录，把同目录中的 `rish` 和 `rish_shizuku.dex` 复制到当前应用的私有文件目录中，再通过 Shizuku 执行示例命令。

## 功能说明

- 扫描 `/storage/emulated/0/` 下的一级目录，但排除 Android 系列目录
- 弹出目录选择框
- 将 `rish` 和 `rish_shizuku.dex` 复制到当前应用的 `files` 目录
- 为复制后的文件设置可执行权限
- 启动 Shizuku 并尝试执行 `rish`
- 执行示例命令，将输出写入 `/storage/emulated/0/wdx.log`

示例命令会列出：

```text
/storage/emulated/0/Android/data/
```

并将命令结果保存到 `wdx.log`，随后由脚本读取并通过 `print` 输出。

## 环境要求

- 支持 LuaJ、Java 类绑定和 `os.execute` 的 AndLua 环境
- 已安装 Shizuku，并已授予目标应用相应权限
- 设备已授予目标应用外部存储读取和写入权限
- 存在包含以下文件的目录：
  - `rish`
  - `rish_shizuku.dex`

仓库中的脚本还会尝试启动以下应用：

- `moe.shizuku.privileged.api`：Shizuku
- `com.gamelua.manalua`：AndLua 管理器或目标应用

如果设备上没有对应包名，启动调用不会生效。

## 使用方法

1. 在 AndLua 中运行 `rish_shizuku.lua`。
2. 等待脚本弹出目录选择框。
3. 选择包含 `rish` 和 `rish_shizuku.dex` 的目录。
4. 根据提示在 Shizuku 中确认授权。
5. 查看应用控制台中的输出以及 `/storage/emulated/0/wdx.log` 文件。

## 实现说明

脚本通过 `Luajava` 调用 Android Java API：

- `java.io.File`：遍历目录和读取文件
- `android.app.AlertDialog`：显示目录选择窗口
- `activity.getPackageName()`：获取当前应用包名
- `activity.getPackageManager().getLaunchIntentForPackage()`：启动指定包名的应用

脚本将文件复制到：

```text
/data/user/0/<当前应用包名>/files/
```

随后从该目录执行：

```sh
sh rish
sh rish -c 'ls /storage/emulated/0/Android/data/ >/storage/emulated/0/wdx.log'
```

## 注意事项

- 这是一个最小示例，不包含完整的错误处理和兼容性逻辑。
- `rish` 和 `rish_shizuku.dex` 的来源、版本和放置位置需要自行准备。
- 部分 Android 版本对外部存储和分区存储有额外限制，脚本可能无法读取或写入指定目录。
- 当前包名和目标目录均为硬编码，修改脚本前应先确认设备和应用环境。
