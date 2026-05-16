# Word Embeddings & NLP

## Definition

**Word Embeddings** represent words as dense vectors in a continuous space such that semantically similar words are close together.

**Distributional Semantics**: a word's meaning is determined by the context words it appears with.
> "You shall know a word by the company it keeps." — Firth

## Vector Operations

### Dot Product
For vectors **u** = (u₁, u₂, u₃) and **v** = (v₁, v₂, v₃):

$$\mathbf{u} \cdot \mathbf{v} = u_1v_1 + u_2v_2 + u_3v_3$$

**Example:** u = (1, 2, 3), v = (4, 5, 6)
u · v = 4 + 10 + 18 = **32**

### Norm (Vector Length)
$$\|\mathbf{u}\| = \sqrt{u_1^2 + u_2^2 + u_3^2}$$

**Example:** u = (1, 2, 3)
‖u‖ = √(1 + 4 + 9) = √14 ≈ **3.742**

### Cosine Similarity
$$\cos(\mathbf{u}, \mathbf{v}) = \frac{\mathbf{u} \cdot \mathbf{v}}{\|\mathbf{u}\| \cdot \|\mathbf{v}\|}$$

- Range: [−1, 1]; 1 = identical direction, 0 = orthogonal, −1 = opposite
- Measures **angular similarity**, ignoring vector magnitude
- High cosine similarity → words used in similar contexts → semantically "close"

*(Reference: L9 Slide 28)*

## Word2Vec & GloVe

| Model | How it trains | Key idea |
|---|---|---|
| **Word2Vec** | Predict surrounding words (CBOW) or target word from context (Skip-gram) | Context window defines similarity |
| **GloVe** | Factorize word co-occurrence matrix | Global statistics over whole corpus |
| **BERT / Transformers** | Bidirectional context with attention | Context-dependent embeddings (different "bank" in different sentences) |

Word2Vec and GloVe produce **static embeddings** — one vector per word regardless of context.

## Why Antonyms Have High Similarity

Antonyms like "hot/cold", "good/bad" frequently appear in the **same contexts**:
- "The weather is **hot**" / "The weather is **cold**"
- "The food is **good**" / "The food is **bad**"

→ Both words have very similar context word distributions
→ Their embedding vectors end up close together

**Limitation:** Word2Vec/GloVe learn "where a word appears" not "what a word means" — they cannot distinguish synonyms from antonyms.

*(Reference: L9 Slides 24–26 — distributional semantics and Word2Vec training)*

## Embeddings in Classification

Modern NLP pipeline:
```
Text → Tokenization → Embeddings → Model (e.g., classifier head) → Prediction
```

**Tokenization** (BPE — Byte-Pair Encoding):
- Splits text into subword units
- Handles unknown/rare words: "unbelievable" → "un" + "believ" + "able"
- Used in GPT, BERT, etc.

## Sentiment Classification (COMP1945 Assignment)

System prompt design for LLM-based sentiment classifier:
- Define the task clearly: "classify as positive/neutral/negative"
- Specify output format: structured JSON output
- Set response constraints: no explanation, just classification

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "High cosine similarity = same meaning" | High similarity = same context usage; antonyms can have high similarity |
| "Norm is the same as dot product" | Norm = √(u·u); dot product requires two different vectors |
| "Embeddings capture dictionary meaning" | Embeddings capture distributional/statistical patterns, not definitional meaning |
| "All embeddings are context-independent" | BERT/transformers produce context-dependent embeddings; Word2Vec is static |

## Example Question (2-3 sentences)

**Q: Why can embeddings give high similarity even for antonyms?**

Word embeddings are trained based on distributional semantics — a word's representation is shaped by the words that appear around it. Antonyms like "hot" and "cold" or "good" and "bad" frequently occur in identical sentence frames, so their surrounding contexts are nearly identical. As a result, Word2Vec/GloVe cannot distinguish them, and their vectors end up pointing in similar directions despite opposite meanings.

## Related Notes

[[06_prompt_engineering_injection]] — using LLMs for classification tasks
[[02_ml_models_overview]] — NLP models fit into the broader ML taxonomy
