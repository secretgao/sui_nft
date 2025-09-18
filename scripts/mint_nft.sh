#!/bin/bash

# Sui NFT铸造脚本
# 使用方法: ./mint_nft.sh <package_id> [recipient] [name] [description] [image_url]

set -e

# 检查参数
if [ $# -lt 1 ]; then
    echo "❌ 错误: 请提供包ID"
    echo "使用方法: ./mint_nft.sh <package_id> [recipient] [name] [description] [image_url]"
    echo "示例: ./mint_nft.sh 0x123...abc 0x456...def \"My NFT\" \"A unique NFT\" \"https://example.com/nft.png\""
    exit 1
fi

PACKAGE_ID=$1
RECIPIENT=${2:-$(sui client active-address)}
NFT_NAME=${3:-"Sui NFT #$(date +%s)"}
DESCRIPTION=${4:-"A unique NFT minted on Sui blockchain"}
IMAGE_URL=${5:-""}

echo "🎨 铸造NFT..."
echo "包ID: $PACKAGE_ID"
echo "接收者: $RECIPIENT"
echo "NFT名称: $NFT_NAME"
echo "描述: $DESCRIPTION"
echo "图片URL: $IMAGE_URL"
echo ""

# 检查sui CLI是否安装
if ! command -v sui &> /dev/null; then
    echo "❌ 错误: 未找到sui CLI，请先安装Sui CLI"
    exit 1
fi

# 构建调用参数
CALL_ARGS="--package $PACKAGE_ID --module sui_nft --function mint_nft --gas-budget 10000000"

# 添加参数
CALL_ARGS="$CALL_ARGS --args \"$NFT_NAME\" \"$DESCRIPTION\" \"$IMAGE_URL\""

# 添加空属性数组
CALL_ARGS="$CALL_ARGS --args 0x0"  # 空vector

# 添加接收者地址
CALL_ARGS="$CALL_ARGS --args $RECIPIENT"

echo "🔧 铸造NFT..."
echo "执行命令: sui client call $CALL_ARGS"

# 执行调用
MINT_RESULT=$(sui client call $CALL_ARGS)

if [ $? -ne 0 ]; then
    echo "❌ 铸造NFT失败"
    exit 1
fi

echo "✅ NFT铸造成功!"

# 提取NFT ID (从事件中)
NFT_ID=$(echo "$MINT_RESULT" | grep -o 'nft_id.*' | grep -o '0x[a-fA-F0-9]*' | head -1)

echo ""
echo "🎉 NFT铸造完成!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "包ID: $PACKAGE_ID"
echo "NFT ID: $NFT_ID"
echo "接收者: $RECIPIENT"
echo "NFT名称: $NFT_NAME"
echo "描述: $DESCRIPTION"
echo "图片URL: $IMAGE_URL"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "📝 下一步操作:"
echo "1. 查看NFT信息: sui client object $NFT_ID"
echo "2. 转移NFT: sui client transfer --object-id $NFT_ID --to <recipient>"
echo "3. 铸造更多NFT: ./mint_nft.sh $PACKAGE_ID"
