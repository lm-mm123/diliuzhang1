# GitHub Pages 部署指南

## 🚀 快速部署步骤

### 1. 上传到 GitHub
```bash
# 如果还没有仓库，先创建一个
git init
git add .
git commit -m "Initial commit: 第6章数据可视化项目"
git branch -M main
git remote add origin https://github.com/你的用户名/你的仓库名.git
git push -u origin main
```

### 2. 启用 GitHub Pages
1. 进入你的 GitHub 仓库
2. 点击 **Settings** 选项卡
3. 在左侧菜单中找到 **Pages**
4. 在 **Source** 部分，选择 **Deploy from a branch**
5. 选择 **main** 分支和 **/(root)** 文件夹
6. 点击 **Save**

### 3. 等待部署完成
- GitHub Pages 通常需要 2-10 分钟完成首次部署
- 可以在仓库的 **Actions** 标签页查看部署状态

### 4. 访问你的网站
部署成功后，可以通过以下 URL 访问：
```
https://你的用户名.github.io/你的仓库名/
```

## 📁 文件结构说明

```
你的仓库名/
├── index.html                    # 🏠 主页（重定向到主项目）
├── chapter6_interactive_visualization.html  # 📊 主要项目文件
├── README.md                     # 📖 项目说明
├── LICENSE                       # ⚖️ 许可证
├── .gitignore                    # 🚫 Git忽略文件
└── GITHUB_PAGES_DEPLOY_GUIDE.md  # 📋 本部署指南
```

## 🔧 故障排除

### 问题1：404 错误
**解决方案：**
1. 确认 GitHub Pages 已正确启用
2. 检查分支名称是否正确（main 或 master）
3. 等待 10 分钟后重试

### 问题2：只显示 README
**原因：** 缺少 `index.html` 文件
**解决方案：** 现在已经创建了 `index.html`，重新部署即可

### 问题3：页面加载失败
**解决方案：**
1. 检查文件大小（GitHub Pages 有 100MB 限制）
2. 确认所有文件都已正确上传
3. 检查浏览器控制台是否有错误

### 问题4：图表不显示
**解决方案：**
1. 确认网络连接正常（需要加载 Chart.js CDN）
2. 检查浏览器是否阻止了混合内容
3. 尝试强制刷新页面（Ctrl+F5）

## 🌐 替代部署方案

如果 GitHub Pages 有问题，可以使用以下免费服务：

### 1. Netlify（推荐）
1. 访问 https://netlify.com
2. 拖拽整个 chapter6 文件夹到页面
3. 获得免费域名：`https://你的项目名.netlify.app`

### 2. Vercel
1. 访问 https://vercel.com
2. 连接 GitHub 仓库
3. 自动部署，获得 `https://你的项目名.vercel.app`

### 3. GitHub Codespaces
1. 在 GitHub 仓库中创建 Codespace
2. 使用 Live Server 扩展预览

## ✅ 部署检查清单

- [ ] 所有文件已上传到 GitHub
- [ ] `index.html` 文件存在
- [ ] GitHub Pages 已启用
- [ ] 分支设置正确
- [ ] 等待部署完成
- [ ] 测试网站访问
- [ ] 检查图表功能正常

## 📞 获取帮助

如果遇到问题：
1. 检查 GitHub Pages 的 Actions 日志
2. 查看浏览器开发者工具的控制台
3. 在 GitHub 仓库的 Issues 中提问

---

**🎉 恭喜！你的第6章数据可视化项目现在已经可以在线访问了！**