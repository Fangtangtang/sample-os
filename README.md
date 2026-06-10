# 示例 OS 项目（sample-os）

这是一个最小的「可被本评测系统判定」的内核示例，用于联调 `xv6-boot` 题目。

## 构建

```sh
make            # 生成 kernel.img（multiboot 内核）
```

## 本地运行（可选）

```sh
qemu-system-x86_64 -nographic -serial mon:stdio -no-reboot -kernel kernel.img
```

预期串口输出：

```
xv6 kernel booting
pid=1
```

## 在 OJ 中使用

1. 将本目录推送到一个 GitHub 仓库（例如 `https://github.com/you/sample-os`）。
2. 在「提交评测」页选择题目 **xv6 内核启动与基础系统调用**。
3. 填入仓库地址与分支（如 `main`），提交即可。

题目默认配置：
- 构建命令：`make`
- 构建产物：`kernel.img`
- QEMU：`qemu-system-x86_64 -nographic -serial mon:stdio -no-reboot -kernel {ARTIFACT}`
- 公开测试点用正则匹配 `xv6 kernel booting`，隐藏测试点检查 `pid=1`。
