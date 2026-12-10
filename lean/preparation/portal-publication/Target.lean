import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder

/- Adapted from TrureTuring (Apache-2.0), FinitePreparationCertification.lean,
   at 127a4c4469f9961df7d842b65d95551a569210a7. -/

def ZhangYingSchmid.IsDensity {d : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ρ.PosSemidef ∧ Matrix.trace ρ = 1

def ZhangYingSchmid.IsPOVM {d m : ℕ} (M : Fin m → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ b, (M b).PosSemidef) ∧ (∑ b, M b) = 1

noncomputable def ZhangYingSchmid.bornProbability {d : ℕ}
    (ρ E : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  (Matrix.trace (ρ * E)).re

/-- Normalized nonnegative responses that respect all effect identities. -/
def ZhangYingSchmid.responsePolytope {d m : ℕ}
    (M : Fin m → Matrix (Fin d) (Fin d) ℂ) : Set (Fin m → ℝ) :=
  {r | (∀ b, 0 ≤ r b) ∧ (∑ b, r b) = 1 ∧
    ∀ β : Fin m → ℝ,
      (∑ b, (β b : ℂ) • M b) = 0 → (∑ b, β b * r b) = 0}

/-- A discrete model for the entire table that preserves every finite preparation identity. -/
def ZhangYingSchmid.NoncontextualTable {d m : ℕ} {ι : Type}
    (ρ : ι → Matrix (Fin d) (Fin d) ℂ)
    (M : Fin m → Matrix (Fin d) (Fin d) ℂ) (p : ι → Fin m → ℝ) : Prop :=
  ∃ (Λ : Type) (μ : ι → Λ → ℝ) (ξ : Λ → Fin m → ℝ),
    (∀ a : ι, ∀ l : Λ, 0 ≤ μ a l) ∧
    (∀ a : ι, HasSum (μ a) 1) ∧
    (∀ l : Λ, ξ l ∈ ZhangYingSchmid.responsePolytope M) ∧
    (∀ l : Λ, ∀ s : Finset ι, ∀ α : ι → ℝ,
      (∑ a ∈ s, (α a : ℂ) • ρ a) = 0 → (∑ a ∈ s, α a * μ a l) = 0) ∧
    ∀ a : ι, ∀ b : Fin m,
      HasSum (fun l : Λ => ξ l b * μ a l) (p a b)

def ZhangYingSchmid.IsClassical {d m : ℕ} (M : Fin m → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ZhangYingSchmid.NoncontextualTable
    (fun ρ : {ρ : Matrix (Fin d) (Fin d) ℂ // ZhangYingSchmid.IsDensity ρ} => ρ.val) M
    (fun ρ b => ZhangYingSchmid.bornProbability ρ.val (M b))

/-- Conjecture 1 of arXiv:2504.02944v3, with an operational inequality. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d → ∀ m : ℕ, 0 < m →
    ∀ M : Fin m → Matrix (Fin d) (Fin d) ℂ,
      ZhangYingSchmid.IsPOVM M → ¬ ZhangYingSchmid.IsClassical M →
      ∃ (n : ℕ) (ρ : Fin n → Matrix (Fin d) (Fin d) ℂ)
        (w : Fin n → Fin m → ℝ) (c : ℝ),
        (∀ a : Fin n, ZhangYingSchmid.IsDensity (ρ a)) ∧
        (∀ p : Fin n → Fin m → ℝ, ZhangYingSchmid.NoncontextualTable ρ M p →
          (∑ a, ∑ b, w a b * p a b) ≤ c) ∧
        c < ∑ a, ∑ b, w a b * ZhangYingSchmid.bornProbability (ρ a) (M b)
