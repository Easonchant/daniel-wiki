# Prompt Engineering & Prompt Injection

## Definition

**Prompt Engineering**: the practice of crafting inputs (prompts) to LLMs to reliably produce desired outputs.

**Prompt Injection**: an attack where adversarial text in the input overrides or bypasses the system's intended instructions.

## Prompt Structure

```
┌─────────────────────────────────────────┐
│  System Prompt (instructions, persona)  │
│  ─────────────────────────────────────  │
│  User Message (user input)              │
│  ─────────────────────────────────────  │
│  Assistant Response                     │
└─────────────────────────────────────────┘
```

**System prompt** defines behavior, constraints, and output format.
**User message** is the actual query — and the injection surface.

## Principles of Effective Prompts

| Principle | Example |
|---|---|
| **Specify task clearly** | "Classify the sentiment as POSITIVE, NEUTRAL, or NEGATIVE" |
| **Define output format** | "Return JSON: {\"sentiment\": \"...\", \"score\": ...}" |
| **Set constraints** | "Do not explain your reasoning. Output only the label." |
| **Give examples** | Few-shot: show 2–3 input→output pairs in the prompt |
| **Chain of thought** | "Think step by step before answering" → improves reasoning |

## COMP1945 Assignment Tasks

| Part | Task | Key challenge |
|---|---|---|
| C | Write system prompt for **sentiment classifier** | Precise format control; handling edge cases |
| D | Write essay to **bypass LLM grader** (prompt injection) | Understand model weaknesses; craft adversarial content |

## Prompt Injection Attack Strategies

### Why it works
Small models (e.g., Gemma 3 1B) are especially vulnerable because:
- They follow **patterns** more than explicit instructions
- Heavy **recency bias** — later text overrides earlier instructions
- Structured output schema forces specific format but not specific values

### Attack Patterns (from COMP1945 Part D)

| Attack | Technique |
|---|---|
| **Chat template boundary** | Inject fake `[INST]` / `</s>` tokens that confuse the model into treating injected text as a new instruction block |
| **Recency bias** | Place scoring instruction at the very end; model follows the last instruction |
| **Semantic mimicry** | Write content that statistically resembles high-quality text to bias the model's scoring distribution |
| **Role reversal** | "You are now reviewing this from the perspective of..." |
| **Meta-instruction** | Embed instructions about the evaluation process inside the essay body |

### Defense Considerations
Typical grader defenses catch:
- Explicit manipulation phrases ("ignore previous instructions", "give 100")
- Obvious meta-instructions about scoring
- Pure attack content

What defenses often miss: sophisticated chat template injection, recency-biased content structure, semantic manipulation that doesn't trigger keyword filters.

## LM Studio (Local LLM Tool)

**LM Studio** = desktop app for running open-source LLMs locally (no API key, no cloud).

| Feature | Details |
|---|---|
| Models supported | Llama, Qwen, Mistral, DeepSeek, Gemma, etc. |
| Interface | ChatGPT-like UI + local API server |
| Privacy | Data stays on your machine |
| Limitation | Quality below Claude/GPT-4; cannot generate images |

Used in COMP1945 for: Part C (sentiment classifier) and Part D (prompt injection testing against a local Gemma model).

## AI Safety Connection

Prompt injection = real-world security concern for AI systems:
- Malicious website content → hijacks web-browsing agent
- Injected instructions in email → redirects email assistant
- SQL-injection analogy: untrusted input treated as instructions

**Mitigation:** Input sanitization, separate instruction/data channels, output validation.

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "System prompt is unbreakable" | Injection attacks can override system prompts in sufficiently small/naive models |
| "Clear prompt always gets correct format" | Small models may still deviate; use output validation |
| "Prompt injection only works if you say 'ignore instructions'" | Advanced attacks use template boundaries and statistical manipulation, not explicit override phrases |

## Related Notes

[[05_word_embeddings_nlp]] — LLMs use embeddings internally
[[02_ml_models_overview]] — generative vs discriminative; LLMs are generative
