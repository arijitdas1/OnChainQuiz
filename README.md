# OnChainQuiz

A beginner-friendly, fully on-chain quiz system built with Solidity. This smart contract allows the owner to manage quiz questions and users to submit their answers, with instant on-chain verification of correctness!

---

<img width="1440" height="730" alt="Screenshot 2025-10-29 at 1 54 37 PM" src="https://github.com/user-attachments/assets/603168d2-6dd8-4e40-8acf-aeb8994b594c" />

## 🚀 Project Description

**OnChainQuiz** is an Ethereum smart contract that brings quizzes directly to the blockchain. Designed for learning, fun, and transparency, this contract lets the owner create questions and anyone on the network submit answers. The correctness of responses is checked on-chain, making the process secure, trustless, and tamper-proof.

---

## 🤔 What It Does

- **Owner** adds quiz questions and correct answers (answers are stored as hashes for privacy).
- **Users** see the questions and submit their answers in plain text.
- The smart contract instantly verifies if the answer is correct by hashing the input and comparing it to the stored hash.
- Users can check if they got a question right, all on-chain, with no off-chain dependencies!

---

## 🌟 Features

- **Add Questions:** Only the contract owner can add questions, ensuring quiz integrity.
- **Answer Submission:** Anyone can submit answers to any question.
- **On-Chain Verification:** Answers are validated instantly on-chain using cryptographic hashing.
- **Privacy:** Correct answers are stored as hashes, so no one can easily guess them from the blockchain data.
- **Progress Tracking:** Users can check if they've answered a question correctly.
- **Events:** Emits events for question addition and answer submissions for easy front-end integration.

---

## 📝 Example Usage

1. **Owner:**  
   - Calls `addQuestion("What is the capital of France?", "Paris")`.

2. **User:**  
   - Calls `submitAnswer(questionId, "Paris")`.
   - The contract compares the hash of "Paris" to the stored hash.

3. **Verification:**  
   - Anyone can call `checkAnswer(userAddress, questionId)` to verify the result.

---

## 🔗 Deployed Smart Contract

- **Network:** Ethereum (via Sourcify)
- **Contract Address:** [`0xBCcF64d139f6B74FC992Fa635f5889336D6330f1`](https://repo.sourcify.dev/11142220/0xBCcF64d139f6B74FC992Fa635f5889336D6330f1/)

---

## 👶 Beginner-Friendly

- **No prior blockchain knowledge required to interact!**
- Clear function names and documentation.
- Solid foundation for learning Solidity, on-chain logic, and decentralized apps.

---

## 💡 Tech Stack

- **Solidity:** v0.8.20
- **Ethereum / EVM compatible chains**

---

## 📜 Smart Contract Source

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// (See full code in the repository)
```

---

## 🙌 Get Started

1. Clone the repo & deploy your own version.
2. Interact using ethers.js, web3.js, or any Ethereum wallet.
3. Extend or customize for your own quiz dApp!

---

## 📣 Contributing

Ideas, feedback, and contributions are welcome!  
Open an issue or submit a PR to help make OnChainQuiz even better.

---

## 🛡️ License

MIT

---
