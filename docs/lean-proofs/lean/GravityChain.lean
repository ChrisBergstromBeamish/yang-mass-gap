import Mathlib
import D06_LC1_1_OverlapScaling
import D06_LC1_2_OverlapSameOnBothSides
import D06_LC2_3_FarOffset
import D06_LC3_1_ZeroAtSharedCentre

/-!
# Gravity from the overlap in M3,1

The overlap of two particles' wave functions in M3,1 gives gravity: an inverse square far apart, well defined at
r = 0 (his words, msg_2253 and msg_2142; the three steps, his yes of msg_2306). `Level2.gravityFromTheOverlap` is
the main statement. The modules imported above prove the four statements of mathematics it needs.
The premises are three (his yes, msg_2292): 1. the Geometry; 2. a particle takes all possible paths; 3. the
Collapse picks by the wave squared times the physical volume. Written by Claude, 21 December 2026.
-/

open MeasureTheory Filter Topology

universe u

noncomputable section

namespace GravityChain

namespace Level1

section

variable {Thing : Type u}

/-- **Target 1. The overlap.** Whatever is the overlap of two waves has what the inverse square takes, and has what
a shared centre takes. This is the only target that is about the overlap.

Rests on: nothing on this level; level 2 fills the blanks. -/
def OverlapTarget (IsOverlap HasWhatInverseSquareTakes HasWhatSharedCentreTakes : Thing → Prop) : Prop :=
  ∀ x, IsOverlap x → HasWhatInverseSquareTakes x ∧ HasWhatSharedCentreTakes x

/-- **Target 2. ___ is what causes the inverse square.** Whatever has what the inverse square takes gives the
inverse square far apart.

Rests on: nothing on this level; level 2 fills the blanks. -/
def InverseSquareTarget (HasWhatInverseSquareTakes InverseSquareFarApart : Thing → Prop) : Prop :=
  ∀ x, HasWhatInverseSquareTakes x → InverseSquareFarApart x

/-- **Target 3. ___ is what makes it zero at a shared centre.** Whatever has what a shared centre takes gives no
offset there.

Rests on: nothing on this level; level 2 fills the blanks. -/
def SharedCentreTarget (HasWhatSharedCentreTakes ZeroAtASharedCentre : Thing → Prop) : Prop :=
  ∀ x, HasWhatSharedCentreTakes x → ZeroAtASharedCentre x

/-- **The join.** The overlap gives the inverse square far apart, and it is well defined at r = 0.

Rests on: the three targets, by logic alone. -/
theorem gravity
    (IsOverlap InverseSquareFarApart ZeroAtASharedCentre HasWhatInverseSquareTakes HasWhatSharedCentreTakes : Thing → Prop)
    (target1 : OverlapTarget IsOverlap HasWhatInverseSquareTakes HasWhatSharedCentreTakes)
    (target2 : InverseSquareTarget HasWhatInverseSquareTakes InverseSquareFarApart)
    (target3 : SharedCentreTarget HasWhatSharedCentreTakes ZeroAtASharedCentre) :
    ∀ x, IsOverlap x → InverseSquareFarApart x ∧ ZeroAtASharedCentre x :=
  fun x h => ⟨target2 x (target1 x h).1, target3 x (target1 x h).2⟩

end

end Level1

namespace Level2

/-- **Definition 1. The overlap in M3,1.** C = ∫ p₁ p₂ dV at the time `τ`: at every place the product of the two
chances, added up over the volume `μ`.

Rests on: the definition he pasted in msg_2288 and his own line under it ("the overlap of the wave functions in
m3,1"); premise 1 (the places, their volume, the time) and premise 2 (each wave is there at every time and place). -/
def overlap {E : Type} [MeasurableSpace E] (μ : Measure E) (p₁ p₂ : ℝ → E → ℝ) (τ : ℝ) : ℝ :=
  ∫ x, p₁ τ x * p₂ τ x ∂μ

/-- The overlap when the second wave's centre sits at the displacement `R` from the first wave's centre.

Rests on: `overlap`, and mathematics only. -/
def overlapAt {E : Type} [MeasurableSpace E] [AddGroup E] (μ : Measure E) (p₁ p₂ : ℝ → E → ℝ) (τ : ℝ)
    (R : E) : ℝ :=
  overlap μ p₁ (fun s x => p₂ s (x - R)) τ

/-- **How the Collapse picks.** The chance of outcome `i` is the wave's share `q i` times the volume factor `w i`,
over the total of those products, for any finite number of outcomes.

Rests on: premise 3 (his yes, msg_2292). -/
def collapseOdds {ι : Type} [Fintype ι] (q w : ι → ℝ) (i : ι) : ℝ :=
  q i * w i / ∑ j, q j * w j

/-- **More space, more chance.** Of two outcomes that each have a share of the wave, the one with the larger volume
factor has the larger chance for its share.

Rests on: `collapseOdds` (premise 3), and mathematics. -/
theorem largerVolumeLargerChance {ι : Type} [Fintype ι] (q w : ι → ℝ) (i j : ι)
    (hi : 0 < q i) (hj : 0 < q j) (hZ : 0 < ∑ k, q k * w k) (h : w i < w j) :
    collapseOdds q w i * q j < collapseOdds q w j * q i :=
  by rw [collapseOdds, collapseOdds, div_mul_eq_mul_div, div_mul_eq_mul_div]
     exact div_lt_div_of_pos_right (by nlinarith [mul_lt_mul_of_pos_left h (mul_pos hi hj)]) hZ

/-- **The volume factor of an outcome.** A function `f` of its whole overlap with all the other waves, added up
everywhere, with the wave's centre at that outcome: `C k` is the overlap with the other `k`, and `y k` is the
displacement of the other `k` from the outcome.

Rests on: his words that every pair overlaps (msg_2253) and that the extra volume is "just the curvature" (msg_2296);
that it reads the whole overlap this way is step 3 of the calculation he pasted (msg_2294). -/
def volumeFactor {E κ : Type} [Fintype κ] (f : ℝ → ℝ) (C : κ → E → ℝ) (y : κ → E) : ℝ :=
  f (∑ k, C k (y k))

section

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **What the inverse square takes.** A quantity over displacements that falls as one over the separation, along
every direction.

Rests on: mathematics only. -/
def FallsAsOneOverR (C : E → ℝ) : Prop :=
  ∀ (u : E) (t : ℝ), 0 < t → C (t • u) = t⁻¹ * C u

/-- **What a shared centre takes.** A quantity over displacements that is the same for opposite displacements.

Rests on: mathematics only. -/
def SameOnBothSides (C : E → ℝ) : Prop :=
  ∀ R : E, C (-R) = C R

/-- The centre of a wave: its places, each taken with its share of the wave.

Rests on: mathematics only (a mean). -/
def waveCentre {ι : Type} [Fintype ι] (q : ι → ℝ) (x : ι → E) : E :=
  (∑ i, q i)⁻¹ • ∑ i, q i • x i

/-- **Definition 2. The offset falls as the inverse square.** The offset is the centre of the Collapse's chances
minus the centre of the wave; as all the others move away together (the other `k` at `r • u k`), r² times the offset
has a limit. The limit is minus the slope `f₁` of `f` at 0, times the mean over the wave of the change `D k i` of
the overlaps along the outcome's place times that place from the wave's centre; it is zero when the slope is, or
when the overlaps change the same way for every outcome.

Rests on: `collapseOdds`, `volumeFactor`, what a force is in his words (msg_925), and mathematics; "far apart" as
the one number `r` is the writer's. -/
def OffsetFallsAsTheInverseSquare {κ : Type} [Fintype κ] (C : κ → E → ℝ) : Prop :=
  ∀ (f : ℝ → ℝ) (f₁ : ℝ) (u : κ → E) (ι : Type) [Fintype ι] (q : ι → ℝ) (x : ι → E) (D : κ → ι → ℝ),
    HasStrictDerivAt f f₁ 0 → f 0 = 1 →
    (∀ k i, HasLineDerivAt ℝ (C k) (D k i) (u k) (x i)) → ∑ i, q i ≠ 0 →
    Tendsto
      (fun r : ℝ => r ^ 2 •
        (∑ i, collapseOdds q (fun j => volumeFactor f C (fun k => r • u k - x j)) i • x i - waveCentre q x))
      atTop
      (𝓝 (-f₁ • ∑ i, ((∑ j, q j)⁻¹ * q i * ∑ k, D k i) • (x i - waveCentre q x)))

/-- **Definition 3. Zero at a shared centre.** All the others sit at the shared centre, and places are measured from
it. For every finite wave that is the same in opposite directions about that centre, the offset is zero.

Rests on: `collapseOdds`, `volumeFactor`, his words ("well defined at r=0", msg_2142; "ours is 0 at r=0", msg_2182),
and mathematics. -/
def ZeroAtASharedCentre {κ : Type} [Fintype κ] (C : κ → E → ℝ) : Prop :=
  ∀ (f : ℝ → ℝ) (ι : Type) [Fintype ι] (q : ι → ℝ) (x : ι → E) (σ : Equiv.Perm ι),
    (∀ i, x (σ i) = -x i) → (∀ i, q (σ i) = q i) →
    ∑ i, collapseOdds q (fun j => volumeFactor f C (fun _ => -(x j))) i • x i - waveCentre q x = 0

/-- **Which waves the claim is about.** `C` is the overlap of two waves whose size falls as one over the distance
from their own centres, at every distance, and is the same in opposite directions; the chance is the square of the
size. The volume scales as the cube, with no extra part, and is the same on opposite sides.

Rests on: `overlapAt`; the two waves k/r of step 1 and the uncurved volume of step 4 in the calculation he pasted
(msg_2294); p = |ψ|² in the definition he pasted (msg_2288); premise 1 (three distance coordinates). -/
def IsOverlap [MeasurableSpace E] [BorelSpace E] (C : E → ℝ) : Prop :=
  ∃ (μ : Measure E) (ψ₁ ψ₂ : ℝ → E → ℂ) (τ : ℝ),
    (∀ t : ℝ, 0 < t → Measure.map (fun x : E => t • x) μ = ENNReal.ofReal ((t ^ 3)⁻¹) • μ) ∧
    Measure.map (fun x : E => -x) μ = μ ∧
    (∀ (t : ℝ) (x : E), 0 < t → ‖ψ₁ τ (t • x)‖ = t⁻¹ * ‖ψ₁ τ x‖) ∧
    (∀ (t : ℝ) (x : E), 0 < t → ‖ψ₂ τ (t • x)‖ = t⁻¹ * ‖ψ₂ τ x‖) ∧
    (∀ x : E, ‖ψ₁ τ (-x)‖ = ‖ψ₁ τ x‖) ∧ (∀ x : E, ‖ψ₂ τ (-x)‖ = ‖ψ₂ τ x‖) ∧
    C = overlapAt μ (fun s x => ‖ψ₁ s x‖ ^ 2) (fun s x => ‖ψ₂ s x‖ ^ 2) τ

end

/-- **Overlap scaling.** Two chances that each fall as one over the square, in a volume that scales as the cube, give
an overlap that falls as one over the separation. Rests on: mathematics only (a change of variable). -/
def OverlapScaling : Prop :=
  ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] [BorelSpace E]
    (μ : Measure E) (p₁ p₂ : ℝ → E → ℝ) (τ : ℝ),
    (∀ t : ℝ, 0 < t → Measure.map (fun x : E => t • x) μ = ENNReal.ofReal ((t ^ 3)⁻¹) • μ) →
    (∀ (t : ℝ) (x : E), 0 < t → p₁ τ (t • x) = (t ^ 2)⁻¹ * p₁ τ x) →
    (∀ (t : ℝ) (x : E), 0 < t → p₂ τ (t • x) = (t ^ 2)⁻¹ * p₂ τ x) →
    FallsAsOneOverR (overlapAt μ p₁ p₂ τ)

/-- **The overlap is the same on both sides.** Two chances that are each the same in opposite directions, in a volume
that is too, give an overlap that is too. Rests on: mathematics only (a change of variable). -/
def OverlapSameOnBothSides : Prop :=
  ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] [BorelSpace E]
    (μ : Measure E) (p₁ p₂ : ℝ → E → ℝ) (τ : ℝ),
    Measure.map (fun x : E => -x) μ = μ →
    (∀ x : E, p₁ τ (-x) = p₁ τ x) → (∀ x : E, p₂ τ (-x) = p₂ τ x) →
    SameOnBothSides (overlapAt μ p₁ p₂ τ)

/-- **The far offset.** Any finite family of quantities that each fall as one over the separation gives the inverse
square of definition 2. It says nothing about the overlap.

Rests on: definition 2, and mathematics. -/
def FarOffset : Prop :=
  ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] (κ : Type) [Fintype κ] (C : κ → E → ℝ),
    (∀ k, FallsAsOneOverR (C k)) → OffsetFallsAsTheInverseSquare C

/-- **Zero at a shared centre, by symmetry.** For every quantity that is the same for opposite displacements, a
finite wave that is the same in opposite directions has its centre of chance at its own centre.

Rests on: `collapseOdds`, and mathematics. -/
def ZeroAtSharedCentre : Prop :=
  ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] (C : E → ℝ),
    SameOnBothSides C →
    ∀ (f : ℝ → ℝ) (ι : Type) [Fintype ι] (q : ι → ℝ) (x : ι → E) (σ : Equiv.Perm ι),
      (∀ i, x (σ i) = -x i) → (∀ i, q (σ i) = q i) →
      ∑ i, collapseOdds q (fun j => f (C (x j))) i • x i - waveCentre q x = 0

/-- **Target 1 with the blanks filled in.** Rests on: the two statements about the overlap, and one line of algebra
(the square of one over the distance). -/
theorem target1 {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] [BorelSpace E]
    {κ : Type} [Fintype κ] (scaling : OverlapScaling) (sides : OverlapSameOnBothSides) :
    Level1.OverlapTarget (fun C : κ → E → ℝ => ∀ k, IsOverlap (C k))
      (fun C : κ → E → ℝ => ∀ k, FallsAsOneOverR (C k)) (fun C : κ → E → ℝ => ∀ k, SameOnBothSides (C k)) :=
  fun C h => by
    refine ⟨fun k => ?_, fun k => ?_⟩ <;> obtain ⟨μ, ψ₁, ψ₂, τ, hμ, hneg, h1, h2, e1, e2, hC⟩ := h k <;> rw [hC]
    · exact scaling E μ _ _ τ hμ (fun t x ht => by simp only [h1 t x ht, mul_pow, inv_pow])
        (fun t x ht => by simp only [h2 t x ht, mul_pow, inv_pow])
    · exact sides E μ _ _ τ hneg (fun x => by simp only [e1 x]) (fun x => by simp only [e2 x])

/-- **Target 2 with the blanks filled in.** Rests on: the far offset, by logic alone. -/
theorem target2 {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {κ : Type} [Fintype κ] (far : FarOffset) :
    Level1.InverseSquareTarget (fun C : κ → E → ℝ => ∀ k, FallsAsOneOverR (C k)) OffsetFallsAsTheInverseSquare :=
  fun C h => far E κ C h

/-- **Target 3 with the blanks filled in.** Rests on: the statement for one quantity, used with the total. -/
theorem target3 {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {κ : Type} [Fintype κ]
    (centre : ZeroAtSharedCentre) :
    Level1.SharedCentreTarget (fun C : κ → E → ℝ => ∀ k, SameOnBothSides (C k)) ZeroAtASharedCentre :=
  fun C h f ι _ q x σ hx hq =>
    centre E (fun y => ∑ k, C k (-y)) (fun R => Finset.sum_congr rfl fun k _ => h k (-R)) f ι q x σ hx hq

/-- **The main statement.** For every finite family of overlaps of two waves in M3,1, the offset falls as the
inverse square far apart, and it is zero at a shared centre.

Rests on: the definitions above, and the four proofs imported at the top; it takes no other hypothesis. -/
theorem gravityFromTheOverlap {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E]
    [BorelSpace E] {κ : Type} [Fintype κ] :
    ∀ C : κ → E → ℝ, (∀ k, IsOverlap (C k)) → OffsetFallsAsTheInverseSquare C ∧ ZeroAtASharedCentre C :=
  Level1.gravity (fun C : κ → E → ℝ => ∀ k, IsOverlap (C k)) OffsetFallsAsTheInverseSquare ZeroAtASharedCentre
    (fun C : κ → E → ℝ => ∀ k, FallsAsOneOverR (C k)) (fun C : κ → E → ℝ => ∀ k, SameOnBothSides (C k))
    (target1 @D06.LC1_1.overlapScaling @D06.LC1_2.overlapSameOnBothSides) (target2 @D06.LC2_3.farOffset)
    (target3 @D06.LC3_1.zeroAtSharedCentre)

end Level2

end GravityChain

#print axioms GravityChain.Level2.gravityFromTheOverlap
#print axioms GravityChain.Level2.largerVolumeLargerChance
