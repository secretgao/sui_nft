# 简单Sui NFT合约

一个简单的Sui Move NFT合约，支持基本的铸造功能。

## 🚀 功能特性

- ✅ **NFT铸造**: 支持铸造NFT
- ✅ **元数据**: 支持设置名称、描述、图片URL
- ✅ **自动编号**: 自动分配唯一的token_id
- ✅ **事件记录**: 记录铸造事件
- ✅ **Display功能**: 自定义NFT显示信息，支持在钱包中显示
- ✅ **显示信息更新**: 支持更新NFT的显示信息

## 📁 项目结构

```
nft/
├── Move.toml              # 项目配置文件
├── sources/
│   └── sui_nft.move      # 主合约文件
├── tests/
│   └── sui_nft_tests.move # 测试文件
├── scripts/
│   ├── deploy.sh         # 部署脚本
│   └── mint.sh           # 铸造脚本
└── README.md             # 使用说明
```

## 🛠️ 安装和设置

### 1. 安装Sui CLI

```bash
# 安装Sui CLI
cargo install --locked --git https://github.com/MystenLabs/sui.git --tag mainnet-v1.18.0 sui
```

### 2. 配置网络

```bash
# 配置测试网
sui client new-env --alias testnet --rpc https://fullnode.testnet.sui.io:443

# 切换到测试网
sui client switch --env testnet
```

### 3. 获取测试代币

```bash
# 获取测试网代币
sui client faucet
```

## 🚀 部署和使用

### 1. 部署合约

```bash
# 部署合约
./scripts/deploy.sh
```

### 2. 铸造NFT

```bash
# 使用脚本铸造
./scripts/mint.sh <PACKAGE_ID> "我的NFT" "这是一个独特的NFT" "https://example.com/nft.png"

# 或者直接使用sui client命令
sui client call --package <PACKAGE_ID> --module sui_nft --function mint_nft --args "我的NFT" "NFT描述" "https://example.com/nft.png" <RECIPIENT_ADDRESS> --gas-budget 10000000
```

## 📋 合约接口

### 主要函数

- `init()` - 初始化合约，创建计数器
- `mint_nft()` - 铸造NFT（同时创建NFT和显示信息对象）
- `get_nft_info()` - 获取NFT信息
- `get_nft_image_url()` - 获取NFT图片URL
- `get_nft_display_info()` - 获取NFT显示信息
- `update_nft_display()` - 更新NFT显示信息
- `get_counter_value()` - 获取当前计数器值

### 数据结构

#### NFT
```move
public struct NFT has key, store {
    id: UID,
    name: String,                    // NFT名称
    description: String,             // NFT描述
    image_url: Option<Url>,          // NFT图片URL
    token_id: u64,                   // NFT编号
    creator: address,                // 创建者地址
}
```

#### Counter
```move
public struct Counter has key, store {
    id: UID,
    count: u64,                      // 当前计数
}
```

#### NFTDisplay
```move
public struct NFTDisplay has key, store {
    id: UID,
    name: String,                    // NFT名称
    description: String,             // NFT描述
    image_url: String,               // NFT图片URL
    link: String,                    // NFT链接
    nft_id: ID,                      // 关联的NFT ID
}
```

## 🧪 测试

运行测试：

```bash
# 运行所有测试
sui move test
```

## 📊 事件

### MintEvent
```move
public struct MintEvent has copy, drop {
    nft_id: ID,          // NFT ID
    recipient: address,   // 接收者地址
    token_id: u64,        // 代币ID
}
```

## 🔧 使用示例

### 1. 部署合约

```bash
./scripts/deploy.sh
```

输出：
```
🚀 开始部署简单Sui NFT合约...
🔨 构建合约...
✅ 构建成功
📦 发布合约...
✅ 合约发布成功!
📋 包ID: 0x123...abc
```

### 2. 铸造NFT

```bash
./scripts/mint.sh 0x123...abc "我的第一个NFT" "这是一个测试NFT" "https://example.com/nft.png"
```

输出：
```
🎨 铸造NFT...
✅ NFT铸造成功!
🎉 NFT铸造完成!
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
包ID: 0x123...abc
NFT ID: 0x456...def
接收者: 0x789...ghi
NFT名称: 我的第一个NFT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### 3. 查看NFT信息

```bash
sui client object <NFT_ID>
```

### 4. 更新NFT显示信息

```bash
sui client call --package <PACKAGE_ID> --module sui_nft --function update_nft_display --args <NFT_DISPLAY_ID> "新名称" "新描述" "新图片URL" "新链接" --gas-budget 10000000
```

## 📝 注意事项

1. **权限**: 任何人都可以铸造NFT
2. **编号**: token_id从1开始自动递增
3. **元数据**: 图片URL可以为空
4. **Display对象**: 每个NFT都会创建一个对应的NFTDisplay对象
5. **显示信息**: NFTDisplay对象包含NFT的显示信息，可以在钱包中查看
6. **Gas费用**: 确保账户有足够的SUI代币支付Gas费用

## 🤝 贡献

欢迎提交Issue和Pull Request来改进这个项目！

## 📄 许可证

MIT License

---

**注意**: 这是一个简单的示例合约，适合学习和测试使用。


```
Skipping dependency verification
Transaction Digest: 2nJxpvuc4Qs4T5HvjkdkFhXD2GgNJrswygFuvgWc1Mhn
╭──────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ Transaction Data                                                                                             │
├──────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ Sender: 0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a                                   │
│ Gas Owner: 0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a                                │
│ Gas Budget: 200000000 MIST                                                                                   │
│ Gas Price: 1000 MIST                                                                                         │
│ Gas Payment:                                                                                                 │
│  ┌──                                                                                                         │
│  │ ID: 0x8100a9a581b35215be21c32905e5f5410967e2c6db14e5ce9ff4794e2459cfb0                                    │
│  │ Version: 349180171                                                                                        │
│  │ Digest: 7Xcuzs8SeFTTzdEpcvmypa2VsBMybqtu4CHYJsr9X97a                                                      │
│  └──                                                                                                         │
│                                                                                                              │
│ Transaction Kind: Programmable                                                                               │
│ ╭──────────────────────────────────────────────────────────────────────────────────────────────────────────╮ │
│ │ Input Objects                                                                                            │ │
│ ├──────────────────────────────────────────────────────────────────────────────────────────────────────────┤ │
│ │ 0   Pure Arg: Type: address, Value: "0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a" │ │
│ ╰──────────────────────────────────────────────────────────────────────────────────────────────────────────╯ │
│ ╭─────────────────────────────────────────────────────────────────────────╮                                  │
│ │ Commands                                                                │                                  │
│ ├─────────────────────────────────────────────────────────────────────────┤                                  │
│ │ 0  Publish:                                                             │                                  │
│ │  ┌                                                                      │                                  │
│ │  │ Dependencies:                                                        │                                  │
│ │  │   0x0000000000000000000000000000000000000000000000000000000000000001 │                                  │
│ │  │   0x0000000000000000000000000000000000000000000000000000000000000002 │                                  │
│ │  └                                                                      │                                  │
│ │                                                                         │                                  │
│ │ 1  TransferObjects:                                                     │                                  │
│ │  ┌                                                                      │                                  │
│ │  │ Arguments:                                                           │                                  │
│ │  │   Result 0                                                           │                                  │
│ │  │ Address: Input  0                                                    │                                  │
│ │  └                                                                      │                                  │
│ ╰─────────────────────────────────────────────────────────────────────────╯                                  │
│                                                                                                              │
│ Signatures:                                                                                                  │
│    NxwrP8yfslVzZRiRCmewKkTNjF3IRG8wE5jSFG/3GbTMx2i2XJ1fIGolbrdW08zoaK4ia4ki0UEIn4IYqcIZBg==                  │
│                                                                                                              │
╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
╭───────────────────────────────────────────────────────────────────────────────────────────────────╮
│ Transaction Effects                                                                               │
├───────────────────────────────────────────────────────────────────────────────────────────────────┤
│ Digest: 2nJxpvuc4Qs4T5HvjkdkFhXD2GgNJrswygFuvgWc1Mhn                                              │
│ Status: Success                                                                                   │
│ Executed Epoch: 858                                                                               │
│                                                                                                   │
│ Created Objects:                                                                                  │
│  ┌──                                                                                              │
│  │ ID: 0x8038febbed01dc794a6343357813ae36cf1ea5050254b7700a29f0aef47c87f0                         │
│  │ Owner: Account Address ( 0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a )  │
│  │ Version: 349180172                                                                             │
│  │ Digest: Gtjrz2fV1GD42YAnpaBywAAmkjronjgkr54GaEE5wXoH                                           │
│  └──                                                                                              │
│  ┌──                                                                                              │
│  │ ID: 0x8eb7de3977e17dae3ee33a3b02b011a137d09b0f51788bb4241aaed83ee43516                         │
│  │ Owner: Account Address ( 0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a )  │
│  │ Version: 349180172                                                                             │
│  │ Digest: DM86SsgSCjZZLGtPrJbFzLgAzKmbqVrZsqkzt9xJv6PC                                           │
│  └──                                                                                              │
│  ┌──                                                                                              │
│  │ ID: 0xcb8e3897867925294605fd4f49b8ab8394ab0457c6d74b78e6ccf6b2f70b8172                         │
│  │ Owner: Immutable                                                                               │
│  │ Version: 1                                                                                     │
│  │ Digest: 62XaUayMp5K3cfMoJwVEKMm7Mqqda5r5dLAHAp2ScoLL                                           │
│  └──                                                                                              │
│ Mutated Objects:                                                                                  │
│  ┌──                                                                                              │
│  │ ID: 0x8100a9a581b35215be21c32905e5f5410967e2c6db14e5ce9ff4794e2459cfb0                         │
│  │ Owner: Account Address ( 0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a )  │
│  │ Version: 349180172                                                                             │
│  │ Digest: CCxr4K9bt13AfexRzsCJigZgmt5gVRpu8ksbJcU1abmU                                           │
│  └──                                                                                              │
│ Gas Object:                                                                                       │
│  ┌──                                                                                              │
│  │ ID: 0x8100a9a581b35215be21c32905e5f5410967e2c6db14e5ce9ff4794e2459cfb0                         │
│  │ Owner: Account Address ( 0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a )  │
│  │ Version: 349180172                                                                             │
│  │ Digest: CCxr4K9bt13AfexRzsCJigZgmt5gVRpu8ksbJcU1abmU                                           │
│  └──                                                                                              │
│ Gas Cost Summary:                                                                                 │
│    Storage Cost: 15367200 MIST                                                                    │
│    Computation Cost: 1000000 MIST                                                                 │
│    Storage Rebate: 978120 MIST                                                                    │
│    Non-refundable Storage Fee: 9880 MIST                                                          │
│                                                                                                   │
│ Transaction Dependencies:                                                                         │
│    Dd9pn1zFcSJjinxQewFd2gQdR4XKsHxFioD5MYnwLZQz                                                   │
│    EpeNjo3Qwp9nZwz55WqAnJ72u7CGychNrEpKmSqkufzQ                                                   │
╰───────────────────────────────────────────────────────────────────────────────────────────────────╯
╭─────────────────────────────╮
│ No transaction block events │
╰─────────────────────────────╯

╭──────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ Object Changes                                                                                       │
├──────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ Created Objects:                                                                                     │
│  ┌──                                                                                                 │
│  │ ObjectID: 0x8038febbed01dc794a6343357813ae36cf1ea5050254b7700a29f0aef47c87f0                      │
│  │ Sender: 0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a                        │
│  │ Owner: Account Address ( 0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a )     │
│  │ ObjectType: 0x2::package::UpgradeCap                                                              │
│  │ Version: 349180172                                                                                │
│  │ Digest: Gtjrz2fV1GD42YAnpaBywAAmkjronjgkr54GaEE5wXoH                                              │
│  └──                                                                                                 │
│  ┌──                                                                                                 │
│  │ ObjectID: 0x8eb7de3977e17dae3ee33a3b02b011a137d09b0f51788bb4241aaed83ee43516                      │
│  │ Sender: 0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a                        │
│  │ Owner: Account Address ( 0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a )     │
│  │ ObjectType: 0xcb8e3897867925294605fd4f49b8ab8394ab0457c6d74b78e6ccf6b2f70b8172::sui_nft::Counter  │
│  │ Version: 349180172                                                                                │
│  │ Digest: DM86SsgSCjZZLGtPrJbFzLgAzKmbqVrZsqkzt9xJv6PC                                              │
│  └──                                                                                                 │
│ Mutated Objects:                                                                                     │
│  ┌──                                                                                                 │
│  │ ObjectID: 0x8100a9a581b35215be21c32905e5f5410967e2c6db14e5ce9ff4794e2459cfb0                      │
│  │ Sender: 0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a                        │
│  │ Owner: Account Address ( 0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a )     │
│  │ ObjectType: 0x2::coin::Coin<0x2::sui::SUI>                                                        │
│  │ Version: 349180172                                                                                │
│  │ Digest: CCxr4K9bt13AfexRzsCJigZgmt5gVRpu8ksbJcU1abmU                                              │
│  └──                                                                                                 │
│ Published Objects:                                                                                   │
│  ┌──                                                                                                 │
│  │ PackageID: 0xcb8e3897867925294605fd4f49b8ab8394ab0457c6d74b78e6ccf6b2f70b8172                     │
│  │ Version: 1                                                                                        │
│  │ Digest: 62XaUayMp5K3cfMoJwVEKMm7Mqqda5r5dLAHAp2ScoLL                                              │
│  │ Modules: sui_nft                                                                                  │
│  └──                                                                                                 │
╰──────────────────────────────────────────────────────────────────────────────────────────────────────╯
╭───────────────────────────────────────────────────────────────────────────────────────────────────╮
│ Balance Changes                                                                                   │
├───────────────────────────────────────────────────────────────────────────────────────────────────┤
│  ┌──                                                                                              │
│  │ Owner: Account Address ( 0x7bb8f8b7bb38ad37de7cdd4d9897245c8c85b886aed673b2962363433033908a )  │
│  │ CoinType: 0x2::sui::SUI                                                                        │
│  │ Amount: -15389080                                                                              │
│  └──                                                                                              │
╰───────────────────────────────────────────────────────────────────────────────────────────────────╯
```