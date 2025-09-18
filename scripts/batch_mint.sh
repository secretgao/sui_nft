#!/bin/bash

# Sui NFT批量铸造脚本
# 使用方法: ./batch_mint.sh <package_id> [count] [recipient]

set -e

# 检查参数
if [ $# -lt 1 ]; then
    echo "❌ 错误: 请提供包ID"
    echo "使用方法: ./batch_mint.sh <package_id> [count] [recipient]"
    echo "示例: ./batch_mint.sh 0x123...abc 5 0x456...def"
    exit 1
fi

PACKAGE_ID=$1
COUNT=${2:-3}
RECIPIENT=${3:-$(sui client active-address)}

echo "🎨 批量铸造 $COUNT 个NFT..."
echo "包ID: $PACKAGE_ID"
echo "数量: $COUNT"
echo "接收者: $RECIPIENT"
echo ""

# 检查sui CLI是否安装
if ! command -v sui &> /dev/null; then
    echo "❌ 错误: 未找到sui CLI，请先安装Sui CLI"
    exit 1
fi

# 构建调用参数
CALL_ARGS="--package $PACKAGE_ID --module sui_nft --function batch_mint_nft --gas-budget 100000000"

# 准备批量数据
NAMES="["
DESCRIPTIONS="["
IMAGE_URLS="["
ATTRIBUTES_LIST="["
RECIPIENTS="["

for i in $(seq 1 $COUNT); do
    if [ $i -gt 1 ]; then
        NAMES="$NAMES,"
        DESCRIPTIONS="$DESCRIPTIONS,"
        IMAGE_URLS="$IMAGE_URLS,"
        ATTRIBUTES_LIST="$ATTRIBUTES_LIST,"
        RECIPIENTS="$RECIPIENTS,"
    fi
    
    NAMES="$NAMES\"Sui NFT #$i\""
    DESCRIPTIONS="$DESCRIPTIONS\"Batch minted NFT #$i\""
    IMAGE_URLS="$IMAGE_URLS\"https://example.com/nft$i.png\""
    ATTRIBUTES_LIST="$ATTRIBUTES_LIST[\"Batch: $i\", \"Rarity: Common\"]"
    RECIPIENTS="$RECIPIENTS$RECIPIENT"
done

NAMES="$NAMES]"
DESCRIPTIONS="$DESCRIPTIONS]"
IMAGE_URLS="$IMAGE_URLS]"
ATTRIBUTES_LIST="$ATTRIBUTES_LIST]"
RECIPIENTS="$RECIPIENTS]"

# 添加参数
CALL_ARGS="$CALL_ARGS --args $NAMES $DESCRIPTIONS $IMAGE_URLS $ATTRIBUTES_LIST $RECIPIENTS"

echo "🔧 批量铸造NFT..."
echo "执行命令: sui client call $CALL_ARGS"

# 执行调用
MINT_RESULT=$(sui client call $CALL_ARGS)

if [ $? -ne 0 ]; then
    echo "❌ 批量铸造NFT失败"
    exit 1
fi

echo "✅ 批量铸造NFT成功!"

echo ""
echo "🎉 批量铸造完成!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "包ID: $PACKAGE_ID"
echo "铸造数量: $COUNT"
echo "接收者: $RECIPIENT"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "📝 下一步操作:"
echo "1. 查看接收者的NFT: sui client objects --address $RECIPIENT"
echo "2. 查看集合信息: sui client call --package $PACKAGE_ID --module sui_nft --function get_collection_info"
echo "3. 铸造更多NFT: ./mint_nft.sh $PACKAGE_ID"
