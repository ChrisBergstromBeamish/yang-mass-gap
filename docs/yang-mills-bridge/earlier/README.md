# Section 7 · The Yang–Mills mass gap

Open [index.html](index.html) after extracting the archive. The pages are standalone HTML with no external fonts, scripts or network dependencies. The references to other publications require a connection. The downloaded edition of Dark Matter uses 4.5a for the restoring-force companion. The website outline places Dark Matter in Section 6 and this work in Section 7.

**Research status.** This work presents proofs for explicit geometric models, a finite Wilson formulation and regulated gap bounds. It does not solve the original continuum Yang–Mills existence and mass gap problem. The open implications are recorded in [NEXT-PROOFS.md](NEXT-PROOFS.md).

## Reading paths

| Chapter | Main question |
|---|---|
| [7.0](index.html) | What is a gap, and why can a faint signal matter? |
| [7.1](07-1-states.html) | Which states belong to the physical theory? |
| [7.2](07-2-fluctuations.html) | When does a fast background supply a positive frequency across all wavelengths? |
| [7.3](07-3-binding.html) | Can mixing and attraction remove a lower bound? |
| [7.4](07-4-overlap.html) | How can wave overlaps reproduce the Wilson link law? |
| [7.5](07-5-uniform.html) | What can quantum fluctuations prove for a homogeneous non-Abelian field? |
| [7.6](07-6-wilson.html) | When is the lattice bound independent of spatial volume? |
| [7.7](07-7-continuum.html) | Why does the microscopic argument fail as the coupling changes, and what could replace it? |

[Restoring-Force.html](Restoring-Force.html) is the prior article, included for context. It contains a separate archive for the earlier NumPy simulations. Its figures can be read without running code. Its labels and original checks are retained.

## Reproduce the current checks

Use Python 3.10 or later. In the extracted directory, run

~~~sh
python checks/verify.py --python-only
~~~

The seven new Python scripts use only the standard library. For all checks use an existing elan installation with the pinned toolchain leanprover/lean4:v4.37.0-rc1 and run

~~~sh
python checks/verify.py
~~~

The new Lean files use Std. The recorded results are in [Verification.txt](Verification.txt). See [Lean-scope.md](checks/Lean-scope.md) and [Lean-addendum.md](checks/Lean-addendum.md). A successful run checks specific implications and sample arithmetic. It does not formally certify the continuum analysis.

The two SHA-256 lists serve different purposes. MANIFEST.sha256 checks the files in this archive. [Source-map.csv](Source-map.csv) identifies prior work used in the review, with paths relative to the source workspace. The referenced historical research tree is not necessary for the calculations in this package. [RESEARCH-MAP.md](RESEARCH-MAP.md) distinguishes earlier assumptions, later refinements and the scope of the survey.

## Website integration

Copy the extracted directory as a self-contained folder and link to its index. Keep the relative paths and the checks subfolder together. This package does not replace any published file or renumber the earlier drafts.

