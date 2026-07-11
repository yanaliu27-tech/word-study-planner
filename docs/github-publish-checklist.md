# GitHub 发布复用流程

这套流程适合把一个本地小工具单独发布到一个新的 GitHub 仓库。

## 1. 在 GitHub 创建空仓库

- 仓库名建议用英文，例如 `word-study-planner`
- Visibility 选择 Public 或 Private
- 不勾选 Add README
- 不选择 .gitignore
- 不选择 license

## 2. 本地仓库配置

```bash
git init -b main
git remote add origin https://github.com/yanaliu27-tech/word-study-planner.git
git config branch.main.remote origin
git config branch.main.merge refs/heads/main
git config push.default current
```

## 3. 首次提交

```bash
git add -A
git commit -m "Initial release of word study planner"
```

## 4. 推送

可以双击：

```text
PUSH-TO-GITHUB.command
```

也可以在终端运行：

```bash
./scripts/push_to_github.sh
```

如果 GitHub 返回 403，说明这台电脑命令行保存的 GitHub 凭据没有当前仓库写入权限。用 GitHub Desktop 打开本地仓库并登录同一个账号后，再推送一次即可。
