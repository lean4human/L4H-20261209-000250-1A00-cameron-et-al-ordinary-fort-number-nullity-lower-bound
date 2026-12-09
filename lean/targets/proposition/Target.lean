import Mathlib.Basic.Real.Basic
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Matrix.Symmetric
import Mathlib.LinearAlgebra.Matrix.ToLin

/-- A fort is nonempty and no outside vertex has exactly one neighbor in it. -/
def CameronQ61.isFort {n : ℕ} (G : SimpleGraph (Fin n)) (F : Finset (Fin n)) : Prop := by
  classical
  exact F.Nonempty ∧ ∀ v ∉ F, (F.filter (G.Adj v)).card ≠ 1

/-- The maximum cardinality of a family of pairwise disjoint forts. -/
noncomputable def CameronQ61.fortNumber {n : ℕ} (G : SimpleGraph (Fin n)) : ℕ :=
  sSup {k : ℕ | ∃ family : Finset (Finset (Fin n)),
    family.card = k ∧ (∀ F ∈ family, CameronQ61.isFort G F) ∧
      (family : Set (Finset (Fin n))).Pairwise Disjoint}

/-- Real symmetric matrices with the edge support of G off the diagonal. -/
def CameronQ61.symGraphMatrices {n : ℕ} (G : SimpleGraph (Fin n)) :
    Set (Matrix (Fin n) (Fin n) ℝ) :=
  {A | A.IsSymm ∧ ∀ i j, i ≠ j → (A i j ≠ 0 ↔ G.Adj i j)}

/-- Dimension over the reals of the right kernel. -/
noncomputable def CameronQ61.matrixNullity {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : ℕ :=
  Module.finrank ℝ (LinearMap.ker A.mulVecLin)

/-- The maximum of the attainable nullities of real symmetric matrices for G. -/
noncomputable def CameronQ61.maxSymNullity {n : ℕ} (G : SimpleGraph (Fin n)) : ℕ :=
  sSup (CameronQ61.matrixNullity '' CameronQ61.symGraphMatrices G)

/-- Cameron et al., Question 6.1, first inequality. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)), CameronQ61.fortNumber G ≤ CameronQ61.maxSymNullity G
