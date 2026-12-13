# Calculations for Dark Matter

Python 3.12 with the standard library and Lean 4.37.0-rc1 with Std were used. Run from the checks folder with assertions enabled. No network or datasets are needed for the calculations.

    python -X utf8 definition.py
    python -X utf8 spectra.py
    python -X utf8 photon.py
    python -X utf8 inertia.py
    python -X utf8 source.py
    python -X utf8 clumping.py
    python -X utf8 bullet.py
    python -X utf8 abundance.py
    python -X utf8 thresholds.py

    lean +leanprover/lean4:v4.37.0-rc1 -j1 Definition.lean
    lean +leanprover/lean4:v4.37.0-rc1 -j1 Binding.lean
    lean +leanprover/lean4:v4.37.0-rc1 -j1 Sectors.lean

The formal checks separate the silent subspace and its assumptions, the mass retention inequality and the finite spectral examples. They do not construct a continuum Yang–Mills theory or certify cosmological existence. The two spectral and ring articles share spectra.py. The script bullet.py checks the arithmetic using published table values and the separate illustrative profile. It does not reconstruct a mass map from raw telescope images. The test in abundance.py integrates the radiation-era equation and uses synthetic thresholds. It does not refit the Planck likelihood or Lyman-alpha spectra.

The article numbers vary by catalogue. Each filename below the checks heading of an article gives the corresponding standalone source. Numerical and formal logs are plain UTF-8 text. The root SHA256SUMS covers the entire distribution except itself.
