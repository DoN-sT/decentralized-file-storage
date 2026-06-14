# 🗄️ Decentralized File Storage

> **Decentralized File Storage** is a browser-native Web3 dApp that enables users to upload and permanently store files on the decentralized web — with zero servers and zero central authority. Files are pinned to IPFS via Pinata, and their unique content identifiers (CIDs) are recorded immutably on the Polygon Amoy blockchain using a custom Solidity smart contract. Built as a single `index.html` file using Ethers.js v6 and Tailwind CSS, it requires no installation or build tools. Users connect via MetaMask, upload any file, and instantly access a personal on-chain vault of all their stored content — censorship-resistant and permanent.

---

A **zero-dependency, browser-native dApp** for permanent, censorship-resistant file storage powered by **IPFS** and the **Polygon Blockchain**.  
Upload any file → pin it to IPFS via Pinata → record the CID on-chain → access it forever.

---

## 🖥️ Live Preview

> Open `index.html` via a local server (see [Quick Start](#-quick-start)).  
> MetaMask will **not** work if you open the file by double-clicking it (`file://` is blocked by browsers for security).

---

## ✨ Features

| Feature | Details |
|---|---|
| 🔐 **Wallet Auth** | One-click MetaMask connection, auto-switches to Polygon Amoy Testnet |
| 📤 **IPFS Upload** | Drag & drop or file picker — pins via Pinata API |
| ⛓️ **On-Chain Registry** | Stores IPFS CIDs in a Solidity smart contract on Polygon |
| 📂 **File Vault** | Reads and displays all your uploaded files from the blockchain |
| 📡 **Live Status Log** | Timestamped, color-coded progress updates for every operation |
| 🎨 **Premium Dark UI** | Glassmorphism, gradient animations, fully responsive |
| 🚫 **No Dependencies** | Single HTML file — no npm, no build tools, no Node.js |

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| **Frontend** | Vanilla HTML + JavaScript (ES2022) |
| **Styling** | Tailwind CSS (CDN) |
| **Web3 Library** | Ethers.js v6 (CDN) |
| **Wallet** | MetaMask Browser Extension |
| **Blockchain** | Polygon Amoy Testnet (Chain ID: 80002) |
| **Decentralized Storage** | IPFS via Pinata Pinning API |
| **Smart Contract** | Solidity `^0.8.19` |

---

## 📁 Project Structure

```
decentralized-file-storage/
│
├── index.html          # Complete single-page dApp (UI + Web3 logic)
├── DecentraVault.sol   # Solidity smart contract (deploy via Remix IDE)
├── .gitignore          # Prevents secrets & OS junk from being committed
└── README.md           # This file
```

---

## ⚡ Quick Start

### 1. Clone the Repository
```bash
git clone https://github.com/YOUR_USERNAME/decentralized-file-storage.git
cd decentralized-file-storage
```

### 2. Serve Locally (Required for MetaMask)
```bash
# Using Python (recommended — no install needed)
python -m http.server 8080
```
Then open **[http://localhost:8080](http://localhost:8080)** in your browser.

> **Why?** MetaMask only injects `window.ethereum` into `http://` or `https://` pages, never into `file://` URLs.

### 3. Install MetaMask
Download from **[https://metamask.io](https://metamask.io)** and create or import a wallet.

---

## 🔧 Configuration

Open `index.html` and find the `CONFIG` object near the top of the `<script>` section.  
Fill in **2 values** before using the app:

```js
const CONFIG = {
  CONTRACT_ADDRESS: "PASTE_YOUR_CONTRACT_ADDRESS_HERE",  // ← Your deployed contract
  PINATA_JWT:       "PASTE_YOUR_PINATA_JWT_HERE",        // ← Your Pinata API JWT
  // ... rest is pre-configured
};
```

> ⚠️ **Never commit real values** of `CONTRACT_ADDRESS` or `PINATA_JWT` to a public repo.  
> Use environment variables or a backend proxy for production deployments.

---

## 📜 Smart Contract Deployment

The contract is in [`DecentraVault.sol`](./DecentraVault.sol).  
Deploy it for free using **Remix IDE** — no installation required.

### Step-by-Step

1. **Get Testnet MATIC** (free)
   - Visit [https://faucet.polygon.technology](https://faucet.polygon.technology)
   - Select **Amoy** → paste your MetaMask address → click Submit

2. **Open Remix IDE**
   - Go to [https://remix.ethereum.org](https://remix.ethereum.org)

3. **Create & Compile**
   - Create a new file → paste the contents of `DecentraVault.sol`
   - Go to **Solidity Compiler** tab → select version `0.8.19` → click **Compile**

4. **Deploy**
   - Go to **Deploy & Run** tab
   - Set Environment to **`Injected Provider - MetaMask`**
   - Confirm MetaMask is on **Polygon Amoy Testnet**
   - Click **Deploy** → approve the MetaMask transaction

5. **Copy Contract Address**
   - The deployed address appears in **Deployed Contracts** at the bottom left of Remix
   - Paste it into `CONFIG.CONTRACT_ADDRESS` in `index.html`

---

## 🔑 Pinata API Setup

1. Sign up (free) at [https://www.pinata.cloud](https://www.pinata.cloud)
2. Go to **API Keys** in the dashboard
3. Click **+ New Key** → enable **`pinFileToIPFS`** permission → click Generate
4. Copy the **JWT** (starts with `eyJ...`)
5. Paste it into `CONFIG.PINATA_JWT` in `index.html`

---

## 🔄 How It Works

```
User selects a file
        │
        ▼
[1] IPFS Upload
    POST → Pinata API
    Returns: IpfsHash (CID)
        │
        ▼
[2] Blockchain Transaction
    contract.uploadFile(cid)
    Waits for tx.wait() confirmation
        │
        ▼
[3] Vault Refresh
    contract.getUserFiles()
    Re-renders the file list with clickable IPFS gateway links
```

---

## 📋 Smart Contract ABI

```solidity
// Store a file CID on-chain
function uploadFile(string memory _cid) public

// Retrieve all CIDs for the connected wallet
function getUserFiles() public view returns (string[] memory)

// Get number of stored files
function getFileCount() public view returns (uint256)
```

---

## 🔒 Security Notes

- **No private keys** are stored or transmitted anywhere
- **No real API keys** are hardcoded — only `PASTE_YOUR_..._HERE` placeholders
- Each wallet's files are **private** — only the owner can read their own vault
- The Pinata JWT in the frontend is visible in source; for production, proxy it through a backend

---

## 🌐 IPFS Gateway

Files are accessible via:
```
https://gateway.pinata.cloud/ipfs/<CID>
```

You can also use any public IPFS gateway:
```
https://ipfs.io/ipfs/<CID>
https://cloudflare-ipfs.com/ipfs/<CID>
```

---

## 📸 Screenshots

> Connect MetaMask → Upload a file → Watch it get pinned to IPFS → See it recorded on-chain in the Vault.

---

## 📄 License

MIT License — free to use, modify, and distribute.

---

## 🙏 Acknowledgements

- [Ethers.js](https://ethers.org/) — Web3 JavaScript library
- [Pinata](https://www.pinata.cloud/) — IPFS pinning service
- [Polygon](https://polygon.technology/) — Layer 2 blockchain
- [Tailwind CSS](https://tailwindcss.com/) — Utility-first CSS framework
- [Remix IDE](https://remix.ethereum.org/) — Browser-based Solidity IDE
