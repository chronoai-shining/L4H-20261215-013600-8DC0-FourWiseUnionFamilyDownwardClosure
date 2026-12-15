import Mathlib

abbrev SubsetFamily (n : ℕ) := Finset (Finset (Fin n))

def coversGround {n : ℕ} (F : SubsetFamily n) : Prop :=
  ∀ x : Fin n, ∃ A ∈ F, x ∈ A

def isFourWiseUnion {n : ℕ} (F : SubsetFamily n) : Prop :=
  ∀ A : Fin 4 → Finset (Fin n), (∀ i, A i ∈ F) →
    Finset.univ.biUnion A ≠ Finset.univ

def isDownwardClosed {n : ℕ} (F : SubsetFamily n) : Prop :=
  ∀ A ∈ F, ∀ B ⊆ A, B ∈ F

def vertexDegree {n : ℕ} (F : SubsetFamily n) (x : Fin n) : ℕ :=
  (F.filter fun A => x ∈ A).card

def subsetFamilyClosure {n : ℕ} (F : SubsetFamily n) : SubsetFamily n :=
  F.biUnion Finset.powerset

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∀ F : SubsetFamily n,
    coversGround F → isFourWiseUnion F →
      let G := subsetFamilyClosure F
      F ⊆ G ∧ isDownwardClosed G ∧ coversGround G ∧ isFourWiseUnion G ∧
        ∀ x : Fin n, vertexDegree F x ≤ vertexDegree G x
