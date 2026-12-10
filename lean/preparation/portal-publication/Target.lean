import Mathlib.Topology.Instances.AddCircle.Real

abbrev ShkolnikovSandpileTarget.T := AddCircle (1 : ℝ)

/-- The lattice sites of the open rectangle with side parameters `p` and `q`. -/
def ShkolnikovSandpileTarget.InRect (p q : ℕ) (z : ℤ × ℤ) : Prop :=
  0 < z.1 ∧ z.1 < p ∧ 0 < z.2 ∧ z.2 < q

/-- Strict harmonicity for a circle-valued function with zero exterior. -/
def ShkolnikovSandpileTarget.IsSandpile (p q : ℕ) (f : ℤ × ℤ → ShkolnikovSandpileTarget.T) : Prop :=
  (∀ z, ¬ ShkolnikovSandpileTarget.InRect p q z → f z = 0) ∧
    ∀ z, ShkolnikovSandpileTarget.InRect p q z →
      (4 : ℤ) • f z = f (z.1 - 1, z.2) + f (z.1 + 1, z.2) + f (z.1, z.2 - 1) + f (z.1, z.2 + 1)

/-- The coordinate folded back into the original interval. -/
def ShkolnikovSandpileTarget.unfold (p : ℕ) (x : ℤ) : ℤ :=
  if (x / p) % 2 = 0 then x - (x / p) * p else (x / p + 1) * p - x

open Classical in
/-- The signed rectangular folding homomorphism, extended by zero. -/
noncomputable def ShkolnikovSandpileTarget.embed (p q m n : ℕ)
    (φ : ℤ × ℤ → ShkolnikovSandpileTarget.T) : ℤ × ℤ → ShkolnikovSandpileTarget.T := fun z =>
  if ShkolnikovSandpileTarget.InRect (m * p) (n * q) z then
    ((-1 : ℤ) ^ (z.1 / p + z.2 / q).toNat) •
      φ (ShkolnikovSandpileTarget.unfold p z.1, ShkolnikovSandpileTarget.unfold q z.2)
  else 0

/-- Each rectangular sandpile element has a root of every positive degree at a later stage. -/
def wishpool_target_prop : Prop :=
  ∀ p q : ℕ, 1 ≤ p → 1 ≤ q →
    ∀ f : ℤ × ℤ → ShkolnikovSandpileTarget.T, ShkolnikovSandpileTarget.IsSandpile p q f →
      ∀ k : ℕ, 1 ≤ k →
        ∃ m n : ℕ, 1 ≤ m ∧ 1 ≤ n ∧
          ∃ g : ℤ × ℤ → ShkolnikovSandpileTarget.T,
            ShkolnikovSandpileTarget.IsSandpile (m * p) (n * q) g ∧
              k • g = ShkolnikovSandpileTarget.embed p q m n f
