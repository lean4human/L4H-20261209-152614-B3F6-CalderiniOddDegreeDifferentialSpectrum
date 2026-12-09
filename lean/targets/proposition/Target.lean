import Mathlib.Algebra.CharP.CharAndCard
import Mathlib.FieldTheory.Finite.Basic

universe u

/-- The inverse plus fifth power, with the field convention that zero has inverse zero. -/
def calderiniInversePlusFifth {F : Type u} [Field F] (x : F) : F :=
  x⁻¹ + x ^ 5

/-- The number of inputs with input difference a and output difference b. -/
def calderiniFiberSize {F : Type u} [Field F] [Fintype F] [DecidableEq F]
    (a : Fˣ) (b : F) : ℕ :=
  (Finset.univ.filter fun x =>
    calderiniInversePlusFifth (x + (a : F)) + calderiniInversePlusFifth x = b).card

/-- The number of ordered difference pairs whose fiber has size k. -/
def calderiniMultiplicity (F : Type u) [Field F] [Fintype F] [DecidableEq F]
    (k : ℕ) : ℕ :=
  (Finset.univ.filter fun p : Fˣ × F => calderiniFiberSize p.1 p.2 = k).card

/-- Calderini's differential-spectrum conjecture in Remark 8.10 and §10.1(5). -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type u) [Field F] [Fintype F] [DecidableEq F] (m : ℕ),
    Odd m → 3 ≤ m → Fintype.card F = 2 ^ m →
    calderiniMultiplicity F 2 = 2 ^ (2 * m - 2) ∧
    calderiniMultiplicity F 4 = 2 ^ (m - 2) * (2 ^ (m - 1) - 1) ∧
    calderiniMultiplicity F 0 = (2 ^ m - 1) * 2 ^ m -
      calderiniMultiplicity F 2 - calderiniMultiplicity F 4 ∧
    ∀ k : ℕ, k ≠ 0 → k ≠ 2 → k ≠ 4 → calderiniMultiplicity F k = 0
