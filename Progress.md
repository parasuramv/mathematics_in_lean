# Progress

Book: <https://leanprover-community.github.io/mathematics_in_lean/>. Exercise paths are relative to the repository root. Work in the `my_files/` copy.

Tick a box when the section's exercises are done (or deliberately skipped — say so).

## 1. Introduction

- [ ] 1.1 Getting Started — `my_files/C01_Introduction/S01_Getting_Started.lean`
- [ ] 1.2 Overview — `my_files/C01_Introduction/S02_Overview.lean`

## 2. Basics

- [x] 2.1 Calculating — `my_files/C02_Basics/S01_Calculating.lean`
- [x] 2.2 Proving Identities in Algebraic Structures — `my_files/C02_Basics/S02_Proving_Identities_in_Algebraic_Structures.lean`
- [ ] 2.3 Using Theorems and Lemmas — `my_files/C02_Basics/S03_Using_Theorems_and_Lemmas.lean`
- [ ] 2.4 More examples using apply and rw — `my_files/C02_Basics/S04_More_on_Order_and_Divisibility.lean`
- [ ] 2.5 Proving Facts about Algebraic Structures — `my_files/C02_Basics/S05_Proving_Facts_about_Algebraic_Structures.lean`

## 3. Logic

- [ ] 3.1 Implication and the Universal Quantifier — `my_files/C03_Logic/S01_Implication_and_the_Universal_Quantifier.lean`
- [ ] 3.2 The Existential Quantifier — `my_files/C03_Logic/S02_The_Existential_Quantifier.lean`
- [ ] 3.3 Negation — `my_files/C03_Logic/S03_Negation.lean`
- [ ] 3.4 Conjunction and Iff — `my_files/C03_Logic/S04_Conjunction_and_Iff.lean`
- [ ] 3.5 Disjunction — `my_files/C03_Logic/S05_Disjunction.lean`
- [ ] 3.6 Sequences and Convergence — `my_files/C03_Logic/S06_Sequences_and_Convergence.lean`

## 4. Sets and Functions

- [ ] 4.1 Sets — `my_files/C04_Sets_and_Functions/S01_Sets.lean`
- [ ] 4.2 Functions — `my_files/C04_Sets_and_Functions/S02_Functions.lean`
- [ ] 4.3 The Schröder–Bernstein Theorem — `my_files/C04_Sets_and_Functions/S03_The_Schroeder_Bernstein_Theorem.lean`

## 5. Elementary Number Theory

- [ ] 5.1 Irrational Roots — `my_files/C05_Elementary_Number_Theory/S01_Irrational_Roots.lean`
- [ ] 5.2 Induction and Recursion — `my_files/C05_Elementary_Number_Theory/S02_Induction_and_Recursion.lean`
- [ ] 5.3 Infinitely Many Primes — `my_files/C05_Elementary_Number_Theory/S03_Infinitely_Many_Primes.lean`
- [ ] 5.4 More Induction — `my_files/C05_Elementary_Number_Theory/S04_More_Induction.lean`

## 6. Discrete Mathematics

- [ ] 6.1 Finsets and Fintypes — `my_files/C06_Discrete_Mathematics/S01_Finsets_and_Fintypes.lean`
- [ ] 6.2 Counting Arguments — `my_files/C06_Discrete_Mathematics/S02_Counting_Arguments.lean`
- [ ] 6.3 Inductively Defined Types — `my_files/C06_Discrete_Mathematics/S03_Inductive_Structures.lean`

## 7. Structures

- [ ] 7.1 Defining Structures — `my_files/C07_Structures/S01_Structures.lean`
- [ ] 7.2 Algebraic Structures — `my_files/C07_Structures/S02_Algebraic_Structures.lean`
- [ ] 7.3 Building the Gaussian Integers — `my_files/C07_Structures/S03_Building_the_Gaussian_Integers.lean`

## 8. Hierarchies

- [ ] 8.1 Basics — `my_files/C08_Hierarchies/S01_Basics.lean`
- [ ] 8.2 Morphisms — `my_files/C08_Hierarchies/S02_Morphisms.lean`
- [ ] 8.3 Sub-objects — `my_files/C08_Hierarchies/S03_Subobjects.lean`

## 9. Groups and Rings

- [ ] 9.1 Monoids and Groups — `my_files/C09_Groups_and_Rings/S01_Groups.lean`
- [ ] 9.2 Rings — `my_files/C09_Groups_and_Rings/S02_Rings.lean`

## 10. Linear Algebra

- [ ] 10.1 Vector Spaces and Linear Maps — `my_files/C10_Linear_Algebra/S01_Vector_Spaces.lean`
- [ ] 10.2 Subspaces and Quotients — `my_files/C10_Linear_Algebra/S02_Subspaces.lean`
- [ ] 10.3 Endomorphisms — `my_files/C10_Linear_Algebra/S03_Endomorphisms.lean`
- [ ] 10.4 Matrices, Bases and Dimension — `my_files/C10_Linear_Algebra/S04_Bases.lean`

## 11. Topology

- [ ] 11.1 Filters — `my_files/C11_Topology/S01_Filters.lean`
- [ ] 11.2 Metric Spaces — `my_files/C11_Topology/S02_Metric_Spaces.lean`
- [ ] 11.3 Topological Spaces — `my_files/C11_Topology/S03_Topological_Spaces.lean`

## 12. Differential Calculus

- [ ] 12.1 Elementary Differential Calculus — `my_files/C12_Differential_Calculus/S01_Elementary_Differential_Calculus.lean`
- [ ] 12.2 Differential Calculus in Normed Spaces — `my_files/C12_Differential_Calculus/S02_Differential_Calculus_in_Normed_Spaces.lean`

## 13. Integration and Measure Theory

- [ ] 13.1 Elementary Integration — `my_files/C13_Integration_and_Measure_Theory/S01_Elementary_Integration.lean`
- [ ] 13.2 Measure Theory — `my_files/C13_Integration_and_Measure_Theory/S02_Measure_Theory.lean`
- [ ] 13.3 Integration — `my_files/C13_Integration_and_Measure_Theory/S03_Integration.lean`

## Log

Add a dated line per study session: what was done, what was hard.
- 2026-12-03: Codespace set up on the fork (slim Mathlib fetch). Lean checks `my_files/C02_Basics/S01_Calculating.lean`. No exercises done yet.
- 2026-12-03: Finished 2.1 Calculating (fork commit `d6c48dc`, no `sorry` left). Learned `rw` with explicit arguments, `_` placeholders and `←`, Lean's hidden left-grouping brackets and the order in which `rw` searches, and `calc` chains. Proved $(a+b)^2$ by pushing both sides into right-bracketed form, and $(a+b)(a-b)$ with `sub_add` and `sub_self`. The Infoview stayed blank in the original browser and works in Chrome.
- 2026-12-03: Started 2.2. Proved `add_neg_cancel_right`, `add_left_cancel` and `add_right_cancel`, each in three rewrites: the lemma backwards with explicit arguments, then the hypothesis, then the lemma forwards. Also proved `mul_zero` and `zero_mul` (the user reports these done). Learned what `Type*`, `[Ring R]` and `namespace` do, and why `← add_zero` fails (its pattern is a bare variable). Commit `95af347` contains `zero_mul` (`mul_zero` is a worked example in the book). The next exercise is `neg_eq_of_add_eq_zero`.
- 2026-12-04: Finished 2.2 (fork commits `99d06e6`, `ba9a483`, no `sorry` left). Proved `neg_eq_of_add_eq_zero`, `eq_neg_of_add_eq_zero`, `neg_neg`, `self_sub`, `two_mul`, `mul_inv_cancel` and `mul_one`; Claude wrote `mul_inv_rev` on request. Learned `nth_rw` and explicit arguments to pick one occurrence, why `←` with a bare-variable side (`one_mul`, `add_zero`) over-matches, `apply` versus `exact`, binary `-` versus unary `-` (`sub_eq_add_neg`), and `calc` chains (skeleton with `sorry` first, last right side must equal the goal's). In the group exercises, derived right-sided facts from left-sided axioms without circular use of Mathlib's `mul_one`. Copilot completions are off locally in `.vscode/settings.json` (not committed). Next: 2.3 Using Theorems and Lemmas.
- 2026-12-06: Started 2.3. Proved the first exercise, `a < e` from `a ≤ b < c ≤ d < e`, by chaining `apply lt_of_le_of_lt h₀`, `lt_of_lt_of_le h₁`, `le_trans h₂` and `le_of_lt h₃` (fork commit `9b773e4`). Learned how `apply` with a partly applied lemma leaves the remaining hypothesis as the new goal, that one strict step suffices for `<` so weakening `d < e` with `le_of_lt` (or `h₃.le`) is harmless, Mathlib's conclusion-`of`-hypotheses naming, `exact?`, and typing subscripts and symbols with backslash codes (`\0`, `\le`). Next: line 89, `c + exp (a + d) ≤ c + exp (a + e)`; 5 `sorry`s left.
