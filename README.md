# Area p-Center Problem: Exact Global Optimality for p = 11

## Obtaining the repository

Clone the repository using Git, then follow the
independent verification instructions below.

```bash
git clone https://github.com/csuf-dr-k/area-p-center-p11.git
cd area-p-center-p11
```

Git, Elan and internet access for obtaining the pinned
Lean and Mathlib dependencies are required. The clone
downloads about 0.4 GB and takes about 3.4 GB on disk.

## Mathematical Results

### Exact Global Optimality

The minimum radius required to cover the closed unit square
with eleven congruent closed disks is exactly

$$
R_{11}=\sqrt{t^*}\approx 0.21251601649318384587,
$$

where the algebraic number $t^*$ is characterized by the
unique solution of a polynomial system within a certified
rational box.

The system has six equations in six unknowns.
It describes a layout with two axes of symmetry and rows
of four, three and four disks.
The certified bracket is

$$
0.21251601649318384587<R_{11}<0.21251601649318384588.
$$

The proof establishes a constructive upper bound and a
global lower bound, with disk centers unrestricted in
the Euclidean plane.

The layout and its radius agree with the covering found
numerically by Melissen and Schuur (1996), who conjectured
that it is optimal.

### Finite Non-Attainment

For every finite subset $V$ of the closed unit square $Q$,

$$
\rho(11,V)<\rho(11,Q)=R_{11}.
$$

Consequently, no finite demand set contained in the unit
square attains the continuous 11-center optimal radius.

Uniqueness of the optimal layout is not claimed.

## Formal Verification

The principal Lean theorems are:

| Theorem | Mathematical result |
|---|---|
| `P11.p11_claims` | All results above except the bracket, in one statement |
| `P11.p11_main` | Exact global optimality, finite non-attainment and the far-field statement |
| `P11.lowerBound` | Global lower bound |
| `P11.U` | Constructive upper bound |
| `P11.C0` | Existence and uniqueness of the algebraic root |
| `P11.R11_bracket` | Numerical bracket of the optimal radius |
| `P11.N1` | Strict improvement for finite demand sets |

Verification status:

- All 2,038 Lean library modules: PASS
- Strict verification of principal theorems: PASS
- Axiom audits: PASS
- Unauthorized axioms: None
- Independent researcher review: Pending

The principal theorems depend only on the standard axioms
`propext`, `Classical.choice`, and `Quot.sound`.

## Proof Methodology

The proof combines analytical geometry, certified
algebraic root isolation, an exact stress identity,
near-field analysis, and a kernel-checked far-field
branch-and-bound certificate. Configurations that come close
to the optimal radius are excluded by relaxation certificates
based on moving witness points.

The computational certificate includes:

- 2,112 frontier regions
- 157,743 relaxation certificates
- 2,038 Lean library modules
- 2.93 GB of Lean source

The certificate generators are untrusted. Certificate
validity is established by proved-sound Lean checkers
and verified by the Lean kernel.

## Repository Structure

| Path | Description |
|---|---|
| `Research/ExactOptimalityP11/cert/P11Cert/` | Complete formally verified certificate library |
| `Research/ExactOptimalityP11/cert/P11Cert/Final.lean` | Principal mathematical theorems |
| `Research/ExactOptimalityP11/cert/P11Cert/Base.lean` | Definitions, supporting proofs and certificate checkers |
| `proof/REPORT.md` | Detailed mathematical and verification report |
| `proof/ROADMAP.md` | Development notes |
| `verification/` | Statements, axiom audits, logs and manifests of the dated proof milestones |
| `RESULTS.md` | Chronology of the proof milestones |
| `verify.sh`, `scripts/` | Complete automated check |
| `SHA256SUMS` | SHA-256 source integrity manifest |

## Reproducibility

- Lean: v4.37.0-rc1
- Mathlib: v4.37.0-rc1
- Mathlib commit: `31ce06eaadf4a200c0e1407c5f10953cf606b8f8`

After installing Lean through Elan, the intended
verification commands are:

    lake exe cache get
    lake build P11Cert.Final

Building `P11Cert.Final` verifies the principal exact global
optimality and finite non-attainment theorems, not just
the supporting localization certificates.

The script `verify.sh` runs the same build together with the
source integrity check, a comparison of the dependencies with
`lake-manifest.json`, and the axiom audit. It also needs
Python 3 (standard library only):

    bash verify.sh

The complete certificate library is computationally
expensive to build. The original build took about 656 hours
summed over all modules, wrote 17 GB of build products and
needed up to 67 GiB of memory for a single module.

A plain `lake build` starts many modules at once and can
exhaust memory. The original build ran
`lake build P11Cert.<module>:olean` with one module per job,
and 8 to 30 jobs in parallel inside fixed memory limits.

The researcher confirmed the replicability of this proof on
December 31, 2026; see [PROVENANCE.md](PROVENANCE.md). The
programs that generated the certificates are not included and
are not required for Lean kernel verification.


### Independent theorem and axiom inspection

After building `P11Cert.Final`, the principal theorems
can be inspected directly by importing that module.

The commands use a temporary Lean file and leave the
original verified source unchanged.

```bash
(
    set -e
    AUDIT=$(mktemp --suffix=.lean AuditXXXXXX)
    trap 'rm -f "$AUDIT"' EXIT
    printf 'import P11Cert.Final\n' > "$AUDIT"

    cat >> "$AUDIT" <<'LEAN'

#check P11.p11_claims
#check P11.p11_main

#print axioms P11.p11_claims
#print axioms P11.p11_main
#print axioms P11.lowerBound
LEAN

    lake env lean "$AUDIT"
)
```

The expected axiom dependencies for the principal theorems are:

```text
[propext, Classical.choice, Quot.sound]
```

No additional axioms or admitted proof obligations are expected.
In particular, an occurrence of `sorryAx` in the principal theorem
dependencies must not be accepted as a successful verification.

The `#check` commands display the formal mathematical statements.
The `#print axioms` commands report their transitive axiom
dependencies.

An ordinary compilation may produce no output when successful.
Check the process exit status and review any errors or warnings.
The axiom audit provides an additional independent check of the
assumptions underlying the stated results.


### Source Integrity

From the repository root, execute:

    sha256sum --strict --quiet -c SHA256SUMS

The manifest covers the Lean sources, the build configuration,
the verification scripts, the research report and the
publication documents.

Verified SHA-256 of `P11Cert/Final.lean`:

    1043aea07ffdb59776a3f28dd1e5e77fec8d681a6201c23650a79cba82d9d03f

## Research Provenance

- Researcher: Pawel Kalczynski
- Institution: California State University, Fullerton
- Original repository: MathResearch
- Original project: Research/ExactOptimalityP11
- Final verified step: S0013
- First complete verification: December 16, 2026, 19:58:34 UTC
- Original research report: December 16, 2026

The proof was archived in this repository as two dated
milestones, tagged

- `proof/optimality/20261216T200011Z-v1`
- `proof/nonattainment/20261216T195834Z-v1`

The verified proof sources were preserved without modification.

The original research report is retained as a historical
record. Its remarks on archive status and pending steps
describe the situation when it was written.

## Publication scope and independent reproducibility

This repository is an academic reproducibility supplement,
not a complete chronological archive of the research process.

The authoritative mathematical sources and their required Lean
certificate modules have been preserved without modification.

The original research repositories and their historical Git
commits are maintained separately and privately.

Independent formal verification requires only Lean, Mathlib,
Lake, and the supplied Lean source files. Python, commercial
optimization solvers, AI systems, and custom verification
scripts are not required.

The research report and comments in the Lean sources may
refer to generators, intermediate files or original execution
logs that are not included. Such references do not imply
additional requirements for formal verification.

The original successful compilation and axiom-audit records
are supplied under the verification directories.

The researcher confirmed the replicability of this proof on December 31, 2026. Independent human mathematical review remains separate.

## Literature

See [REFERENCES.md](REFERENCES.md) for DOI links and
institutional publication records.

## Publication source integrity

The Lean sources are byte-for-byte those of the proof
milestones. To check them against the manifest that was
frozen with the optimality milestone, execute from the
repository root:

```bash
grep 'cert/P11Cert/' verification/milestones/optimality/20261216T200011Z-v1/source.sha256 | sha256sum --strict --quiet -c -
```

To obtain the complete state of a milestone, check out its tag.

## Publication authors, citation and licensing

Pawel Kalczynski and Zvi Drezner — College of Business and Economics,
California State University-Fullerton, Fullerton, CA 92834, USA;
Jack Brimberg — Dept. of Mathematics & Computer Science,
Royal Military College of Canada, Kingston, ON, Canada.

Please cite the archived proof when using these results:

- **Proof archive:** Version 1.0.0, [DOI: 10.5281/zenodo.25836223](https://doi.org/10.5281/zenodo.25836223),
  corresponding to Git commit `0bb01b310649c34de0a53fb49dd2eebc106fe2c2` and tag `v1.0.0`.
- **Related research note for p &le; 10:** Kalczynski, P., Drezner, Z., and Brimberg, J. (2026).
  *Exact Optimality and Finite Attainment of the Planar p-Center Problem in the Unit Square for p &le; 10*.
  arXiv:2612.20036v1. [DOI: 10.48550/arXiv.2612.20036](https://doi.org/10.48550/arXiv.2612.20036).

[CITATION.cff](CITATION.cff) supplies citation metadata for the archived software.
The current branch contains post-release citation documentation; the original
release and its archived proof files remain unchanged.
Original software and formal proof sources are licensed under
[Apache-2.0](LICENSE); original mathematical documentation under
[CC BY 4.0](LICENSE-DOCS), subject to the scope and third-party exclusions
in [NOTICE](NOTICE).

The replication of the proof is recorded in [PROVENANCE.md](PROVENANCE.md). This is proof reverification, not a claim of complete historical certificate regeneration or independent referee review.
