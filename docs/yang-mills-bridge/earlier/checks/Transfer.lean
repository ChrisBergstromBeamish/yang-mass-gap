import Std
/-! Ordered-field portion of the continuum autocorrelation argument.
B n is the low-energy contribution after division by the target geometric
rate to the nth power. The spectral representation is external.
The least-upper-bound property for a bounded sequence is explicit. -/
namespace Transfer
open Lean.Grind
variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

def SequenceSup (R : Type) [LE R] : Prop :=
  ∀ (B : Nat → R) (A : R), (∀ n, B n ≤ A) →
    ∃ L : R, (∀ n, B n ≤ L) ∧
      (∀ M, (∀ n, B n ≤ M) → L ≤ M)

theorem exclude_low_weight
    (sup : SequenceSup R)
    (B C : Nat → R) (A w a : R) (hw : 0 ≤ w)
    (initial : w ≤ B 0) (growth : 1 < a)
    (step : ∀ n, a * B n ≤ B (n+1))
    (positiveContribution : ∀ n, B n ≤ C n)
    (upper : ∀ n, C n ≤ A) :
    w = 0 := by
  have all : ∀ n, w ≤ B n := by
    intro n
    induction n with
    | zero => exact initial
    | succ j hj =>
      have h := step j
      have hmul := OrderedRing.mul_le_mul_of_nonneg_right
        (show 1 ≤ a by grind) (show 0 ≤ B j by grind)
      grind
  have bounded : ∀ n, B n ≤ A := by
    intro n
    have x := positiveContribution n
    have y := upper n
    exact Std.le_trans x y
  obtain ⟨L, hL, hleast⟩ := sup B A bounded
  have tighter : ∀ n, B n ≤ L-(a-1)*w := by
    intro n
    have h := step n
    have b := hL (n+1)
    have hm := OrderedRing.mul_le_mul_of_nonneg_left (all n) (show 0 ≤ a-1 by grind)
    grind
  have z := hleast _ tighter
  apply Classical.byContradiction
  intro hn
  have hpo := OrderedRing.mul_pos (show 0 < a-1 by grind) (show 0 < w by grind)
  grind

/-- If two possible boundary changes each have affinity below a half,
the sum of worst-case one-link influences cannot be subunit. -/
theorem two_links (d1 d2 affinity row : R)
    (h1 : 1-affinity ≤ d1) (h2 : 1-affinity ≤ d2)
    (hrow : d1+d2 ≤ row) (small : 2*affinity < 1) :
    1 < row := by grind

/-- The midpoint inequality used for the variance certificate. m, u, v
are log partitions at the midpoint and two endpoints, k is the variance
bound. The input is concavity evaluated for the adjusted function,
written after multiplication by eight. -/
theorem affinity_log (m u v k : R)
    (concavity : 4*u+4*(v-k/2) ≤ 8*m-k) :
    -k ≤ 8*m-4*(u+v) := by
  have h : k/2*2 = k := Field.div_mul_cancel (by grind)
  grind
end Transfer
#print axioms Transfer.exclude_low_weight
#print axioms Transfer.two_links
#print axioms Transfer.affinity_log
