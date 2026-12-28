import TotalReceiver

/-! A two-output interference control on arbitrary distinct admitted joint sites.
All coefficients and the unit volumes here belong to this test instrument. -/
noncomputable section
namespace TotalReceiver
open Instrument
variable {d : Domain} (p : Fin 2 ↪ Site d) (c : d.Channel)

def ports : Instrument d Unit 2 2 := by
  classical
  exact {
    endpoint := p
    record := fun x => if x = p 0 then some () else none
    gate := fun _ _ => some true
    volume := fun _ _ => 1
    nonneg := by intros; exact zero_le_one
    path := fun w x i =>
      if i = 0 then w (p 0) c
      else if x = p 0 then w (p 1) c else -w (p 1) c
  }

/-- Flip the phase at one physical input by π. -/
def probe (z : ℂ) : Wave d := by
  classical
  exact fun x _ => if x = p 0 then 1 else z

theorem phase_control :
    (ports p c).odds (probe p 1) (· = none) = some 0 ∧
    (ports p c).odds (probe p (-1)) (· = none) = some 1 := by
  classical
  have h : p 1 ≠ p 0 := p.injective.ne (by decide)
  have hp : ∀ z : ℂ, (∀ j, (ports p c).gate (probe p z) ((ports p c).endpoint j) ≠ none) := by
    simp [ports]
  have hm : (ports p c).mass (probe p 1) = 4 ∧
      (ports p c).mass (probe p (-1)) = 4 := by
    norm_num [mass, weight, Fin.sum_univ_two, ports, probe, h, ← two_mul]
  have h₁ : (ports p c).ready (probe p 1) := ⟨hp _, by rw [hm.1]; norm_num⟩
  have h₂ : (ports p c).ready (probe p (-1)) := ⟨hp _, by rw [hm.2]; norm_num⟩
  simp only [odds, h₁, h₂, ite_true, hm.1, hm.2]
  norm_num [weight, Fin.sum_univ_two, ports, probe, h, ← two_mul]

end TotalReceiver
#print axioms TotalReceiver.phase_control

