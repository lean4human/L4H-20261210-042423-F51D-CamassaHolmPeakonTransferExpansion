import Mathlib

open scoped BigOperators
open Matrix

abbrev PeakonTransfer.Mat (N : ℕ) := Matrix (Fin N) (Fin N) ℂ

noncomputable def PeakonTransfer.phase {N : ℕ} (q : Fin N → ℝ) (ν : ℂ) (i j : Fin N) : ℂ :=
  ν * ((q i - q j : ℝ) : ℂ) / 2

noncomputable def PeakonTransfer.A {N : ℕ} (w : Fin N → ℂ) (q : Fin N → ℝ) (ν : ℂ) : PeakonTransfer.Mat N :=
  Matrix.of fun i j => w i * w j * Complex.sinh (PeakonTransfer.phase q ν i j)

noncomputable def PeakonTransfer.T {N : ℕ} (w : Fin N → ℂ) (q : Fin N → ℝ) (ν : ℂ) : PeakonTransfer.Mat N :=
  Matrix.of fun i j => w i * w j * Complex.cosh (PeakonTransfer.phase q ν i j)

noncomputable def PeakonTransfer.S {N : ℕ} (w : Fin N → ℂ) (q : Fin N → ℝ) (ν : ℂ) : PeakonTransfer.Mat N :=
  Matrix.of fun i j => (SignType.sign (q i - q j) : ℂ) * PeakonTransfer.A w q ν i j

noncomputable def PeakonTransfer.Lambda (γ z : ℂ) : ℂ := (z ^ 2 - 1) / (2 * z + γ)

noncomputable def PeakonTransfer.xi (γ z : ℂ) : ℂ := (z ^ 2 + γ * z + 1) / (2 * z + γ)

noncomputable def PeakonTransfer.L {N : ℕ} (w : Fin N → ℂ) (q : Fin N → ℝ) (ν γ z : ℂ) : PeakonTransfer.Mat N :=
  PeakonTransfer.S w q ν + PeakonTransfer.Lambda γ z • PeakonTransfer.T w q ν +
    PeakonTransfer.xi γ z • PeakonTransfer.A w q ν

noncomputable def PeakonTransfer.tau {N : ℕ} (w : Fin N → ℂ) (q : Fin N → ℝ) (ν γ z : ℂ) (m : ℕ) : ℂ :=
  Matrix.trace (PeakonTransfer.L w q ν γ z ^ m)

noncomputable def PeakonTransfer.h {N : ℕ} (w : Fin N → ℂ) (q : Fin N → ℝ) (ν γ : ℂ) (k : ℕ) : ℂ :=
  (k : ℂ) * Matrix.trace
    ((PeakonTransfer.T w q ν + (γ / 2) • PeakonTransfer.A w q ν) *
      (PeakonTransfer.S w q ν + PeakonTransfer.A w q ν) ^ (k - 1))

abbrev PeakonTransfer.CoeffFamily := (m : ℕ) → Nat.Partition m → ℚ

noncomputable def PeakonTransfer.multiplicityFactor {m : ℕ} (π : Nat.Partition m) : ℕ :=
  ∏ r ∈ π.parts.toFinset, Nat.factorial (π.parts.count r)

noncomputable def PeakonTransfer.universalCoeff (m : ℕ) (π : Nat.Partition m) : ℚ :=
  (m : ℚ) * (Nat.factorial (π.parts.card - 1) : ℚ) /
    ((π.parts.prod : ℚ) * (PeakonTransfer.multiplicityFactor π : ℚ))

noncomputable def PeakonTransfer.partMonomial {m : ℕ} (f : ℕ → ℂ) (π : Nat.Partition m) : ℂ :=
  (π.parts.map f).prod

def PeakonTransfer.prescribedValues (a : PeakonTransfer.CoeffFamily) : Prop :=
  (∀ (m : ℕ) (π : Nat.Partition m), 0 < m → π.parts = {m} → a m π = 1) ∧
  (∀ (m : ℕ) (π : Nat.Partition m),
    0 < m → π.parts = Multiset.replicate m 1 → a m π = 1) ∧
  (∀ (m j : ℕ) (π : Nat.Partition m), j < m - 1 →
    π.parts = (m - j) ::ₘ Multiset.replicate j 1 → a m π = (m : ℚ) / ((m - j : ℕ) : ℚ))

def PeakonTransfer.expansion (a : PeakonTransfer.CoeffFamily) : Prop :=
  ∀ (N m : ℕ) (w : Fin N → ℂ) (q : Fin N → ℝ) (ν γ z : ℂ),
    0 < m → 2 * z + γ ≠ 0 →
    PeakonTransfer.tau w q ν γ z m = ∑ π : Nat.Partition m,
      PeakonTransfer.Lambda γ z ^ π.parts.card * (a m π : ℂ) *
        PeakonTransfer.partMonomial (PeakonTransfer.h w q ν γ) π

def wishpool_target_prop : Prop := ∃ a : PeakonTransfer.CoeffFamily,
  a = PeakonTransfer.universalCoeff ∧
    PeakonTransfer.prescribedValues a ∧ PeakonTransfer.expansion a
