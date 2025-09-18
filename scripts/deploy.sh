#!/bin/bash

# 简单Sui NFT合约部署脚本
set -e

echo "🚀 开始部署简单Sui NFT合约..."

# 检查sui CLI是否安装
if ! command -v sui &> /dev/null; then
    echo "❌ 错误: 未找到sui CLI，请先安装Sui CLI"
    exit 1
fi

# 构建合约
echo "🔨 构建合约..."
sui move build

if [ $? -ne 0 ]; then
    echo "❌ 构建失败"
    exit 1
fi

echo "✅ 构建成功"

# 发布合约
echo "📦 发布合约..."
PUBLISH_RESULT=$(sui client publish --gas-budget 100000000)

if [ $? -ne 0 ]; then
    echo "❌ 发布失败"
    exit 1
fi

# 提取包ID
PACKAGE_ID=$(echo "$PUBLISH_RESULT" | grep -o 'Published Objects:.*' | grep -o '0x[a-fA-F0-9]*' | head -1)

if [ -z "$PACKAGE_ID" ]; then
    echo "❌ 无法提取包ID"
    echo "发布结果:"
    echo "$PUBLISH_RESULT"
    exit 1
fi

echo "✅ 合约发布成功!"
echo "📋 包ID: $PACKAGE_ID"

# 保存部署信息
cat > "deploy_info.json" << EOF
{
    "package_id": "$PACKAGE_ID",
    "deploy_time": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
    "deployer": "$(sui client active-address)"
}
EOF

echo "📄 部署信息已保存到: deploy_info.json"

echo ""
echo "🎉 部署完成!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "包ID: $PACKAGE_ID"
echo "部署者: $(sui client active-address)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "📝 铸造NFT示例:"
echo "sui client call --package $PACKAGE_ID --module sui_nft --function mint_nft --args \"My NFT\" \"My NFT Description\" \"https://example.com/nft.png\" --gas-budget 10000000"