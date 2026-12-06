---
# AI-generated documentation (not reviewed by a human)
name: algorithm-design
description: Plan and validate algorithms, correctness, complexity, and test harnesses.
---

# Algorithm Design

Plan before implementing unless asked otherwise.

1. Define inputs, outputs, constraints, assumptions, and edge-case behavior. Inspect relevant code and tests when available.
2. Choose a suitable algorithm; explain the core idea and give pseudocode.
3. Prove correctness with an invariant or concise proof.
4. State time and auxiliary-space complexity, specifying worst-case, average, or amortized.
5. Design a harness covering boundaries, duplicates/ties, adversarial cases, and invalid inputs per contract. Use a brute-force oracle or properties for small randomized tests; fix the seed and report failures. Test performance separately near input limits.
6. Note material trade-offs and risks, such as overflow, recursion depth, mutation, or precision.

Keep answers concise. Omit irrelevant sections; don’t invent requirements or expected outputs.

