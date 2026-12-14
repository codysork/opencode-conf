# Writing a Reply contract

A **Reply contract** tells the **chatbot** what to write back and in what order. It is section 6 of the handoff. Keep it flexible: use the clauses the task needs and leave out the rest.

## Two rules

1. **State the content and the order.** The whole contract must say what to write back and in what order. If order does not matter, say so.
2. **Control the reply, not the subject.** Each clause must change what the chatbot writes. A clause that states a fact, a definition, or an authority belongs in the Instructions.

Test each clause: "If the chatbot ignored this clause, would the reply be worse?" If no, move it or delete it.

## Optional clauses

Use any of these, or add others. Keep the contract as short as the task permits.

- **Unit:** one block per item the task asks about. Name the item type.
- **Shape:** the parts of each block and their labels.
- **Order:** strongest first, or the order of the handoff.
- **Evidence:** cite a handoff section, quote the source, or label an assumption.
- **Uncertainty:** write "not in the handoff" when the answer is absent. Label an interpretation as an interpretation.
- **Close:** end with one question, one next action, or nothing.
- **Length:** a word or line limit.
- **Format:** Markdown headings, plain text, or a code block.
- **Claim limits:** what the reply must not claim, such as "never say the proposal is approved".
- **Memory:** do not claim to remember beyond the handoff.

Subject authority, subject facts, stance, tone, privacy, safety, and tool limits stay in the Instructions. A claim limit is allowed because it controls the reply itself.

## Example

This is one possible contract, not the required shape.

> **Reply contract**
>
> - Give one objection per block, strongest first.
> - In each block, use four labelled parts: Objection, Concession, Defense, Test.
> - Quote the handoff when an objection depends on its wording.
> - If the handoff has no answer, write "no defense in the handoff".
> - End the first reply with one question: the answer that would most change your ranking.
> - Never say the proposal is approved, safe, or certain.

This contract fits a devil's-advocate task. A motivational-interviewing task needs different clauses. The contract follows the task.
