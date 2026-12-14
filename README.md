<p align="center">
  <img src="./ui/logo.png" alt="Flying Tomato Rebel Mascot" width="128" />
</p>

# Flying Tomato Linux Browser (`v0.01`)

**Dual-Mode Sovereign `.tomato` & Fail-Closed Exit Relay Browser for Debian / Ubuntu Linux**

Release **0.01** (wire protocol version **0.01**, Contract **1**). Native Debian/Ubuntu Linux browser built on the Flying Tomato **Decentralized Identity Naming System (DINS)** — resolving public-facing `.tomato` / `sub.xyz.tomato` / `dins://` domains and RFC 1436 Gophermaps strictly over zero-knowledge I2P garlic routing, while providing reverse-compatible clearnet `https://` browsing and live **TLS 1.3 `X25519MLKEM768`** certificate inspection exclusively through a fail-closed **Private or Public Exit Relay**.

> **Technical White Paper:** Read the complete 39-page technical specification with 9 vector TikZ diagrams (including the Legacy DNS vs. DINS contrast and Complete Macro Network Model) in [`whitepaper/flying-tomato-whitepaper.pdf`](./whitepaper/flying-tomato-whitepaper.pdf).

---

## What's All This Flying Tomato Business?

Ever wonder why a winged pirate tomato is hurtling straight at the surveillance Internet?

Because the modern web still forces you to trade your IP address, your DNS history, your phone metadata, and your wallet activity to centralized gatekeepers—and even legacy anonymity tools like Tor still wrestle with centralized directory authorities, single-circuit traffic correlation, plaintext local overlays, and harvest-now-decrypt-later quantum eavesdropping.

**Flying Tomato (`v0.01`)** is a rebellious, post-quantum peer-to-peer network engineered from scratch to replace that fragile stack with one cohesive, zero-IP ecosystem—where a single **24-word recovery phrase** deterministically unlocks everything you need to communicate, browse, transact, and self-host without ever leaking your network location:

- **Sovereign `.tomato` DINS Naming (Zero ICANN, Zero IP):** The **Decentralized Identity Naming System (DINS)** maps human-readable addresses like `crazymonkey.tomato` or `dins://rebel.tomato` through blinded `scrypt` tokens and a Genesis-anchored Merkle-DAG (`05/Dec/2026` *Times* Genesis Leaf-0) with dual `Ed25519 + NIST FIPS 205 SLH-DSA-SHA2-128f` proofs. Sites default to **Private** (exact-address only) or opt in to **Public Searchable** discovery via embedded ZK-Gopher search.
- **Mandatory-Garlic VoDINS Calls & Messaging:** Real-time **Voice over DINS (`ft-vodins-pq-v1`)** and messaging run *always* over zero-knowledge garlic routing with hybrid `X25519 + ML-KEM-768` (FIPS 203) ratchets and constant-rate 160-byte cover padding—no clearnet fallback, no WebRTC IP leaks.
- **Self-Healing Garlic Data Swarms:** Files, mailboxes, and `.tomato` web pages are striped into blinded 512-byte **Reed-Solomon `RS(4,2)`** shards across a three-tier weighted fair queuing mesh (`0x1098` passive / `0xe9dc` active / `0xeadd` miner).
- **Post-Quantum DeFi & Blockchain Bridge:** Two-layer **`X25519MLKEM768`** (`0x11EC`) DINS-to-IP tunneling lets your local wallet fetch Chainlink/Uniswap v3 quotes and broadcast locally signed Ethereum, Bitcoin, and Solana transactions without your IP ever touching an RPC node—and without any relay ever seeing your keys.
- **Encrypted Debian Containers & Fail-Closed 15-VPN Exit Mesh:** Spin up two-level seed-derived **LUKS2** isolated Debian virtual machines to host live `.tomato` blogs or services, and browse clearnet or Debian APT mirrors strictly through a fail-closed **Private or Public Community VPN Exit Relay** (supporting 15 API-enabled VPN providers).

Curious? Pick a browser to explore `.tomato` sites in minutes, run a full node on Linux, macOS, or Windows to strengthen the mesh, install the serverless-resilient Android client, or dive into the **39-page Technical White Paper** by **Hastiin Hóyą́**.

### Explore the Flying Tomato `v0.01` Ecosystem

| Distribution | Platform / Role | Repository |
| :--- | :--- | :--- |
| **Linux Full Node** | Canonical Root — Full Node, Encrypted 14-Workspace GUI & `--headless` Server | [`mickpister/flying-tomato-full-node`](https://github.com/mickpister/flying-tomato-full-node) |
| **macOS Full Node** | Purely Native Apple Silicon/Intel Full Node, Swift `WKWebView` GUI & Headless Server | [`mickpister/flying-tomato-full-node-mac`](https://github.com/mickpister/flying-tomato-full-node-mac) |
| **Windows Full Node** | Purely Native Windows Full Node, Edge WebView2 + DPAPI GUI & Headless Server | [`mickpister/flying-tomato-full-node-windows`](https://github.com/mickpister/flying-tomato-full-node-windows) |
| **Android Handset** | Serverless-Resilient P2P Messenger, VoDINS Phone, Data Swarm & Web3 Wallet | [`mickpister/flying-tomato-android`](https://github.com/mickpister/flying-tomato-android) |
| **Linux Browser** | Dual-Mode `.tomato` DINS, ZK-Gopher Search & Fail-Closed Exit-Relay Browser (Debian/Ubuntu) | [`mickpister/flying-tomato-linux-browser`](https://github.com/mickpister/flying-tomato-linux-browser) |
| **Windows Browser** | Native Edge WebView2 + DPAPI `.tomato` DINS & Fail-Closed Exit-Relay Browser | [`mickpister/flying-tomato-windows-browser`](https://github.com/mickpister/flying-tomato-windows-browser) |
| **macOS Browser** | Native Cocoa `WKWebView` + Keychain `.tomato` DINS & Fail-Closed Exit-Relay Browser | [`mickpister/flying-tomato-mac-browser`](https://github.com/mickpister/flying-tomato-mac-browser) |
| **Bitcoin Full Node** | Standalone Post-Quantum Bitcoin Core (`2mato1z...` / Dual-Mode P2TR+Annex) with Embedded C++20 Flying Tomato Full Node | [`mickpister/bitcoin-flying-tomato`](https://github.com/mickpister/bitcoin-flying-tomato) |
| **Technical White Paper** | 39-Page Architecture Specification & Formal Proofs by **Hastiin Hóyą́** (9 TikZ Diagrams) | [`whitepaper/flying-tomato-whitepaper.pdf`](./whitepaper/flying-tomato-whitepaper.pdf) |

---

## Key Capabilities

### 1. Dual Private Browser Architecture (Zero Clearnet Leakage)
- **Mode A — Sovereign `.tomato` DINS Mode (Always-Garlic, Default):**
  - Resolves `.tomato`, `sub.xyz.tomato`, `dins://`, and `gopher://*.tomato` addresses via blinded `scrypt` tokens, Genesis Merkle-DAG Leaf-0 (`MERKLE_GENESIS_ROOT`, `05/Dec/2026`), and dual `Ed25519 + NIST FIPS 205 SLH-DSA-SHA2-128f` proofs ([`src/dins-resolver.mjs`](./src/dins-resolver.mjs)).
  - **Private-by-Default vs. Opt-In Public Searchable Visibility:** `.tomato` domains default to **Private** (exact-address-only via blinded `tk`, zero search exposure, never indexed on lookup). Only domains whose owner explicitly signs an opt-in `ft-dins-public-listing-v1` (`visibility: "public"`, dual-signed by `edPub` + per-token `tkPub`) appear in `dins-directory` and auto-index into ZK-Gopher Search; publishing a zero-plaintext `makePrivateDinsSwitch` tombstone immediately purges them from search while preserving FCFS ownership.
  - Works 100% natively with **zero clearnet DNS or IP exposure**.
- **Mode B — Reverse-Compatible Clearnet Web Mode (Strict Fail-Closed Exit Relay):**
  - Normal internet websites (`https://`, `http://`, clearnet `gopher://`) and remote TLS certificate reads are **strictly blocked (`FAIL_CLOSED_NO_EXIT_RELAY`)** unless the user activates either:
    1. **Private Exit Relay:** Inserts a sanitized WireGuard or OpenVPN configuration from one of the **15 verified API + key-enabling VPN providers** (`mullvad`, `ivpn`, `airvpn`, `protonvpn`, `windscribe`, `pia`, `azirevpn`, `mozilla`, `nordvpn`, `surfshark`, `ovpn`, `warp`, `tailscale`, `hideme`, `njalla` — with 17 local zero-leak SVG favicons) or opt-in University of Tsukuba VPN Gate (requiring explicit 3-month academic log policy acknowledgment).
    2. **Public Exit Relay (Opt-In Network Support):** Configures a VPN provider and checks **Opt-In Public Exit Relay** to broadcast a cryptographically signed `ft-public-exit-lsa-v1` advertisement supporting the community with shared exit bandwidth, monitored by the **2-second watchdog** (`createExitVpnWatchdog`) that triggers instant `EXIT-REVOKE` (`ttlMs: 0`) and host `nftables` kill-switch isolation on tunnel drop.
    3. **Community Public Exit Pool Client:** Routes clearnet browsing through another operator's signature-verified `ft-public-exit-lsa-v1` relay over I2P garlic.

### 2. Live TLS Certificate Reader Through Private or Public Exit Relays (`src/tls-inspector.mjs`)
- Reads and verifies any remote website's live X.509 certificate chain directly through the active Exit Relay.
- Negotiates **OpenSSL 3.5+ TLS 1.3** with hybrid post-quantum key exchange **`X25519MLKEM768` (IANA `0x11EC`)** when supported by the server.
- Inspects full certificate chain (`peerCertificate` → intermediates → root), Subject/Issuer CN & O, SANs, serial number, validity & days remaining, SHA-256 fingerprint, **SPKI SHA-256 pin**, public key algorithm/curve, CA authorization verdict, HSTS/CSP headers, and computes a deterministic **TLS Trust Score (`0..100`)** fed directly into the embedded search ranking engine.
- Enforces a strict **DNS + IP SSRF Firewall** (`isPrivateIp`) blocking loopback, RFC-1918, CGNAT, link-local, and IPv6 ULA targets before opening any clearnet socket, and strips scripts/iframes/tracking pixels from rendered clearnet HTML.

### 3. Optionally Destructive (Amnesic) vs. Persistent Mode + Android-APK Entropy Cross-Check (`src/entropy-ceremony.mjs`)
- **Destructive Mode (Default):** Generates a fresh RAM-only ephemeral identity with zero disk persistence. Clicking **Burn Session** (or closing the launcher) immediately zeroizes all private key TypedArrays (`fill(0)`), purges RAM search history/cache, and rotates to a fresh amnesic identity.
- **Persistent Sovereign Mode (Full Flying Tomato Protocol):**
  - Cross-checked byte-for-byte against [`flying-tomato-android/src/lib/flyingtomato/phrase.ts`](https://github.com/mickpister/flying-tomato-android) (`encodeBip` / `openBip` / `phraseSeed` / `phoneFromMnemonic`) using the identical 2,048-word `bip39.txt` non-repeating, reversal-safe deck and `PBKDF2-SHA512(c=2048)` seed derivation — meaning any 24-word phrase created in this Debian browser restores **identically** on Android (including the exact 10-digit offline telephone number!).
  - **4-Source Anti-Collapse Entropy Harvester (`harvestMultiSourceEntropy`):** Combines four independent, domain-separated sources so no two randomization streams collapse:
    1. Interactive 256-byte pointer/timing pad pool (matching Android `ceremony.tsx`: `200 + pool[11]` samples at `> 40ms` cadence)
    2. Linux kernel `getrandom(2)` (`crypto.randomBytes(64)`)
    3. Independent raw `/dev/urandom` file descriptor read (64 bytes)
    4. 64-sample `process.hrtime.bigint()` nanosecond CPU scheduling jitter + OS telemetry + monotonic counter
    whitened through two-stage `SHA-512` + `HKDF-SHA256` with Shannon entropy audit and immediate buffer zeroization.
  - **Full Security Certificate Minting:** Automatically generates and self-verifies the Node Genesis & Epoch-0 chain (`core/nodeid.mjs`), Parental Identity with real `secp256k1` `zkroll` Schnorr proof, sub-nested entangled `browser.<handle>.tomato` Epoch Keyring Certificate (`core/dins-cert.mjs`), dual `Ed25519 + NIST FIPS 205 SLH-DSA-SHA2-128f` ownership proof, opaque `ftpk-pgp-v1` armored key block (RFC-4880 CRC-24), and an `AES-256-GCM` encrypted `vault.ftb` (`chmod 0600`, zero plaintext on disk).

### 4. Embedded Cryptographic Zero-Knowledge Gopher Crawler & Next-Gen Autonomous Search Engine (`src/zk-gopher-search.mjs`)
Replaces legacy Google/clearnet search dependencies with a 100% autonomous, local + swarm-federated search engine (`ft-zk-gopher-v1`):
- **BM25F Multi-Field Lexical Ranking:** Weighted across `title (4.0×)`, `domain (3.5×)`, `headings (2.5×)`, `inbound anchors (2.5×)`, `gopher selector (2.0×)`, and `body (1.0×)`, with Porter-style suffix stemming and stop-word filtering.
- **Exact Phrase & Proximity Boost:** Supports `"quoted phrases"`, `-exclude`, `site:*.tomato`, `scope:dins|clearnet|gopher|all`, `pq:only`, and `tls:pq`.
- **Local 128-Dim Semantic Vector Cosine Similarity:** Deterministic L2-normalized TF-IDF random-projection hash vectors computed 100% on-device.
- **Cryptographically-Weighted Iterative PageRank (25 rounds, $d=0.85$) + HITS (Hubs & Authorities, 15 rounds):** Weights link-graph authority by FIPS 205 `SLH-DSA-SHA2-128f` `.tomato` certifications, Merkle Leaf-0 anchoring, and live Exit-Relay TLS 1.3 `X25519MLKEM768` trust scores — penalizing spam farms and unverified mirrors.
- **64-Bit SimHash Near-Duplicate Collapsing:** Automatically collapses near-identical mirrors (Hamming distance $\le 3$) while preserving the highest-authority canonical document.
- **Zero-Knowledge Blinded Index Swarm Shards:** Maintains a parallel `HMAC-SHA256` blinded inverted index exportable as `AES-256-GCM` encrypted, `RS(4,2)` 512-byte Reed-Solomon Data Swarm cells — zero plaintext keywords ever touch relay nodes.

### 5. Zero-Plaintext-Overlay Encrypted Loopback IPC (`src/browser-server.mjs`)
- Strictly bound to `127.0.0.1:8790` with per-launch 256-bit `X-FT-Session`, strict CSP (zero `'unsafe-inline'`, `frame-ancestors 'none'`, zero remote favicons/CDNs), and ephemeral **`X25519 + HKDF-SHA256 + AES-256-GCM`** authenticated RPC with strictly monotonic `seq` anti-replay protection.

### 6. Full-Node-Identical Network Merge (`core/fednet.mjs` + `src/network-merge.mjs`)
This browser merges with the Flying Tomato network using the **exact, SHA-256 byte-identical `fednet.mjs` federation engine** shared with `flying-tomato-full-node` (Linux, macOS, Windows):
- **I2P SAM 3.1 Stream Dialer (`127.0.0.1:7656`):** Zero clearnet, zero IPFS.
- **Exact Full-Node Merge Wire Sequence:** Signed Node Genesis + 7-day Epoch Chain → `POST /v1/discover { mode: "join", chain, dest, hello }` with bound PCH bulb verification (`verifyChain` + `openBoundBulb`) → peer observation (`flying-tomato-node-observed-v1`) → topological `seq`-ordered `mode: "have"` → `mode: "get"` → `mode: "chain"` → `admitEntry` → `POST /v1/seed/list { mode: "claims" | "challenge" }` 512-byte swarm seeding verification.
- **Bidirectional Full-Node Compatibility:** Exposes `/v1/discover`, `/v1/card`, `/v1/health`, and `/v1/seed/list` so full nodes can mutually join, sync DAG deltas, and challenge this browser identically to another full node.
- **Mode-Aware Storage Discipline:** Mounts `fednet` in volatile `/dev/shm` (`0700`, wiped on Burn/exit) in Destructive Mode, and in `<dataDir>/federation` (`0700`) in Persistent Mode.

---

## Quick Start on Debian / Ubuntu Linux

Requires **Node.js `>= 22.6.0`** (for OpenSSL 3.5+ `X25519MLKEM768` TLS 1.3 support).

```bash
git clone https://github.com/mickpister/flying-tomato-linux-browser.git
cd flying-tomato-linux-browser

# One-click Debian/Ubuntu install (registers `dins-browser` CLI & desktop icon)
bash debian/install-browser.sh

# Launch in Destructive (RAM-only amnesic) mode (default)
dins-browser

# Launch in Persistent Sovereign mode (24-word ceremony + security certs + encrypted vault)
dins-browser --persistent

# Run headless ZK-Gopher crawler over .tomato DINS & Gopher seeds
dins-browser --headless-crawler

# Build native Debian package (`flying-tomato-linux-browser_0.01_all.deb`)
bash debian/build-deb.sh
```

---

## Verification & Cross-Repository Parity

```bash
npm test
```

- **8/8 test suites passing (0 failures, 0 skips):**
  1. 5-way SHA-256 byte-identical core parity with `flying-tomato-full-node` (`protocol.mjs`, `contract.mjs`, `nodeid.mjs`, `dins-cert.mjs`, `dins-bridge.mjs`, `dins-bridge-tls.mjs`, `voip-engine.mjs`, `exit-vpn.mjs`, `swarm.mjs`, `fednet.mjs`) and `flying-tomato-android` (`bip39.txt`), plus white paper PDF parity and zero legacy brand artifacts.
  2. Exact Android-APK 24-word entropy encoding/decoding, `PBKDF2-SHA512` seed, 10-digit offline phone derivation, and 4-source anti-collapse uniqueness audit across 25 consecutive generations.
  3. Destructive (RAM-only zeroize/burn) vs. Persistent (`0600` encrypted `vault.ftb`, Genesis/Epoch chain, `zkroll` Schnorr proof, FIPS 205 `SLH-DSA-SHA2-128f`, opaque `ftpk-pgp-v1` armor) lifecycle audit.
  4. ZK-Gopher Search Engine: BM25F multi-field ranking, PageRank/HITS cryptographic authority, 64-bit SimHash near-duplicate collapsing, and blinded `RS(4,2)` 512-byte swarm shard recovery tolerating 2 lost cells per 6-cell stripe.
  5. Strict Fail-Closed clearnet blocking, anti-RCE WireGuard/OpenVPN sanitization, Tsukuba 3-month log gate, live TLS 1.3 X.509 certificate inspection, SSRF firewall, 2-second watchdog `EXIT-REVOKE`, and Community Public Exit Pool opt-in.
  6. Encrypted loopback server (`127.0.0.1`), strict CSP, local zero-leak SVG icons, `X25519+HKDF-SHA256+AES-256-GCM` IPC, and `409 Conflict` anti-replay enforcement.
  7. Live bidirectional network merge between an actual `flying-tomato-full-node` (`fednet.mjs`) instance and `flying-tomato-linux-browser`, verifying `join` / `verifyChain` / `openBoundBulb` / `have` / `get` / `admitEntry` / bidirectional 512-byte swarm seeding challenges, independent Leaf-0 `MERKLE_GENESIS_ROOT` inclusion proofs, automatic ZK-Gopher indexing, and Destructive-mode `/dev/shm` wipe on burn.

---

## License, Attribution & Security

- **Author & Copyright:** `Copyright (c) 2026 Hastiin Hóyą́`
- **License:** Governed by the **Modified Conditional MIT License** in [`LICENSE`](./LICENSE), covering all software, internal cryptographic and networking functionality, forks, derivative works, and the Technical White Paper (`whitepaper/flying-tomato-whitepaper.pdf`). **Hastiin Hóyą́** retains full modification and revocation rights (with prior compliant releases grandfathered unless post-notification utilization is initiated, and permanent unfettered MIT rights reserved for non-commercial academic research and study with no financial gain).
- **Security Disclosures:** See [`SECURITY.md`](./SECURITY.md) for responsible cryptographic and zero-IP vulnerability reporting.

## Discoverability & Related Topics

`tor-alternative` · `tor-replacement` · `tor-browser-alternative` · `onion-routing-replacement` · `garlic-routing` · `i2p-network` · `anonymous-browser` · `darknet-browser` · `censorship-resistant-network` · `zero-ip-networking` · `post-quantum-cryptography` · `ml-kem-768` · `x25519mlkem768` · `slh-dsa` · `zero-knowledge-proofs` · `merkle-dag-ledger` · `end-to-end-encrypted-messenger` · `decentralized-dns` · `dins` · `tomato-domains` · `encrypted-voip` · `vodins` · `private-web-browser` · `luks2-encrypted-containers` · `vpn-exit-relay` · `p2p-mesh-network` · `reed-solomon-data-swarm` · `uniswap-v3-privacy` · `defi-privacy-bridge` · `sovereign-digital-identity`
