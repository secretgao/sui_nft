#!/bin/bash

# Sui NFT集合初始化脚本
# 使用方法: ./init_collection.sh <package_id> [collection_name] [description] [image_url]

set -e

# 检查参数
if [ $# -lt 1 ]; then
    echo "❌ 错误: 请提供包ID"
    echo "使用方法: ./init_collection.sh <package_id> [collection_name] [description] [image_url]"
    echo "示例: ./init_collection.sh 0x123...abc \"My NFT Collection\" \"A collection of unique NFTs\" \"https://example.com/collection.png\""
    exit 1
fi

PACKAGE_ID=$1
COLLECTION_NAME=${2:-"Sui NFT Collection"}
DESCRIPTION=${3:-"A collection of unique NFTs on Sui blockchain"}
IMAGE_URL=${4:-""}

echo "🎨 初始化NFT集合..."
echo "包ID: $PACKAGE_ID"
echo "集合名称: $COLLECTION_NAME"
echo "描述: $DESCRIPTION"
echo "图片URL: $IMAGE_URL"
echo ""

# 检查sui CLI是否安装
if ! command -v sui &> /dev/null; then
    echo "❌ 错误: 未找到sui CLI，请先安装Sui CLI"
    exit 1
fi

# 构建调用参数
CALL_ARGS="--package $PACKAGE_ID --module sui_nft --function set_collection_metadata --gas-budget 10000000"

# 添加参数
CALL_ARGS="$CALL_ARGS --args \"$COLLECTION_NAME\" \"$DESCRIPTION\" \"$IMAGE_URL\""

echo "🔧 设置集合元数据..."
echo "执行命令: sui client call $CALL_ARGS"

# 执行调用
sui client call $CALL_ARGS

if [ $? -ne 0 ]; then
    echo "❌ 设置集合元数据失败"
    exit 1
fi

echo "✅ 集合元数据设置成功!"

# 显示集合信息
echo ""
echo "📋 集合信息:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "包ID: $PACKAGE_ID"
echo "集合名称: $COLLECTION_NAME"
echo "描述: $DESCRIPTION"
echo "图片URL: $IMAGE_URL"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "🎉 集合初始化完成!"
echo ""
echo "📝 下一步操作:"
echo "1. 铸造第一个NFT: ./mint_nft.sh $PACKAGE_ID"
echo "2. 批量铸造NFT: ./batch_mint.sh $PACKAGE_ID"
echo "3. 查看集合信息: sui client call --package $PACKAGE_ID --module sui_nft --function get_collection_info"
