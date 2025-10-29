# 🏗 Scaffold-ETH 2 Frontend

<img src=".././pics/Homepage.png" alt="Quantum Market Illustration" height="auto" />

## Requirements

Before you begin, you need to install the following tools:

- [Node (>= v20.18.3)](https://nodejs.org/en/download/)
- Yarn ([v1](https://classic.yarnpkg.com/en/docs/install/) or [v2+](https://yarnpkg.com/getting-started/install))
- [Git](https://git-scm.com/downloads)

## How to run

Follow the steps below:

1. Install dependencies if it was skipped in CLI:

```
cd prediction
yarn install
```

2. Run a local network in the first terminal:

```
yarn chain
```

This command starts a local Ethereum network using Hardhat. The network runs on your local machine and can be used for testing and development. You can customize the network configuration in `packages/hardhat/hardhat.config.ts`.

3. On a second terminal, deploy the test contract:

```
yarn deploy
```

This command deploys a test smart contract to the local network. The contract is located in `packages/hardhat/contracts` and can be modified to suit your needs. The `yarn deploy` command uses the deploy script located in `packages/hardhat/deploy` to deploy the contract to the network. You can also customize the deploy script.

1. On a third terminal, start NextJS app:

```
yarn start
```

Visit your app on: `http://localhost:3000`. You can interact with your smart contract using the `Debug Contracts` page. You can tweak the app config in `packages/nextjs/scaffold.config.ts`.

Run smart contract test with `yarn hardhat:test`

- Edit your smart contracts in `packages/hardhat/contracts`
- Edit your frontend homepage at `packages/nextjs/app/page.tsx`. For guidance on [routing](https://nextjs.org/docs/app/building-your-application/routing/defining-routes) and configuring [pages/layouts](https://nextjs.org/docs/app/building-your-application/routing/pages-and-layouts) checkout the Next.js documentation.
- Edit your deployment scripts in `packages/hardhat/deploy`

# Lily-market
in the Lily market what we are doing is basically there is more choices in the prediction market not the standard two option sometime you get bored from the 2 option to make it interesting we made a market where you have more option because the number is never is yes and no it will be in range the prediction market is yet being completely explored this is one of the type which is yet to be explored where you can have more options 
the curve we are using is y = x^2+100 
if you are early you can get the shares in very less amount 
and the unique thing is if you win the pool in this diverse set of the options the profit is insane 
basically how you explore this is the winner person will get his intial investment back plus he will get the profit from the loosing options 

let take an example of 2 users 
user 1: invested 2 eth , 500 shares 
user 2 :invested 3 eth ,1000 shares

if both the user will win then the outcome will depend on the loosing pool let say loosing pool have total 3 eth then the profit for both the users are 
 user1: 2 (intial investment) + 3*(500/1500) = 3 eth
 user 2: 3(intial investment) + 3*(1000/1500) = 5 eth 

 # use cases 
 

