# A monotone 2-CNF with an exponential lower bound for syntactically multilinear circuits

> **All contents of this repository are AI generated.** The writeup and
> its proofs have not been peer reviewed.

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
| `χ` does not admit ports | `Ω(N^{α/(6+3α)})` for an absolute `α > 0` |
| Characteristic two does not admit ports | `Ω(N^{1/4} / (log N)^{5/4})` |

There is also a `2^{O(√N)}` upper bound in every characteristic. A
deterministic read-once program reads the vertex bits, remembers the
marked set, then checks only the edge bits that must equal one. It has
`O(2^n N)` edges and can be converted into a syntactically multilinear
circuit of the same order, which is `2^{O(√N)}` since `n = Θ(√N)`.

## How the 2-CNF supplies both reductions

**Vandermonde minors.** Fix the set `I` of marked vertices. Every edge
not inside `I` must be marked, while edges inside `I` are free, so `P_n`
becomes the product of the variables of the edges not inside `I`. Its
edge degree is `binom(n,2) − binom(|I|,2)`. For even `n ≥ 4`, the
component of edge degree `binom(n,2) − binom(n/2,2)` therefore selects
precisely the assignments with `|I| = n/2`.

Take distinct parameters `u_i`. Substitute `1/(u_j − u_i)` for each edge
variable and multiply by the product of all the differences. The factors
outside `I` cancel, leaving the Vandermonde determinant on the selected
columns. Interpolating the degree component costs a polynomial factor in
circuit size. One circuit thus supplies every required Vandermonde minor
table, with its variable scopes fixed before the parameters are chosen.
The proof uses an extension field so that this works for finite base
fields as well.

In characteristic two without ports, balanced cuts of the vertex bits
express each table as a sum of products. If the circuit is small, a
common placement of the bits makes every one of those products cheaper
than some Vandermonde table, measured by the tensor price of the
Hamiltonian-cycle paper, which is a contradiction.
Appendix A gives the sharper estimate in the table above. In general
characteristic, reordering exterior factors introduces signs. The proof
groups several bits at each site to share the cost of correcting signs.
A depth reduction supplies a fixed collection of small factors, and a
geometric placement saves transport cost at every site a factor uses.

**Hamiltonian cycles.** Index the vertices of a smaller complete graph
by `(position, city)` and take a weighted sum of satisfying assignments.
The weights vanish on any marked set that repeats a city or a position,
and give consecutive positions their directed arc weights. The terms
with exactly one marked city per position form the Hamiltonian-cycle
polynomial. Fixing city 1 in
the first position counts each cycle once in every characteristic.
Boolean interpolation computes this weighted sum from any arithmetic
circuit for `P_n` with polynomial overhead. Consequently the
unrestricted circuit bounds of the Hamiltonian-cycle paper give a quasi-polynomial lower bound for `P_n`
over every field and an exponential bound in characteristics
with ports.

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
uses a reduction in the reverse direction from the tour construction.
A Boolean verifier of size `O(N)` expresses `P_n` as a projection of a
Hamiltonian-cycle polynomial in which each surviving input labels just
one arc. This preserves syntactic multilinearity.

## Background and sources

The proof uses the November 24, 2026 edition of the Hamiltonian-cycle
paper for the tensor price rules, the exterior estimates, and the
unrestricted circuit lower bounds. It uses the depth reduction of Kumar,
Oliveira and Saptharishi for the factor decomposition. [Hamiltonian-cycle paper](https://github.com/openai/math/tree/main/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026) · [Depth reduction (ICALP 2019)](https://doi.org/10.4230/LIPIcs.ICALP.2019.78)

Earlier work gives an almost quadratic lower bound for syntactically
multilinear arithmetic circuits and for read-once parity branching
programs. Exponential knowledge-compilation bounds were known for
deterministic decomposable circuits in negation normal form. The paper
reviews these results and the role of internal negations. [Alon, Kumar and Volk](https://arxiv.org/abs/1708.02037) · [Volk](https://arxiv.org/abs/2607.05944) · [Bova, Capelli, Mengel and Slivovsky](https://ijcai.org/proceedings/2016/147)

## Building

```bash
tectonic multilinear-circuit-lower-bound.tex
```

This writes the compiled PDF next to the LaTeX source.
