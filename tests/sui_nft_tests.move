#[test_only]
module sui_nft::sui_nft_tests {
    use sui::test_scenario::{Self, Scenario};
    use std::string;
    use sui_nft::sui_nft::{Self, Counter, NFT};

    const ADMIN: address = @0xAD;
    const USER1: address = @0xA1;

    #[test]
    fun test_init() {
        let mut scenario = test_scenario::begin(ADMIN);
        {
            sui_nft::init_for_testing(test_scenario::ctx(&mut scenario));
        };
        test_scenario::next_tx(&mut scenario, ADMIN);
        {
            // 验证计数器被创建并转移给管理员
            let counter = test_scenario::take_from_sender<Counter>(&scenario);
            assert!(sui_nft::get_counter_value(&counter) == 0, 0);
            test_scenario::return_to_sender(&scenario, counter);
        };
        test_scenario::end(scenario);
    }

    #[test]
    fun test_mint_nft() {
        let mut scenario = test_scenario::begin(ADMIN);
        {
            sui_nft::init_for_testing(test_scenario::ctx(&mut scenario));
        };
        test_scenario::next_tx(&mut scenario, ADMIN);
        {
            let mut counter = test_scenario::take_from_sender<Counter>(&scenario);
            
            // 铸造NFT
            sui_nft::mint_nft(
                &mut counter,
                b"Test NFT",
                b"Test NFT Description",
                b"https://example.com/nft.png",
                USER1,
                test_scenario::ctx(&mut scenario)
            );
            
            // 验证计数器增加
            assert!(sui_nft::get_counter_value(&counter) == 1, 1);
            
            test_scenario::return_to_sender(&scenario, counter);
        };
        test_scenario::next_tx(&mut scenario, USER1);
        {
            // 验证NFT被转移给USER1
            let nft = test_scenario::take_from_sender<NFT>(&scenario);
            let (name, description, token_id, creator) = sui_nft::get_nft_info(&nft);
            
            assert!(string::as_bytes(name) == b"Test NFT", 2);
            assert!(string::as_bytes(description) == b"Test NFT Description", 3);
            assert!(token_id == 1, 4);
            assert!(creator == ADMIN, 5);
            
            test_scenario::return_to_sender(&scenario, nft);
        };
        test_scenario::end(scenario);
    }

    #[test]
    fun test_multiple_mint() {
        let mut scenario = test_scenario::begin(ADMIN);
        {
            sui_nft::init_for_testing(test_scenario::ctx(&mut scenario));
        };
        test_scenario::next_tx(&mut scenario, ADMIN);
        {
            let mut counter = test_scenario::take_from_sender<Counter>(&scenario);
            
            // 铸造第一个NFT
            sui_nft::mint_nft(
                &mut counter,
                b"NFT #1",
                b"First NFT",
                b"https://example.com/nft1.png",
                USER1,
                test_scenario::ctx(&mut scenario)
            );
            
            // 铸造第二个NFT
            sui_nft::mint_nft(
                &mut counter,
                b"NFT #2",
                b"Second NFT",
                b"https://example.com/nft2.png",
                ADMIN,
                test_scenario::ctx(&mut scenario)
            );
            
            // 验证计数器为2
            assert!(sui_nft::get_counter_value(&counter) == 2, 6);
            
            test_scenario::return_to_sender(&scenario, counter);
        };
        test_scenario::next_tx(&mut scenario, USER1);
        {
            let nft1 = test_scenario::take_from_sender<NFT>(&scenario);
            let (name, _, token_id, _) = sui_nft::get_nft_info(&nft1);
            assert!(string::as_bytes(name) == b"NFT #1", 7);
            assert!(token_id == 1, 8);
            test_scenario::return_to_sender(&scenario, nft1);
        };
        test_scenario::next_tx(&mut scenario, ADMIN);
        {
            let nft2 = test_scenario::take_from_sender<NFT>(&scenario);
            let (name, _, token_id, _) = sui_nft::get_nft_info(&nft2);
            assert!(string::as_bytes(name) == b"NFT #2", 9);
            assert!(token_id == 2, 10);
            test_scenario::return_to_sender(&scenario, nft2);
        };
        test_scenario::end(scenario);
    }
}