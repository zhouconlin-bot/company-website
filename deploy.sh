#!/bin/bash
# EXTREME THUNDER 官网上线脚本

echo "🚀 开始部署到 GitHub Pages..."

# 检查 GitHub CLI 是否安装
if ! command -v gh &> /dev/null; then
    echo "❌ 未安装 GitHub CLI，请先安装："
    echo "   brew install gh"
    exit 1
fi

# 提示用户登录（如果未登录）
if ! gh auth status &> /dev/null; then
    echo "🔐 请登录 GitHub..."
    gh auth login
fi

echo "📦 创建 GitHub 仓库并推送..."
gh repo create extreme-thunder-website --public --source=. --push

echo "✅ 仓库创建完成！"
echo ""
echo "📝 开启 GitHub Pages："
echo "   1. 访问 https://github.com/你的用户名/extreme-thunder-website/settings/pages"
echo "   2. Branch 选择 'main'"
echo "   3. 保存"
echo ""
echo "🔗 访问链接将在几分钟后生成："
echo "   https://你的用户名.github.io/extreme-thunder-website/"
