# Cursor Skills

本仓库用来存放自己做的 Cursor Agent Skills，**每个 skill 以 Git 子模块（submodule）形式引入**，这样：

- **克隆本仓库时**：只会得到目录结构，不会自动下载任何 skill 的内容。
- **需要某个 skill 时**：执行一次 `git submodule update --init -- .cursor/skills/<skill名>` 即可拉取该 skill。

## 当前 Skills（子模块）

| Skill | 说明 | 拉取命令 |
|-------|------|----------|
| openclaw-docs | OpenClaw 文档知识库，按需拉取官方文档回答 | `git submodule update --init -- .cursor/skills/openclaw-docs` |

## 使用方式

### 克隆本仓库（不拉取任何 skill）

```bash
git clone https://github.com/<你的用户名>/<本仓库名>.git
cd <本仓库名>
# 此时 .cursor/skills/openclaw-docs 为空（仅占位）
```

### 只拉取需要的 skill

例如只要 openclaw-docs：

```bash
git submodule update --init -- .cursor/skills/openclaw-docs
```

拉取本仓库中已配置的**全部**子模块：

```bash
git submodule update --init --recursive
```

### 添加新的 skill（子模块）到本仓库

1. 在 GitHub 上为该 skill 新建一个独立仓库（如 `cursor-skill-xxx`）。
2. 在本仓库中执行（把 `<仓库URL>` 和路径换成你的）：

   ```bash
   git submodule add https://github.com/<你的用户名>/<skill仓库名>.git .cursor/skills/<skill名>
   git add .gitmodules .cursor/skills/<skill名>
   git commit -m "Add skill: <skill名>"
   ```

之后别人克隆本仓库时，默认不会带任何 skill 内容，需要哪个就 init 哪个子模块即可。

---

## 首次设置：把 openclaw-docs 做成子模块并上传 GitHub

**推荐**：在 GitHub 新建空仓库 `openclaw-docs` 后，在项目根目录执行（把 `<你的仓库URL>` 换成实际地址）：

```powershell
.\setup-openclaw-docs-submodule.ps1 -RepoUrl "https://github.com/<你的用户名>/openclaw-docs.git"
```

脚本会：把当前 openclaw-docs 推送到该仓库 → 在主仓库中改为子模块并提交。最后执行 `git push` 推送主仓库即可。

---

手动步骤（与上面二选一）：

1. **在 GitHub 上新建一个空仓库**  
   例如仓库名：`openclaw-docs`（或 `cursor-skill-openclaw-docs`），不要勾选 “Add a README”。

2. **把当前 openclaw-docs 推送到这个新仓库**（在项目根目录，即 Skills 下执行）：

   ```bash
   cd .cursor/skills/openclaw-docs
   git init
   git add .
   git commit -m "Initial: OpenClaw docs knowledge base skill"
   git branch -M main
   git remote add origin https://github.com/<你的用户名>/openclaw-docs.git
   git push -u origin main
   cd ../../..
   ```

3. **在主仓库里删掉原目录、改为子模块**（仍在 Skills 根目录）：

   ```bash
   # 先删除当前作为普通文件夹的 openclaw-docs（内容已在上面推送到独立仓库）
   rm -rf .cursor/skills/openclaw-docs

   # 把该仓库以子模块形式加回来
   git submodule add https://github.com/<你的用户名>/openclaw-docs.git .cursor/skills/openclaw-docs
   ```

4. **提交主仓库**（会多出 `.gitmodules` 和 `.cursor/skills/openclaw-docs` 的引用）：

   ```bash
   git add .gitmodules .cursor/skills/openclaw-docs
   git commit -m "Add openclaw-docs as submodule"
   ```

5. **把主仓库推送到 GitHub**（若主仓库还没初始化，先 `git init` 并 `git remote add origin <主仓库URL>` 再 push）。

完成后：克隆主仓库不会带 openclaw-docs 的文件内容；需要时执行 `git submodule update --init -- .cursor/skills/openclaw-docs` 即可拉取。
