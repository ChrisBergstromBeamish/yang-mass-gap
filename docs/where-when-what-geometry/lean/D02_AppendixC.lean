import D01_Chain
import D02_LC2_5_WhatStructured

/-!
# Document 2 · Appendix C · Internal geometry and orthogonal decomposition

Proof IDs use Dnn.LC-c.s. Modules use Dnn_LCc_s_Title and declarations
use the namespace Dnn.LCc_s. The document prefix is part of each ID.

D01.LC-1.5  SW-SURVIVAL     D01.LC1_5.sw_survival
D01.LC-2.3  MODE-ENERGY     D01.LC2_3.mode_energy

D02.LC-2.1  MissingState          D02.LC2_1.local_example
D02.LC-2.2  EventFibres           D02.LC2_2.compact_fibre
D02.LC-2.3  StandingPersistence   D02.LC2_3.sw_survival
D02.LC-2.4  Channels              D02.LC2_4.need_extra_iff
D02.LC-2.5  WHAT-STRUCTURED       D02.LC2_5.what_structured
-/

namespace D02.AppendixC
open D02.LC2_2 D02.LC2_3 D02.LC2_5

/-- A later chain can use the same three modes for both results.
    The frequency-to-energy calibration is needed only for D01.Chain.Result.
    Combining the energies of interacting parts would require a composite law. -/
theorem linked_results (e : Event) (m : Modes) (survive : ∀ i, Persistent (m i))
    {c ℏ : ℝ} (hc : 0 < c) (hh : 0 < ℏ) :
    Structured e m ∧
      ∀ i, D01.Chain.Result (m i).length (m i).wavelength c ℏ (m i).state := by
  refine ⟨what_structured e m survive, ?_⟩
  intro i
  exact D01.Chain.full_chain (m i).length_pos (m i).wavelength_pos hc hh
    (survive i).1 (survive i).2

end D02.AppendixC
