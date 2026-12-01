---
title: "Evaluating Quantum Advantage Claims in Finance"
date: 2026-05-12
tags: ["quantum-computing", "finance", "research"]
image: "header.png"   # featured image in the home page post list
summary: "In September 2025, IBM and HSBC announced the world's first known quantum-enabled algorithmic trading demonstration, promising a 34% improvement in predictions of financial trading data. A closer look at what that claim — and quantum advantage in finance more broadly — actually rests on."
---

![Press coverage of the HSBC–IBM quantum bond-trading announcement: Bloomberg, Fortune, Bloomberg Podcasts and The Quantum Insider](header.png)

*"The first principle is that you must not fool yourself — and you are the easiest person to fool."* 

Richard Feynman

## Part 1. The HSBC–IBM announcement

In September 2025, right around the time I joined the Master of Quantum Computing at the University of Calgary, IBM and HSBC jointly announced what was described in their press materials as the world's first known quantum-enabled algorithmic trading demonstration ([IBM Quantum Blog](https://www.ibm.com/quantum/blog/hsbc-algorithmic-bond-trading); [HSBC Media Release](https://www.hsbc.com/news-and-views/news/media-releases/2025/hsbc-demonstrates-worlds-first-known-quantum-enabled-algorithmic-trading-with-ibm)). The paper promised a 34% improvement in predictions of financial trading data.[^1]

For investment banks trading billions of dollars in bonds weekly, this would have had an enormous impact. Working at one of the biggest banks in Canada, this was exactly the type of breakthrough I was hoping to be part of when joining the Master's. I was so excited about this advancement that I even gave a presentation in a business class.

However, let's look more carefully into what the paper actually claims:

> *We observe a relative gain of up to ∼ 34% in out-of-sample test scores for those models with access to **quantum hardware-transformed data over those using the original trading data or transforms by noiseless quantum simulation**. These empirical results suggest that the inherent noise in current quantum hardware contributes to this effect and motivates further studies.* [^1]

So what is the paper really saying? The advantage comes not from the properties of a quantum computer, not from the algorithm, not from the underlying structure of the data that was fed into it — but from noise. In fact, if you remove the noise, all the advantage disappears. This is problematic for two reasons. First, the result has nothing to do with quantum computation in any meaningful sense — you could, in principle, reproduce the same effect by adding classical random noise to the inputs of a classical model. Second, the noise profile of a specific quantum device is not a reproducible feature. It depends on which chip the experiment ran on that day, at what temperature, and with what calibration. Tomorrow's chip will have a different noise profile, and the 34% gain will vanish or change unpredictably. There is no theory in the paper explaining why *this* noise should help bond-trading predictions, no comparison to classical noise injection, and no demonstration that the effect survives a hardware change.

The paper is not only a pre-print never been peer-reviewed and published, but it also admits its flaws pretty much in the abstract.

So, it was a blunder. How did I miss these clues, effectively spreading misinformation? First, I didn't know better. I just started the master's, and many of the concepts were novel to me. Second, it was announced by none other than IBM and HSBC, the industry giants. Surely they must know better! Lastly, I needed to present something for the Business class — ideally something exciting, something interesting to discuss.

It turns out that similar motives drive major news outlets covering progress in quantum computing ([Bloomberg](https://www.bloomberg.com/news/newsletters/2025-09-25/hsbc-s-quantum-leap-bank-claims-world-first-in-trading-tech), [Fortune](https://fortune.com/2025/09/25/hsbc-quantum-computing-bond-trading-cusp-of-a-new-frontier/), [Yahoo Finance](https://finance.yahoo.com/news/hsbc-says-quantum-computing-trial-230522622.html), [Quantum Insider](https://thequantuminsider.com/2025/09/28/bond-trading-quantum-bond-trading-a-deeper-look-at-hsbc-and-ibms-bond-trading-study/)). How many of these authors are paid to have a deep understanding of Quantum Information, rather than to provide news-worthy material?

This paper is one notable example among many, but it points to the following observation. The quantum computing industry can be roughly divided into two groups:

1. Researchers who run experiments and circulate their results as preprints on arXiv often with careful caveats about what the results do and do not show.
2. Marketing departments and news outlets that are eager to write overblown articles about the leaps and bounds these experiments will supposedly lead to.

As Edward Farhi, the inventor of QAOA (fairly) said during the panel on Future of Quantum Computing, "*I do not care what people take away from my papers.*" [^2]

The issue is particularly exacerbated in Quantum Computing, which has inherited from CS and Physics the tradition of sharing papers in pre-print (arXiv) before having them peer-reviewed and published. In fields like biology, this is less of a problem.

This brings us to the **first lesson:**

1. Gauging Quantum Computing progress based on pop-science and financial outlets may not be the best use of your time.
2. If you do read such an article, check at least whether the paper it refers to has been published in a reputable journal. This lets you filter out the worst offenders.

Not exactly a revelation, but we had to start somewhere!


## Part 2. The elusive Quantum Advantage

At this point, we should already have an intuition that simply feeding data into a quantum computer is not enough to achieve quantum advantage.

But where does this advantage lie with respect to the financial sector? Before we can answer this question, let's review the three main categories of quantum solutions and the financial applications they are often promised to solve:

1. QPE-based (structured problems)
2. Amplitude-amplification-based (unstructured problems)
3. Heuristics for optimization problems

What do we mean by "structured"? In the context of quantum algorithms, “structured” basically means that we are trying to determine some global property of an extremely long sequence of numbers, assuming that the sequence satisfies some global regularity. [^3] Examples of such structures include periodicity (Shor's algorithm), hidden subgroup (Simon's problem) and recursive graphs (glued trees).

### 1. QPE-based (structured problems)

1. **Portfolio optimization** via covariance inversion — HHL.
2. **Risk decomposition** via qPCA.
3. **Credit scoring and fraud detection** via QSVM.
4. **Recommendation-style asset selection** via HHL-style projection onto a low-rank subspace.

All the QPE-based applications above are actually derivatives of HHL, an algorithm promising to solve a system of linear equations $A\vec{x} = \vec{b}$, where $A$ is an $n \times n$ matrix, in logarithmic, or more precisely $O(\log(n) \cdot s^2 \cdot \kappa^2 / \epsilon)$ time.

![Linear system Ax = b: an n × n matrix A, unknown vector x and known vector b](hhl.png)
{width=209}

This is important because all these applications suffer from the same fundamental problems of HHL discussed in Scott Aaronson's 2015 commentary in *Nature Physics* [^4], among which:

1. **Input loading.** Loading a classical vector of size $n$ takes $O(n)$. HHL assumes more efficient preparation of the vector using QRAM — but QRAM doesn't exist.
2. **Output reading.** Reading out all $n$ amplitudes of $\ket{x}$ requires $O(n)$. This means this algorithm doesn't offer benefits for problems where we need to read the full output. Its benefits come when we only need a global summary of the output: an inner product, an expectation value, a yes/no answer about the whole.
3. **Condition number.** The $\kappa^2$ factor means HHL is only practical for well-conditioned matrices.
4. **Sparsity.** The $s^2$ factor means the matrix must be sparse.

The input and output loading issue is obvious by simply looking at the figure above. These limitations, but most importantly the QRAM assumption, make HHL and its derivatives a purely theoretical category.

### 2. Amplitude-amplification-based (unstructured problems)

Grover-style amplitude amplification promises a quadratic speedup $O(\sqrt{N})$ of Monte Carlo integration in the following applications:

- Derivative pricing
- Various risk estimation and management solutions

The applications above use the QAE algorithm (a derivative of Grover's).

So far, this appears to be the only algorithm that offers an advantage for financial applications, at least in theory. But what does it actually take? The Goldman Sachs / IBM Quantum collaboration published in *Quantum* [^5] worked through two realistic benchmark cases — autocallable contracts and Target Accrual Redemption Forwards — and produced a resource estimate for QAE in derivative pricing. To price these contracts in roughly a second, you would need roughly 8,000 logical qubits, about 50 million sequential T-gate operations, and a logical clock rate on the order of 10 MHz. Today's hardware offers a handful of logical qubits and, depending on modality, clock rates in the ~100 kHz range (Google Willow). We are orders of magnitude away on every metric.

### 3. Optimization problems

Promised applications:

- Portfolio optimization
- Credit-risk Hamiltonian ground states
- Fraud detection and default prediction
- Generative modelling of returns
- Fill-probability estimation

We often hear that Quantum Computers are particularly good at finding the ground state energy of an Ising Hamiltonian. This assumption would be very convenient for optimization problems, because any QUBO matrix is directly mappable to the Ising model.

But is it true? We know that finding Ising ground states is NP-hard. Can Quantum Computers solve NP-hard problems? The current consensus is that it's highly unlikely:

> Bennett et al. gave oracle evidence that NP $\not\subset$ BQP, and while no one regards such evidence as decisive, today it seems extremely unlikely that quantum computers can solve NP-complete problems in polynomial time. [^6] — Aaronson, S. "BQP and the Polynomial Hierarchy."

Since it's highly unlikely to find the ground state with a provable polynomial runtime and bounded error, all we are left with is heuristics. In the quantum world, there are two types of heuristics: variational (VQE, QAOA) and annealing (most notably used by D-Wave).

### The problem with heuristics

Unlike an algorithm — which comes with a proven guarantee of its performance (correctness, runtime, or success probability, including the bounded-error guarantees of BQP) — a heuristic doesn't have such a guarantee. 

This missing guarantee is *asymptotic*: an algorithm's runtime or error bound is a statement about how performance scales with input size $n$, valid for all sufficiently large $n$. A heuristic offers no such scaling promise — it may work well on instances of size 50 and fail at size 500, and there is no theorem ruling that out. This means we can't extrapolate from small successful runs to a general advantage claim: empirical curves can mimic the stated scaling until the illusion falls apart.

The question, then, is whether it's possible to prove that a particular heuristic solution outperforms a classical one. The best we can do is offer empirical evidence of the advantage in specific instances.

IBM and Pasqal's June 2025 framework paper [^7] proposed to shift from *asymptotic advantage* to *instance-level advantage*: a verifiable claim that on a particular Hamiltonian or combinatorial instance, the quantum approach produced a better score (lower energy estimate, better objective value) than the best known classical competitor, in less time or with fewer resources. The framework introduced two criteria:

1. The output must be rigorously validatable — via fault-tolerant error bars, classical verification of the solution, or score-based comparison in the variational case.
2. There must be a demonstrable separation in efficiency, cost-effectiveness, or accuracy over the best classical method available.

Since then, the framework's gained an active community at [quantum-advantage-tracker.github.io](https://quantum-advantage-tracker.github.io/). Over a dozen institutions — IBM, Algorithmiq, Flatiron Institute, EPFL, the University of Chicago, BlueQubit, Quantinuum, the University of Toronto, and others - are logging quantum and classical results against the shared benchmark. Interestingly, this has created a race between quantum and classical solutions. Every time a quantum result appeared to show a large gap over the best classical method, a better classical method followed soon after.

In December 2025, an IBM Heron R3 chip [solved a 49-qubit peaked circuit in 12 minutes](https://github.com/quantum-advantage-tracker/quantum-advantage-tracker.github.io/issues/93), against a [classical extrapolation of four months](https://github.com/quantum-advantage-tracker/quantum-advantage-tracker.github.io/issues/98). Two months later, [IBM's own team solved the same circuit classically in 17 seconds](https://github.com/quantum-advantage-tracker/quantum-advantage-tracker.github.io/issues/105). A separate December entry on a 56-qubit circuit [ran on Quantinuum H2 in 2 hours](https://github.com/quantum-advantage-tracker/quantum-advantage-tracker.github.io/issues/83), against a [classical extrapolation of millions of years](https://github.com/quantum-advantage-tracker/quantum-advantage-tracker.github.io/issues/84); a follow-up preprint has since shown the same circuit can be simulated classically on a single GPU in about an hour — faster than the quantum hardware itself.[^8]

The framework paper [^7]  stated that the target for the first verified case is the end of 2026. As of the time of this writing (May 2026), no quantum advantage has been identified on any of the problems. Yet, this tracker is probably one of the most elegant solutions for quantum misinformation. The tracker's results are timestamped and visible to everyone, including competing classicists. This converts what used to be a paper-by-paper, years-long catch-up cycle into a continuous public scoreboard where a claim and its refutation sit next to each other on the same page. I believe this is the first place the financial institutions should pay attention to before making strategic decisions.

### So, where is quantum advantage in Finance?

Every category we examined is either gated by hardware that doesn't exist, resource requirements orders of magnitude beyond current devices, or a form of advantage that nobody has actually demonstrated yet.

Ironically, the most promising quantum computing algorithm with the biggest impact on the finance industry is the one that threatens to obliterate it: Shor's algorithm. It's literally the "killer app". Pun intended. No other algorithms in this analysis are close in disruptive impact and theoretical soundness. Diving into this algorithm is out of the scope of this report, so I'll stop here and offer the **second lesson** instead:

*Before believing a quantum-finance claim, ask which of the three categories of quantum solutions it belongs to, and what the known obstacles are for that category. If the claim doesn't address these obstacles, it's likely hand-waving past them. Oh, and don't forget about the tracker!*

## Part 3. The utility of quantum computing in finance

This brings us to the utility of quantum computing in finance. From an economics point of view, utility is not about whether something is "useful" in a technical sense, but about what people are willing to pay for it - the trade-offs they make and the value revealed by their choices.

Under this definition, today's quantum computing offers two distinct sources of value to financial firms, even if today's compute itself produces nothing:

1. A narrative asset. Press releases about quantum pilots, conference keynotes, and co-branded papers with IBM or similar partners move share prices and attract talent. For a publicly traded bank, a one-day bump in market cap from a "world-first quantum trading" headline can exceed the entire multi-year cost of the pilot that generated it (HSBC's stock went up 5% after the quantum bond trading paper). Obviously, this is not sustainable in the long term, as there can be only so many false and misleading headlines before investors become disillusioned.
2. An option on de-risking future technological shifts. Remember Kodak, which failed to invest sufficiently in digital photography? Putting R&D money into a technology like quantum computing has utility today because it protects a company against disruptive technological shifts that could leave it obsolete. However, based on the analysis above, this investment is not paying off any time soon.

Can we expect these findings to be true indefinitely? I don't think so, and that's why I believe the financial investment should go not into *today's* quantum technology, but into talent that can confidently navigate the quantum technology of *tomorrow*.

Quantum computing is a complex field that requires years of rigorous study to gain competence. The most reliable way to build that talent is to work directly with academia. When the first verified instance-level advantage does arrive, the institutions that benefit will be the ones that already have experts who can tell whether it applies to their business and know how to apply it. The surest bet against quantum hype and quantum obsolescence is a quantum-literate employee.


## References

[^1]: Ciceri, A., Cottrell, A., Freeland, J., Frye, D., Hirai, H., Intallura, P., Kang, H., Lee, C.-K., Mitra, A., Ohno, K., Pemmaraju, D., Proissl, M., Quanz, B., Rajan, D., Shimada, N., Yograj, K. "Enhanced fill probability estimates in institutional algorithmic bond trading using statistical learning algorithms with quantum computers." [arXiv:2509.17715 (2025)](https://arxiv.org/abs/2509.17715). 
[^2]: Aaronson, S., Childs, A. M., Farhi, E., Harrow, A. W., & Sanders, B. C. "Future of quantum computing." *Quantum Machine Intelligence* [8, 3 (2026)](https://doi.org/10.1007/s42484-026-00351-2).
[^3]: Aaronson, S., & Ambainis, A. (2014). "The Need for Structure in Quantum Speedups." *Theory of Computing*, [10(6), 133–166](https://theoryofcomputing.org/articles/v010a006/v010a006.pdf). 
[^4]: Aaronson, S. "Read the fine print." *Nature Physics* [11, 291–293 (2015)](https://www.nature.com/articles/nphys3272).
[^5]: Chakrabarti, S., Krishnakumar, R., Mazzola, G., Stamatopoulos, N., Woerner, S., Zeng, W. J. "A Threshold for Quantum Advantage in Derivative Pricing." *Quantum* [5, 463 (2021)](https://quantum-journal.org/papers/q-2021-06-01-463/). 
[^6]: Aaronson, S. "BQP and the Polynomial Hierarchy." [arXiv:0910.4698 (2009)](https://arxiv.org/abs/0910.4698).
[^7]: Lanes, O., Dauphin, A., Peropadre, B., et al. (IBM–Pasqal). "A Framework for Quantum Advantage." [arXiv:2506.20658 (2025)](https://arxiv.org/pdf/2506.20658)
[^8]: Kremer, D., & Dupuis, N. "Efficient Classical Simulation of Heuristic Peaked Quantum Circuits." [arXiv:2604.21908 (2026)](https://arxiv.org/abs/2604.21908).


