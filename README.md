# Yellow Protocol

**Description:** this is a simple ERC20 token with `pause`, `unpause`, `mint`, `burn` functionality. It is used for testing purposes only. if you want to use it in production, please make sure to review the code and test it thoroughly.

**features**
- burnable
- pausable
- ownable
- permit signature

## workFlow
![Yellow Token logo](./images/YellowProtocol.png)

## testing
```javascript
forge test
```

## deploying
```javascript
forge script script/Yellow.s.sol:DeployYellow --rpc-url $RPC_URL --private-key $PRIVATE_KEY --broadcast
```

```javascript
Deployed: 0x791D3B0e2f8e16EC1A1A18e7D0cd936E4c7564Ca
```

## Gas-Report
- testBurn() (gas: 24625)
- testMint() (gas: 25294)
- testOnlyOwner() (gas: 23840)
- testPause() (gas: 18190)
- testPermit() (gas: 71899)
- testUnpause() (gas: 50320)