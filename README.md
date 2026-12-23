# A monotone 2-CNF with an exponential lower bound for syntactically multilinear circuits

> **The paper multilinear-circuit-lower-bound.pdf and this README are AI generated. The note context-and-comments.pdf is human-written.**

Mark any vertices and edges of the complete graph on `n` vertices. Accept
if every unmarked edge has both endpoints marked. With vertex bits `x_i`
and edge bits `y_ij`, the Boolean function is

```text
H_n(x,y) = AND over i < j of ((x_i OR y_ij) AND (x_j OR y_ij)).
```

This is the vertex-cover predicate of the incidence graph of the complete
graph. It has `N = n + binom(n,2)` inputs and `n(n−1)` two-literal clauses.
Checking all clauses takes linear time in `N`. The lower bound concerns
the unique multilinear polynomial `P_n` that agrees with `H_n` on the
Boolean cube.

[Paper (PDF)](multilinear-circuit-lower-bound.pdf) · [LaTeX source](multilinear-circuit-lower-bound.tex)

## Main theorem

For every characteristic `χ`, zero or a prime, there is a `δ_χ > 0`
such that, for every field of that characteristic and all sufficiently
large `n`, a syntactically multilinear arithmetic circuit computing `P_n`
requires at least `2^{N^{δ_χ}}` wires. The inputs to every multiplication
must have disjoint variable scopes. Depth and fan-out are unrestricted.

The proof splits on whether the characteristic *admits ports*, a spectral
property defined in [Circuit lower bounds for Hamiltonian cycle and the permanent](https://github.com/openai/math/tree/main/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026)
(the Hamiltonian-cycle paper). Which characteristics have this property
is open. The main theorem applies in either case.

| Hypothesis | Lower bound on the logarithm of the wire count |
| --- | --- |
| `χ` admits ports with Hamiltonian-cycle exponent `ε` | `Ω(N^{ε/2})`, even for unrestricted arithmetic circuits |
| `χ` does not admit ports | `Ω(N^{α/(6+3α)})` for an absolute `α > 0` |
| Characteristic two does not admit ports | `Ω(N^{1/4} / (log N)^{5/4})` |

There is also a `2^{O(√N)}` upper bound in every characteristic. A
deterministic read-once program reads the vertex bits, remembers the
marked set, then checks only the edge bits that must equal one. It has
`O(2^n N)` edges and can be converted into a syntactically multilinear
circuit of the same order, which is `2^{O(√N)}` since `n = Θ(√N)`.

## How the 2-CNF supplies both reductions

**Vandermonde minors.** Fix the set `I` of marked vertices. Every edge
outside `I` must be marked, so the polynomial becomes the product of
those edge variables. Substitute `1/w_ij` for each edge and multiply by
all the weights. Exactly the weights of edges inside `I` survive. With
`w_ij = u_j − u_i` for distinct parameters, their product is the
Vandermonde determinant on the selected vertices.

One auxiliary vertex for each forbidden cardinality selects the middle
layer exactly. Give that vertex weight `−ρ^(−j)` when marked and give
its edges to the original vertices weight `ρ`. Summing over its two
states contributes `1 − ρ^(|I|−j)`. It kills layer `j`. Multiplying
these factors and normalizing on layer `k` gives its indicator.
A common vertex pinned to one implements the unary weights. All
substitutions are scalars in an extension of the circuit field, so the
construction also works over finite base fields.

In characteristic two without ports, an `s`-wire circuit supplies at
most `s+1` balanced cuts of the distinguished bits. Every Vandermonde
table is exactly a sum of one product across each listed cut.
The binary lamp certificate gives each cut a saving in the sum of
squared transport distances. Averaging a bit's transport cost over a
uniform bias makes it quadratic in distance up to an exponentially
small error. One exponential-moment estimate then compares all the cuts
with the exterior lower bound and gives the stated exponent.

In arbitrary characteristic, grouping several bits at each site shares
the cost of the exterior signs. Fix a scope threshold `t` and follow the
larger child at each product. A path prefix that has set aside fewer
than `t` variables is already a small factor. Every expansion with one
large child sets aside at least `t` variables. An expansion with two
large children splits into disjoint scopes. These two observations bound
the total number of expansions by twice the number of bits divided by
`t` and give one list of small factors for all minor tables.

Each factor supplies its list of sites as a report to the Hamiltonian-cycle
paper’s lamp placement lemma. A lamp holds a word of digits. To update a
digit by a site in the current list, one records the digit address and
the site’s index in the list. The short description yields the placement
used to assign each factor a supplier closer to every site it touches.
The transport saving pays for both the exterior signs and the sum of
products.

**Hamiltonian cycles.** On a bounded-degree directed graph, the same
selector enforces the integer equations for a cycle cover. Color each
cycle red or blue, requiring the cycle through vertex 1 to be red.
Put a factor of `−1` on each blue arc and on each inversion of two
blue arcs. The resulting sign is `(−1)^(number of blue cycles)`.
If the cover has another cycle, its two color choices cancel. A
Hamiltonian cycle contributes its arc monomial once, in every
characteristic.

A graph on `h` vertices uses `O(h)` vertices of the incidence predicate
and each arc variable appears on one edge input. This transfers the
Hamiltonian-cycle paper’s sparse-graph lower bounds to unrestricted
arithmetic circuits for `P_n`. Over every field they give
`log s = Ω((log N)² / (log log N)²)`. In a characteristic with ports,
order `h = Θ(√N)` gives the stronger exponent in the table.

## Consequences

| Model or predicate | Consequence |
| --- | --- |
| Deterministic decomposable circuits for `H_n` | `2^{N^{Ω(1)}}` wires, allowing internal negations and arbitrary fan-out |
| Syntactic read-once parity branching programs for `H_n` | `2^{N^{Ω(1)}}` edges, allowing path-dependent query order |
| Syntactic read-once algebraic branching programs over any field of characteristic `χ` | At least `2^{N^δ}` edges for each fixed `0 < δ < δ_χ` when the output equals `H_n` on the cube |
| Decomposable probabilistic circuits over the reals | The same form of edge bound for any nonzero multiple of `H_n`, including the uniform distribution on satisfying assignments, with weights of either sign |
| Predicate that an `m × m` Boolean matrix represents one cycle | At least `2^{(m²)^γ}` wires in syntactically multilinear circuits for every fixed `0 < γ < δ_χ/2` |

Over `F_2`, decomposable circuits and read-once parity programs convert
to syntactically multilinear circuits with linear overhead, so the first
two rows also inherit the sharper characteristic-two estimate. The single-cycle corollary
uses a reduction in the reverse direction from the cycle-cover construction.
A Boolean verifier of size `O(N)` expresses `P_n` as a projection of a
Hamiltonian-cycle polynomial in which each surviving input labels just
one arc. This preserves syntactic multilinearity.

## Background and sources

The proof uses the November 24, 2026 edition of the Hamiltonian-cycle
paper for the tensor price rules, the exterior estimates, the
lamp placement lemma, and the circuit lower bounds on sparse directed graphs. The paper
proves its factor decomposition directly. Related depth reductions are
due to Kumar, Oliveira and Saptharishi. [Hamiltonian-cycle paper](https://github.com/openai/math/tree/main/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026) · [Depth reduction (ICALP 2019)](https://doi.org/10.4230/LIPIcs.ICALP.2019.78)

Earlier work gives an almost quadratic lower bound for syntactically
multilinear arithmetic circuits and for read-once parity branching
programs. Exponential knowledge-compilation bounds were known for
deterministic decomposable circuits in negation normal form. The paper
reviews these results and the role of internal negations. [Alon, Kumar and Volk](https://arxiv.org/abs/1708.02037) · [Volk](https://arxiv.org/abs/2607.05944) · [Bova, Capelli, Mengel and Slivovsky](https://ijcai.org/proceedings/2016/147)

## Lean formalization

The main theorem is formalized in Lean 4. The [`lean/`](lean) folder is a
small Lake project that pins the proof to one commit of a fork of
[cslib-frontier](https://github.com/cslib-community/cslib-frontier):
[`dysfunctor/complexitylib@a910bc3`](https://github.com/dysfunctor/complexitylib/tree/multilinear-lb-2026-12-22),
tagged `multilinear-lb-2026-12-22`. The proof is being upstreamed into
cslib-frontier piece by piece.

[`lean/MultilinearLowerBound.lean`](lean/MultilinearLowerBound.lean) restates
the theorem in full, without the library's abbreviations for the bound:

| Lean name | Statement |
| --- | --- |
| `MultilinearLowerBound.main` | Over every field, some `δ > 0` gives at least `2^{N^δ}` gates for all large `n` |
| `MultilinearLowerBound.main_uniform` | For each characteristic, zero or a prime, one `δ` and one threshold work for all fields of that characteristic |

Both depend only on the standard axioms `propext`, `Classical.choice` and
`Quot.sound`, as the file's `#print axioms` lines report. The proof has
no `sorry` and no `native_decide`. Circuit size counts gates, and the
inputs are the `N = n + binom(n,2)` bits of `H_n` in a fixed numbering.

## Building

```bash
tectonic multilinear-circuit-lower-bound.tex
```

This writes the compiled PDF next to the LaTeX source.

To check the Lean proof, install [elan](https://github.com/leanprover/elan)
and run:

```bash
cd lean && lake exe cache get && lake build
```

`lake exe cache get` downloads prebuilt Mathlib. The proof's own modules
(about 2,500 of them, plus the parts of cslib they use) are compiled from
source, which takes hours on a laptop.
