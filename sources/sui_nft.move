module sui_nft::sui_nft {
    use sui::object::{Self, UID};
    use sui::transfer;
    use sui::tx_context::{Self, TxContext};
    use sui::event;
    use std::string::{Self, String};

    /// NFT结构
    public struct NFT has key, store {
        id: UID,
        /// NFT名称
        name: String,
        /// NFT描述
        description: String,
        /// NFT图片URL
        image_url: String,
        /// NFT编号
        token_id: u64,
        /// NFT创建者
        creator: address,
    }

    /// 铸造事件
    public struct MintEvent has copy, drop {
        /// NFT ID
        nft_id: ID,
        /// 接收者地址
        recipient: address,
        /// 代币ID
        token_id: u64,
    }

    /// 全局计数器
    public struct Counter has key, store {
        id: UID,
        count: u64,
    }

    /// NFT显示信息
    public struct NFTDisplay has key, store {
        id: UID,
        /// NFT名称
        name: String,
        /// NFT描述
        description: String,
        /// NFT图片URL
        image_url: String,
        /// NFT链接
        link: String,
        /// 关联的NFT ID
        nft_id: ID,
    }


    /// 初始化函数
    fun init(ctx: &mut TxContext) {
        let counter = Counter {
            id: object::new(ctx),
            count: 0,
        };
        
        // 将计数器转移给部署者
        transfer::public_transfer(counter, tx_context::sender(ctx));
    }

    /// 铸造NFT
    public entry fun mint_nft(
        counter: &mut Counter,
        name: vector<u8>,
        description: vector<u8>,
        image_url: vector<u8>,
        recipient: address,
        ctx: &mut TxContext
    ) {
        // 增加计数器
        counter.count = counter.count + 1;
        
        // 创建NFT
        let nft = NFT {
            id: object::new(ctx),
            name: string::utf8(name),
            description: string::utf8(description),
            image_url: string::utf8(image_url),
            token_id: counter.count,
            creator: tx_context::sender(ctx),
        };

        // 创建NFT显示信息对象
        let nft_display = NFTDisplay {
            id: object::new(ctx),
            name: nft.name,
            description: nft.description,
            image_url: nft.image_url,
            link: string::utf8(b""),
            nft_id: object::uid_to_inner(&nft.id),
        };
        
        // 发出铸造事件
        event::emit(MintEvent {
            nft_id: object::uid_to_inner(&nft.id),
            recipient,
            token_id: counter.count,
        });

        // 转移NFT和显示信息给接收者
        transfer::public_transfer(nft, recipient);
        transfer::public_transfer(nft_display, recipient);
    }

    /// 获取NFT信息
    public fun get_nft_info(nft: &NFT): (&String, &String, u64, address) {
        (
            &nft.name,
            &nft.description,
            nft.token_id,
            nft.creator
        )
    }

    /// 获取NFT图片URL
    public fun get_nft_image_url(nft: &NFT): &String {
        &nft.image_url
    }

    /// 获取当前计数器值
    public fun get_counter_value(counter: &Counter): u64 {
        counter.count
    }

    /// 获取NFT显示信息
    public fun get_nft_display_info(display: &NFTDisplay): (&String, &String, &String, &String, ID) {
        (
            &display.name,
            &display.description,
            &display.image_url,
            &display.link,
            display.nft_id
        )
    }

    /// 更新NFT显示信息
    public entry fun update_nft_display(
        display: &mut NFTDisplay,
        name: vector<u8>,
        description: vector<u8>,
        image_url: vector<u8>,
        link: vector<u8>,
        _ctx: &mut TxContext
    ) {
        display.name = string::utf8(name);
        display.description = string::utf8(description);
        display.image_url = string::utf8(image_url);
        display.link = string::utf8(link);
    }

    #[test_only]
    /// 测试用的初始化函数
    public fun init_for_testing(ctx: &mut TxContext) {
        init(ctx);
    }
}