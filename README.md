## Contract verification on Rootstock using Foundry

For more on [Contract verification](https://getfoundry.sh/forge/deploying)

### Important links
- [Rootstock Block explorer](https://rootstock-testnet.blockscout.com)
- [Faucet site](https://faucet.rootstock.io/)
- Rootstock RPC `https://public-node.testnet.rsk.co`

## Important Terminal Commands

### Deploy

```shell
$ forge script script/Counter.s.sol:CounterScript --rpc-url <Rootstock_rpc_url> --private-key <your_private_key>
```

### Deploy using Cast keystore
```shell
forge create src/Counter.sol:Counter --rpc-url $RSK_TESTNET_RPC_URL --account <wallet_name>  --broadcast --legacy
```
### Deploy with constructor arguments
```shell
forge create src/Counter.sol:Counter --rpc-url $RSK_TESTNET_RPC_URL --account <wallet_name>  --broadcast --legacy --constructor-args arg_1 arg_2
```

### Verify an Already deployed contract
```shell
forge verify-contract --chain-id 31  --verifier blockscout --verifier-url $EXPLORER_URL <contract_address> src/Counter.sol:Counter
```

### Verify an Already deployed contract with constructor arguments
The constructor args passed in must match that passed in during deployment
```shell
forge verify-contract --chain-id 31 --constructor-args $(cast abi-encode "constructor(string,uint256)" "Casio" 8000000000000000000) --verifier blockscout --verifier-url $EXPLORER_URL <contract_address> src/Counter.sol:Counter
```

### Deploy and Verify
```shell
forge create src/Counter.sol:Counter --rpc-url $RSK_TESTNET_RPC_URL --account <wallet_name>  --broadcast --legacy --verify --verifier blockscout --verifier-url $EXPLORER_URL
```

### Deploy and Verify contracts with constructor argument
```shell
forge create src/Counter.sol:Counter --rpc-url $RSK_TESTNET_RPC_URL --account <wallet_name>  --broadcast --legacy --verify --verifier blockscout --verifier-url $EXPLORER_URL --constructor-args arg_1 arg_2
```


