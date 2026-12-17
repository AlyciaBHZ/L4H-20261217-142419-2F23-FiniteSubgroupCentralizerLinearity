import Mathlib.GroupTheory.Subgroup.Simple
import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs

universe u

def wishpool_target_prop : Prop :=
  ∀ (G : Type u) [Group G], IsSimpleGroup G →
    (∀ S : Set G, S.Finite → Finite (Subgroup.closure S)) →
    (∃ H : Subgroup G, Finite H ∧ Finite (Subgroup.centralizer (H : Set G))) →
    ∃ (K : Type u) (_ : Field K) (n : ℕ), 0 < n ∧
      ∃ ρ : G →* Matrix.GeneralLinearGroup (Fin n) K, Function.Injective ρ